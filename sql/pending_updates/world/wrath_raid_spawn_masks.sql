-- The Wrath raids spawn for every raid size and mode they have in 5.4.8, not for 10-man normal only.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes.
-- Values: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, matched by entry and position. A spawn
-- it does not have at that place takes the mask of the same spawn in the 4.3.4 world DB (TDB 434.22011),
-- or else the raid's usual mask.
-- Set apart from the 5.4.8 rows, because they would leave a mode without a spawn it needs:
--   the 25-man heroic caches and portal of Trial of the Crusader and Ruby Sanctum (64, not 8), Halion's Orb
--   Carrier and the Web Door (all modes), Razuvious' two Understudies and one Lightning Charged Iron Dwarf
--   (136609, both sizes), and the spawns 5.4.8 has with mask 0 because its scripts bring them (Leviathan's
--   doors, gunship stairs, a stalker).
-- The wrecked demolisher 136087 stays 10-man only (24 in 5.4.8): a 25-man demolisher stands on its spot.
-- Mask 0: five Flame Leviathan vehicles no 5.4.8 row matches; it has two of a kind in 10-man, five in 25.
-- Rerunnable: an UPDATE only touches a spawn that still has mask 8.

-- ---- creature ----

-- Onyxia's Lair
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 249 AND `spawnMask` = 8;
-- Naxxramas
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 533 AND `spawnMask` = 8;
-- Ulduar
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 603 AND `spawnMask` = 8 AND `guid` NOT IN (136087,136088,136089,136245,136246,136247,136248,202847,202848,202849,202850,202851,202852,202853,202854,202855,202856,202857);
UPDATE `creature` SET `spawnMask` = 0 WHERE `map` = 603 AND `id` = 33060 AND `spawnMask` = 8 AND `guid` IN (202854,202857); -- Salvaged Siege Engine
UPDATE `creature` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 33060 AND `spawnMask` = 8 AND `guid` IN (202853,202855,202856); -- Salvaged Siege Engine
UPDATE `creature` SET `spawnMask` = 0 WHERE `map` = 603 AND `id` = 33109 AND `spawnMask` = 8 AND `guid` IN (202847,202848,202852); -- Salvaged Demolisher
UPDATE `creature` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 33109 AND `spawnMask` = 8 AND `guid` IN (202849,202850,202851); -- Salvaged Demolisher
-- Obsidian Sanctum
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 615 AND `spawnMask` = 8;
-- Eye of Eternity
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 616 AND `spawnMask` = 8;
-- Vault of Archavon
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 624 AND `spawnMask` = 8;
-- Icecrown Citadel
UPDATE `creature` SET `spawnMask` = 120 WHERE `map` = 631 AND `spawnMask` = 8 AND `guid` NOT IN (88615,88616,88617,88618,88619,88620,88621,88622,88623,88624,88625,88626,88627,88628,88629,88630,88631,88632,88633,88634,88635,88636,88637,137746,137747,137792,137793,137794,137795,137796,137797,137798,137799,137800,137801,137802,137803,137804,137805,137806,137807,137808,137809,137810,137811,137812,137813,137814,137815,137816,200879,201238);
UPDATE `creature` SET `spawnMask` = 80 WHERE `map` = 631 AND `id` = 22515 AND `spawnMask` = 8 AND `guid` IN (137792,137793); -- World Trigger
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 631 AND `id` = 32780 AND `spawnMask` = 8 AND `guid` IN (200879); -- Invisible Stalker (All Phases)
UPDATE `creature` SET `spawnMask` = 40 WHERE `map` = 631 AND `id` = 36789 AND `spawnMask` = 8 AND `guid` IN (137746); -- Valithria Dreamwalker
UPDATE `creature` SET `spawnMask` = 80 WHERE `map` = 631 AND `id` = 36789 AND `spawnMask` = 8 AND `guid` IN (137747); -- Valithria Dreamwalker
UPDATE `creature` SET `spawnMask` = 80 WHERE `map` = 631 AND `id` = 37571 AND `spawnMask` = 8 AND `guid` IN (201238); -- Darkfallen Advisor
UPDATE `creature` SET `spawnMask` = 24 WHERE `map` = 631 AND `id` = 37985 AND `spawnMask` = 8 AND `guid` IN (137794,137795,137796,137797,137798,137799,137800,137801,137802,137803,137804,137805,137806,137807); -- Dream Cloud
UPDATE `creature` SET `spawnMask` = 96 WHERE `map` = 631 AND `id` = 38421 AND `spawnMask` = 8 AND `guid` IN (137808,137809,137810,137811,137812,137813,137814,137815,137816); -- Nightmare Cloud
UPDATE `creature` SET `spawnMask` = 96 WHERE `map` = 631 AND `id` = 39190 AND `spawnMask` = 8 AND `guid` IN (88615,88616,88617,88618,88619,88620,88621,88622,88623,88624,88625,88626,88627,88628,88629,88630,88631,88632,88633,88634,88635,88636,88637); -- Wicked Spirit
-- Trial of the Crusader
UPDATE `creature` SET `spawnMask` = 120 WHERE `map` = 649 AND `spawnMask` = 8;
-- Ruby Sanctum
UPDATE `creature` SET `spawnMask` = 120 WHERE `map` = 724 AND `spawnMask` = 8;

-- ---- gameobject ----

-- Onyxia's Lair
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 249 AND `spawnMask` = 8 AND `guid` NOT IN (150693);
-- Naxxramas
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 533 AND `spawnMask` = 8 AND `guid` NOT IN (21641,150405);
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 533 AND `id` = 193426 AND `spawnMask` = 8 AND `guid` IN (150405); -- Four Horsemen Chest
-- Ulduar
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 603 AND `spawnMask` = 8 AND `guid` NOT IN (281,285,289,298,17804,17805,34159,34940,34945,34961,34968,34982,34984,35023,35302,35303,35305,35341,35342,35343,35371,55197,55211,55215,55216,55226,55231,55232,55247,55329,55343,55345,55348,55420,55630,55647,56432,56433);
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 194308 AND `spawnMask` = 8 AND `guid` IN (56433); -- Cache of Winter
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 194338 AND `spawnMask` = 8 AND `guid` IN (17804); -- Doodad_InstanceNewPortal_Green_Skull01
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 194752 AND `spawnMask` = 8 AND `guid` IN (285); -- Celestial Planetarium Access
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 194822 AND `spawnMask` = 8 AND `guid` IN (298); -- Gift of the Observer
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 603 AND `id` = 195047 AND `spawnMask` = 8 AND `guid` IN (56432); -- Cache of Living Stone
-- Obsidian Sanctum
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 615 AND `spawnMask` = 8 AND `guid` NOT IN (65526);
-- Eye of Eternity
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 616 AND `spawnMask` = 8 AND `guid` NOT IN (139,151791);
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 616 AND `id` = 193960 AND `spawnMask` = 8 AND `guid` IN (139); -- The Focusing Iris
-- Vault of Archavon
UPDATE `gameobject` SET `spawnMask` = 24 WHERE `map` = 624 AND `spawnMask` = 8 AND `guid` NOT IN (151226);
-- Icecrown Citadel
UPDATE `gameobject` SET `spawnMask` = 120 WHERE `map` = 631 AND `spawnMask` = 8 AND `guid` NOT IN (151165,151166,151167,151168);
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 631 AND `id` = 202238 AND `spawnMask` = 8 AND `guid` IN (151167); -- Deathbringer's Cache
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 631 AND `id` = 202240 AND `spawnMask` = 8 AND `guid` IN (151166); -- Deathbringer's Cache
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 631 AND `id` = 202241 AND `spawnMask` = 8 AND `guid` IN (151168); -- Deathbringer's Cache
-- Trial of the Crusader
UPDATE `gameobject` SET `spawnMask` = 120 WHERE `map` = 649 AND `spawnMask` = 8 AND `guid` NOT IN (151179,151180,151181,151182,151184,151185,151186,151187,151188,151189,151190,151191);
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 649 AND `id` = 195632 AND `spawnMask` = 8 AND `guid` IN (151180); -- Champions' Cache
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 649 AND `id` = 195633 AND `spawnMask` = 8 AND `guid` IN (151181); -- Champions' Cache
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 649 AND `id` = 195635 AND `spawnMask` = 8 AND `guid` IN (151182); -- Champions' Cache
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 649 AND `id` = 195665 AND `spawnMask` = 8 AND `guid` IN (151184); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 649 AND `id` = 195666 AND `spawnMask` = 8 AND `guid` IN (151185); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 649 AND `id` = 195667 AND `spawnMask` = 8 AND `guid` IN (151186); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 649 AND `id` = 195668 AND `spawnMask` = 8 AND `guid` IN (151187); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 649 AND `id` = 195669 AND `spawnMask` = 8 AND `guid` IN (151188); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 649 AND `id` = 195670 AND `spawnMask` = 8 AND `guid` IN (151189); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 649 AND `id` = 195671 AND `spawnMask` = 8 AND `guid` IN (151190); -- Argent Crusade Tribute Chest
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 649 AND `id` = 195672 AND `spawnMask` = 8 AND `guid` IN (151191); -- Argent Crusade Tribute Chest
-- Ruby Sanctum
UPDATE `gameobject` SET `spawnMask` = 120 WHERE `map` = 724 AND `spawnMask` = 8 AND `guid` NOT IN (151149,151150,151151,151152);
UPDATE `gameobject` SET `spawnMask` = 32 WHERE `map` = 724 AND `id` = 204052 AND `spawnMask` = 8 AND `guid` IN (151150); -- Doodad_InstancePortal_Green_10Man_Heroic01
UPDATE `gameobject` SET `spawnMask` = 16 WHERE `map` = 724 AND `id` = 204053 AND `spawnMask` = 8 AND `guid` IN (151151); -- Doodad_InstancePortal_Green_25Man01
UPDATE `gameobject` SET `spawnMask` = 64 WHERE `map` = 724 AND `id` = 204054 AND `spawnMask` = 8 AND `guid` IN (151152); -- Doodad_InstancePortal_Green_25Man_Heroic01
