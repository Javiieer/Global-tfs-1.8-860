"""Static guardrails for the Mateuz 8.60 Blood Brothers crystal flow."""

from pathlib import Path
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]


class BloodCrystalMateuzMigrationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.items = ET.parse(ROOT / "data/items/items.xml").getroot()
        cls.julius = (ROOT / "data/npc/crystalserver/shops/mixed/julius.lua").read_text(encoding="utf-8")
        cls.soul = (ROOT / "data/npc/crystalserver/quests/a_wandering_soul.lua").read_text(encoding="utf-8")
        cls.spawns = ET.parse(ROOT / "data/world/OTMap-spawn.xml").getroot()

    def item(self, item_id):
        return next(item for item in self.items if item.get("id") == str(item_id))

    def test_charged_item_decays_to_uncharged_in_one_day(self):
        charged = self.item(8225)
        attrs = {node.get("key"): node.get("value") for node in charged.findall("attribute")}
        self.assertEqual(charged.get("name"), "blood crystal")
        self.assertEqual(attrs.get("duration"), "86400")
        self.assertEqual(attrs.get("decayTo"), "8453")

    def test_black_bert_uses_dorians_completion_and_explicit_unloaded_id(self):
        shops = ROOT / "data/npc/crystalserver/shops/mixed"
        bert = (shops / "black_bert.lua").read_text(encoding="utf-8")
        dorian = (shops / "dorian.lua").read_text(encoding="utf-8")
        key = "Storage.Quest.U8_2.TheThievesGuildQuest.Questline"
        self.assertIn(f"setStorageValue({key}, 9)", dorian)
        self.assertIn(f"getStorageValue({key}) < 9", bert)
        self.assertIn("setCallback(CALLBACK_ONTRADEREQUEST, canTrade)", bert)
        self.assertEqual(self.item(8453).get("name"), self.item(8225).get("name"))
        offers = [line for line in bert.splitlines() if 'itemname = "blood crystal"' in line]
        self.assertEqual(len(offers), 1)
        self.assertIn("{ id = 8453,", offers[0])
        self.assertIn("buy = 50000", offers[0])

    def test_julius_uses_mateuz_item_ids_and_requires_charged_crystal(self):
        self.assertIn("player:getItemCount(8453) >= 1", self.julius)
        self.assertIn("player:getItemCount(8225) >= 1", self.julius)
        self.assertNotIn("player:getItemCount(9369)", self.julius)

    def test_soul_only_charges_one_crystal_during_active_mission(self):
        self.assertIn("mission ~= 2 and mission ~= 3", self.soul)
        self.assertIn("player:getItemById(8453, true)", self.soul)
        self.assertIn("player:getItemById(8225, true)", self.soul)
        self.assertIn("crystal:transform(8225)", self.soul)
        self.assertIn("crystal:decay()", self.soul)

    def test_classic_quest_npc_types_match_map_spawn_names(self):
        aliases = {
            "Rapanaioboat": "data/npc/crystalserver/travel/rapanaio_boat.lua",
            "Rapanaioisleofevil": "data/npc/crystalserver/services/rapanaio_isle_of_evil.lua",
            "Jack Fate Goroma": "data/npc/crystalserver/quests/jack_fate_goroma.lua",
            "Harlow Vengoth": "data/npc/crystalserver/services/harlow_vengoth.lua",
            "Captain Max Calassa": "data/npc/crystalserver/travel/captain_max_calassa.lua",
            "Buddel Helheim": "data/npc/crystalserver/shops/mixed/buddel_helheim.lua",
            "Buddel Raider Camp": "data/npc/crystalserver/shops/mixed/buddel_raider_camp.lua",
            "ChrakNPC": "data/npc/crystalserver/quests/chrak.lua",
            "zurakarena": "data/npc/crystalserver/quests/zurak_arena.lua",
        }
        spawned = {npc.get("name") for npc in self.spawns.findall(".//npc")}
        for map_name, script_path in aliases.items():
            with self.subTest(npc=map_name):
                source = (ROOT / script_path).read_text(encoding="utf-8")
                self.assertIn(map_name, spawned)
                self.assertIn(f'Game.createNpcType("{map_name}")', source)


if __name__ == "__main__":
    unittest.main()
