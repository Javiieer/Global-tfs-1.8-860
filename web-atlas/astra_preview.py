"""Serve the Astra browser build and bridge its binary transport in private previews."""

import argparse
import asyncio
import json
import mimetypes
import re
from pathlib import Path
from urllib.parse import urlsplit

from aiohttp import WSMsgType, WSCloseCode, web


class AstraPreview:
    ASSETS = {
        "astraclient.html", "astraclient.js", "astraclient.wasm", "astraclient.data",
        "astraclient.worker.js", "asset-manifest.json", "asset-cache.js", "bootstrap.js", "tibia-860-sprites.data",
        "runtime.js", "security.js", "config.js", "launcher.js", "launcher.css",
        "launcher-background.png", "astra-client-emblem.png",
    }
    TCP_PORTS = {"login": 7471, "game": 7472}
    TCP_HOST = "127.0.0.1"
    MAX_MESSAGE = 128 * 1024
    MAX_CONNECTIONS = 20
    IO_TIMEOUT = 20
    THEME = Path(__file__).resolve().parent.parent / "MyAAC/myaac-1.9.7/templates/global-atlas-world"

    def __init__(self, dist, origin, port):
        self.dist = dist
        self.origins = {f"http://127.0.0.1:{port}", origin}
        self.connections = 0
        sockets = sorted(value.replace("https://", "wss://").replace("http://", "ws://")
                         for value in self.origins)
        self.headers = {
            "Cross-Origin-Opener-Policy": "same-origin",
            "Cross-Origin-Embedder-Policy": "require-corp",
            "Cross-Origin-Resource-Policy": "same-origin",
            "X-Content-Type-Options": "nosniff",
            "Referrer-Policy": "no-referrer",
            "X-Frame-Options": "DENY",
            "Content-Security-Policy": (
                "default-src 'self'; script-src 'self' 'wasm-unsafe-eval'; "
                "style-src 'self'; style-src-attr 'unsafe-inline'; img-src 'self' data: blob:; "
                f"connect-src 'self' {' '.join(sockets)}; worker-src 'self' blob:; "
                "object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'"
            ),
        }

    async def asset(self, request):
        name = request.match_info["name"]
        if name == "portal-language.js":
            return web.FileResponse(self.THEME / "assets/portal-language.js", headers=self.headers)
        if name not in self.ASSETS:
            raise web.HTTPNotFound()
        if name == "config.js":
            overrides = {f"{self.TCP_HOST}:{port}": f"/astra/{route}"
                         for route, port in self.TCP_PORTS.items()}
            return web.Response(text="window.ASTRA_CONFIG = " + json.dumps({"websocketOverrides": overrides}) + ";\n",
                                content_type="application/javascript", headers={**self.headers, "Cache-Control": "no-store"})
        file = self.dist / name
        if not file.is_file():
            raise web.HTTPNotFound()
        if name == "astraclient.html" and request.query.get("lang") == "es":
            launcher = re.sub(r'<html lang=(?:"en"|en)(?=[ >])', '<html lang="es"',
                              file.read_text(encoding="utf-8"), count=1)
            launcher = launcher.replace("<body>", "<body data-atlas-language>")
            phrases = (self.THEME / "locale/astra-es.json").read_text(encoding="utf-8").replace("<", "\\u003c")
            locale = '<script type="application/json" id="atlas-portal-language">' + phrases + '</script>'
            launcher = launcher.replace("</body>", locale + '<script src="portal-language.js" defer></script></body>')
            return web.Response(text=launcher, content_type="text/html", headers=self.headers)
        return web.FileResponse(file, headers=self.headers)

    async def health(self, request):
        return web.Response(text="astra-ready", headers={"Cache-Control": "no-store"})

    async def bridge(self, request):
        if request.headers.get("Origin") not in self.origins:
            raise web.HTTPForbidden()
        socket = web.WebSocketResponse(max_msg_size=self.MAX_MESSAGE, compress=False, heartbeat=30)
        if not socket.can_prepare(request).ok:
            raise web.HTTPBadRequest()
        if self.connections >= self.MAX_CONNECTIONS:
            raise web.HTTPServiceUnavailable()

        self.connections += 1
        writer = None
        tasks = []
        try:
            port = self.TCP_PORTS[request.match_info["channel"]]
            try:
                reader, writer = await asyncio.wait_for(
                    asyncio.open_connection(self.TCP_HOST, port, limit=self.MAX_MESSAGE), timeout=3
                )
            except (OSError, asyncio.TimeoutError):
                raise web.HTTPServiceUnavailable(text="Global is offline.")
            await socket.prepare(request)

            async def to_game():
                async for frame in socket:
                    if frame.type == WSMsgType.BINARY:
                        writer.write(frame.data)
                        await asyncio.wait_for(writer.drain(), self.IO_TIMEOUT)
                    elif frame.type == WSMsgType.TEXT:
                        await socket.close(code=WSCloseCode.UNSUPPORTED_DATA)
                        return

            async def to_browser():
                while data := await reader.read(self.MAX_MESSAGE):
                    await asyncio.wait_for(socket.send_bytes(data), self.IO_TIMEOUT)

            tasks = [asyncio.create_task(to_game()), asyncio.create_task(to_browser())]
            done, _ = await asyncio.wait(tasks, return_when=asyncio.FIRST_COMPLETED)
            for task in done:
                task.result()
        except (OSError, asyncio.TimeoutError):
            if socket.prepared:
                await socket.close(code=WSCloseCode.INTERNAL_ERROR)
        finally:
            for task in tasks:
                task.cancel()
            await asyncio.gather(*tasks, return_exceptions=True)
            if writer is not None:
                writer.close()
            if socket.prepared:
                await socket.close()
            self.connections -= 1
        return socket


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("dist", type=Path)
    parser.add_argument("--origin", required=True, help="Exact HTTPS origin of the private Tailscale preview.")
    parser.add_argument("--port", type=int, default=8097)
    args = parser.parse_args()
    origin = urlsplit(args.origin)
    if not re.fullmatch(r"https://[a-z0-9][a-z0-9.-]*\.ts\.net(?::[0-9]{1,5})?", args.origin) or (
        origin.port is not None and not 1 <= origin.port <= 65535
    ):
        parser.error("--origin must be the HTTPS origin of the private Tailscale preview.")
    for name in ("astraclient.html", "astraclient.wasm", "astraclient.data", "asset-manifest.json", "browser-bundle-audit.json"):
        if not (args.dist / name).is_file():
            parser.error(f"Missing bundle file: {name}")

    mimetypes.add_type("application/wasm", ".wasm")
    mimetypes.add_type("application/octet-stream", ".data")
    mimetypes.add_type("application/javascript", ".js")
    preview = AstraPreview(args.dist, args.origin, args.port)
    app = web.Application()
    app.router.add_get("/health", preview.health)
    # Serve handles paths with and without the mount prefix across preview routes.
    for prefix in ("/astra", ""):
        app.router.add_get(prefix + "/{channel:login|game}", preview.bridge, allow_head=False)
        app.router.add_get(prefix + "/{name}", preview.asset)
    web.run_app(app, host="127.0.0.1", port=args.port, access_log=None, print=None)


if __name__ == "__main__":
    main()
