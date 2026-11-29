"""Read the existing 8.60 pre-login boost status without an account."""

import re
import secrets
import socket
import struct
import zlib
from pathlib import Path


CLIENT_CONSTANTS = Path(__file__).resolve().parents[1] / "AstraClient-main/modules/gamelib/const.lua"
CLIENT_OS = 2
PROTOCOL_VERSION = 860
UINT32_MASK = 0xFFFFFFFF
XTEA_DELTA = 0x9E3779B9


def public_modulus():
    definitions = CLIENT_CONSTANTS.read_text(encoding="utf-8")
    assignment = re.search(r'^OTSERV_RSA\s*=\s*("[0-9]+"(?:\s*\.\.\s*"[0-9]+")*)', definitions, re.MULTILINE)
    if not assignment:
        raise ValueError("No se encontró la clave pública de Astra.")
    modulus = int("".join(re.findall(r'"(\d+)"', assignment[1])))
    if modulus.bit_length() != 1024:
        raise ValueError("Clave pública incompatible con 8.60.")
    return modulus


def fonticak_signature(key):
    value = 0xF04E71CA
    for field in (0x466F6E74, 0x6963616B, CLIENT_OS, PROTOCOL_VERSION, *key, 0, 0):
        value ^= (field + XTEA_DELTA + (value << 6) + (value >> 2)) & UINT32_MASK
        value = (((value << 7) | (value >> 25)) & UINT32_MASK) ^ (field >> 3)
    return value ^ 0x464F4E54


def protocol_string(value):
    return struct.pack("<H", len(value)) + value


def boost_request(modulus, key):
    # Empty account and the protocol's public pre-login operation selector.
    plain = (b"\0" + struct.pack("<4I", *key) + protocol_string(b"")
             + protocol_string(b"__fonticak_boosted_v1__") + protocol_string(b"F")
             + struct.pack("<I", fonticak_signature(key)))
    padded = plain.ljust(128, b"\0")
    encrypted = pow(int.from_bytes(padded, "big"), 65537, modulus).to_bytes(128, "big")
    body = struct.pack("<BHH12x", 0x01, CLIENT_OS, PROTOCOL_VERSION) + encrypted
    return struct.pack("<HI", len(body) + 4, zlib.adler32(body)) + body


def decode_boost_response(frame, key):
    if len(frame) < 12 or (len(frame) - 4) % 8:
        raise ValueError("Trama de estado incompleta.")
    checksum, = struct.unpack_from("<I", frame)
    encrypted = frame[4:]
    if zlib.adler32(encrypted) != checksum:
        raise ValueError("Suma de comprobación incorrecta.")

    plain = bytearray()
    for left, right in struct.iter_unpack("<2I", encrypted):
        total = (XTEA_DELTA * 32) & UINT32_MASK
        for _ in range(32):
            right = (right - ((((left << 4) ^ (left >> 5)) + left) ^ (total + key[(total >> 11) & 3]))) & UINT32_MASK
            total = (total - XTEA_DELTA) & UINT32_MASK
            left = (left - ((((right << 4) ^ (right >> 5)) + right) ^ (total + key[total & 3]))) & UINT32_MASK
        plain.extend(struct.pack("<2I", left, right))
    length, = struct.unpack_from("<H", plain)
    payload = plain[2:2 + length]
    if length > len(plain) - 2 or len(payload) < 3 or payload[0] != 0xA1:
        raise ValueError("El servidor no respondió con el estado potenciado.")
    if payload[1] == 0:
        # A selection without Bestiary metadata can also appear empty in this protocol.
        return None
    if payload[1] != 1 or len(payload) < 16:
        raise ValueError("Entrada de criatura incompleta.")
    name_length, = struct.unpack_from("<H", payload, 6)
    name = payload[8:8 + name_length]
    if len(payload) < 16 + name_length or not re.fullmatch(rb"[A-Za-z][A-Za-z '-]{0,63}", name):
        raise ValueError("Nombre de criatura inválido.")
    return name.decode("ascii")


def get_boosted(host, port, modulus):
    key = struct.unpack("<4I", secrets.token_bytes(16))
    with socket.create_connection((host, port), timeout=0.4) as connection:
        connection.sendall(boost_request(modulus, key))
        with connection.makefile("rb") as response:
            header = response.read(2)
            if len(header) != 2:
                raise ValueError("Global no devolvió una trama de estado.")
            length, = struct.unpack("<H", header)
            if not 12 <= length <= 512:
                raise ValueError("Longitud de trama de estado inválida.")
            frame = response.read(length)
            if len(frame) != length:
                raise ValueError("Trama de estado truncada.")
    return decode_boost_response(frame, key)
