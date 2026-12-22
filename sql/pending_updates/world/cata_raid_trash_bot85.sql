-- Level 85 trash of the Bastion of Twilight: 5.4.8 loot and gold.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The world drops the source repeats in every list are in shared lists (reference_loot_template 850001 to 850003 and 870002 to 870006).
-- A creature rolls each shared list once, with the chance its own rows for those items add up to in the source.

UPDATE `creature_template` SET `lootid` = 45261, `mingold` = 174888, `maxgold` = 174888 WHERE `entry` = 45261; -- Twilight Shadow Knight
UPDATE `creature_template` SET `lootid` = 45264, `mingold` = 175740, `maxgold` = 175740 WHERE `entry` = 45264; -- Twilight Crossfire
UPDATE `creature_template` SET `lootid` = 45266, `mingold` = 175289, `maxgold` = 175289 WHERE `entry` = 45266; -- Twilight Dark Mender
UPDATE `creature_template` SET `lootid` = 45267, `mingold` = 174471, `maxgold` = 174471 WHERE `entry` = 45267; -- Twilight Phase-Twister
UPDATE `creature_template` SET `lootid` = 47081, `mingold` = 174881, `maxgold` = 174881 WHERE `entry` = 47081; -- Elemental Firelord
UPDATE `creature_template` SET `lootid` = 47086, `mingold` = 175347, `maxgold` = 175347 WHERE `entry` = 47086; -- Crimsonborne Firestarter
UPDATE `creature_template` SET `lootid` = 47087, `mingold` = 175663, `maxgold` = 175663 WHERE `entry` = 47087; -- Azureborne Destroyer
UPDATE `creature_template` SET `lootid` = 47150, `mingold` = 175633, `maxgold` = 175633 WHERE `entry` = 47150; -- Earth Ravager
UPDATE `creature_template` SET `lootid` = 47151, `mingold` = 175355, `maxgold` = 175355 WHERE `entry` = 47151; -- Wind Breaker
UPDATE `creature_template` SET `lootid` = 47152, `mingold` = 174976, `maxgold` = 174976 WHERE `entry` = 47152; -- Twilight Elementalist
UPDATE `creature_template` SET `lootid` = 47161, `mingold` = 174792, `maxgold` = 174792 WHERE `entry` = 47161; -- Twilight Brute

DELETE FROM `creature_loot_template` WHERE `entry` IN (45261, 45264, 45266, 45267, 47081, 47086, 47087, 47150, 47151, 47152, 47161);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(47081, 52506, -9.108, 1, 0, 1, 1), -- Elemental Goo
(47150, 52506, -8.634, 1, 0, 1, 1), -- Elemental Goo
(47151, 52506, -8.861, 1, 0, 1, 1), -- Elemental Goo
(45261, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45261, 850001, 16.62, 1, 0, -850001, 1), -- uncommon world drops, level 85
(45261, 850002, 7.211, 1, 0, -850002, 1), -- poor world drops, level 85
(45261, 850003, 0.4906, 1, 0, -850003, 1), -- rare world drops, level 85
(45261, 870005, 0.1383, 1, 0, -870005, 1), -- epic world drops
(45261, 870006, 0.2246, 1, 0, -870006, 1), -- recipes
(45264, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45264, 850001, 16.38, 1, 0, -850001, 1), -- uncommon world drops, level 85
(45264, 850002, 8.661, 1, 0, -850002, 1), -- poor world drops, level 85
(45264, 850003, 0.5376, 1, 0, -850003, 1), -- rare world drops, level 85
(45264, 870005, 0.1468, 1, 0, -870005, 1), -- epic world drops
(45264, 870006, 0.1659, 1, 0, -870006, 1), -- recipes
(45266, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45266, 850001, 16.15, 1, 0, -850001, 1), -- uncommon world drops, level 85
(45266, 850002, 7.944, 1, 0, -850002, 1), -- poor world drops, level 85
(45266, 850003, 0.4657, 1, 0, -850003, 1), -- rare world drops, level 85
(45266, 870005, 0.1616, 1, 0, -870005, 1), -- epic world drops
(45266, 870006, 0.1968, 1, 0, -870006, 1), -- recipes
(45267, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45267, 850001, 17.09, 1, 0, -850001, 1), -- uncommon world drops, level 85
(45267, 850002, 11.4, 1, 0, -850002, 1), -- poor world drops, level 85
(45267, 850003, 0.5783, 1, 0, -850003, 1), -- rare world drops, level 85
(45267, 870005, 0.1848, 1, 0, -870005, 1), -- epic world drops
(45267, 870006, 0.1931, 1, 0, -870006, 1), -- recipes
(47081, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47081, 850001, 10.16, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47081, 850002, 3.2, 1, 0, -850002, 1), -- poor world drops, level 85
(47081, 850003, 0.3923, 1, 0, -850003, 1), -- rare world drops, level 85
(47081, 870005, 0.1386, 1, 0, -870005, 1), -- epic world drops
(47081, 870006, 0.1154, 1, 0, -870006, 1), -- recipes
(47086, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47086, 850001, 11.4, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47086, 850002, 4.155, 1, 0, -850002, 1), -- poor world drops, level 85
(47086, 850003, 0.4159, 1, 0, -850003, 1), -- rare world drops, level 85
(47086, 870005, 0.0998, 1, 0, -870005, 1), -- epic world drops
(47086, 870006, 0.0776, 1, 0, -870006, 1), -- recipes
(47087, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47087, 850001, 17.19, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47087, 850002, 7.633, 1, 0, -850002, 1), -- poor world drops, level 85
(47087, 850003, 0.5257, 1, 0, -850003, 1), -- rare world drops, level 85
(47087, 870005, 0.1328, 1, 0, -870005, 1), -- epic world drops
(47087, 870006, 0.2984, 1, 0, -870006, 1), -- recipes
(47150, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47150, 850001, 11.18, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47150, 850002, 3.014, 1, 0, -850002, 1), -- poor world drops, level 85
(47150, 850003, 0.4852, 1, 0, -850003, 1), -- rare world drops, level 85
(47150, 870005, 0.1134, 1, 0, -870005, 1), -- epic world drops
(47150, 870006, 0.1229, 1, 0, -870006, 1), -- recipes
(47151, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47151, 850001, 10.2, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47151, 850002, 3.799, 1, 0, -850002, 1), -- poor world drops, level 85
(47151, 850003, 0.3933, 1, 0, -850003, 1), -- rare world drops, level 85
(47151, 870005, 0.0798, 1, 0, -870005, 1), -- epic world drops
(47151, 870006, 0.1164, 1, 0, -870006, 1), -- recipes
(47152, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47152, 850001, 18, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47152, 850002, 7.049, 1, 0, -850002, 1), -- poor world drops, level 85
(47152, 850003, 0.757, 1, 0, -850003, 1), -- rare world drops, level 85
(47152, 870005, 0.2493, 1, 0, -870005, 1), -- epic world drops
(47152, 870006, 0.1966, 1, 0, -870006, 1), -- recipes
(47161, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(47161, 850001, 17.85, 1, 0, -850001, 1), -- uncommon world drops, level 85
(47161, 850002, 8.696, 1, 0, -850002, 1), -- poor world drops, level 85
(47161, 850003, 0.5246, 1, 0, -850003, 1), -- rare world drops, level 85
(47161, 870005, 0.175, 1, 0, -870005, 1), -- epic world drops
(47161, 870006, 0.1376, 1, 0, -870006, 1), -- recipes
(45261, 53010, 30.4, 1, 0, 1, 6), -- Embersilk Cloth
(45261, 68198, 13.8, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45261, 58268, 7.4, 1, 0, 1, 1), -- Roasted Beef
(45261, 68197, 5, 1, 0, 1, 2), -- Scavenged Animal Parts
(45261, 58256, 2.8, 1, 0, 1, 1), -- Sparkling Oasis Water
(45261, 59901, 1.198, 1, 0, 1, 1), -- Heaving Plates of Protection
(45261, 68608, 1.173, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45261, 60201, 1.142, 1, 0, 1, 1), -- Phase-Twister Leggings
(45261, 68729, 1.052, 1, 0, 1, 1), -- Elementium Lockbox
(45261, 52719, 0.0378, 1, 0, 1, 1), -- Greater Celestial Essence
(45264, 53010, 37.5, 1, 0, 1, 6), -- Embersilk Cloth
(45264, 68198, 11.5, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45264, 58268, 6.331, 1, 0, 1, 1), -- Roasted Beef
(45264, 58256, 3.3, 1, 0, 1, 1), -- Sparkling Oasis Water
(45264, 68197, 3.1, 1, 0, 1, 2), -- Scavenged Animal Parts
(45264, 59901, 1.321, 1, 0, 1, 1), -- Heaving Plates of Protection
(45264, 60201, 1.245, 1, 0, 1, 1), -- Phase-Twister Leggings
(45264, 68608, 1.188, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45264, 68729, 0.9802, 1, 0, 1, 1), -- Elementium Lockbox
(45264, 67539, 0.0963, 1, 0, 1, 1), -- Tiny Treasure Chest
(45264, 52719, 0.0138, 1, 0, 1, 1), -- Greater Celestial Essence
(45266, 53010, 33.4, 1, 0, 1, 6), -- Embersilk Cloth
(45266, 68198, 11.6, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45266, 58268, 5.6, 1, 0, 1, 1), -- Roasted Beef
(45266, 58256, 5.1, 1, 0, 1, 1), -- Sparkling Oasis Water
(45266, 60201, 1.357, 1, 0, 1, 1), -- Phase-Twister Leggings
(45266, 59901, 1.32, 1, 0, 1, 1), -- Heaving Plates of Protection
(45266, 68608, 1.104, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45266, 68729, 1.095, 1, 0, 1, 1), -- Elementium Lockbox
(45266, 67539, 0.0856, 1, 0, 1, 1), -- Tiny Treasure Chest
(45267, 53010, 49.38, 1, 0, 1, 1), -- Embersilk Cloth
(45267, 68198, 14.3, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45267, 58268, 6.3, 1, 0, 1, 1), -- Roasted Beef
(45267, 68197, 5.2, 1, 0, 1, 2), -- Scavenged Animal Parts
(45267, 58256, 4.4, 1, 0, 1, 1), -- Sparkling Oasis Water
(45267, 68729, 1.097, 1, 0, 1, 1), -- Elementium Lockbox
(45267, 59901, 0.3835, 1, 0, 1, 1), -- Heaving Plates of Protection
(45267, 60201, 0.3564, 1, 0, 1, 1), -- Phase-Twister Leggings
(45267, 68608, 0.3461, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45267, 67539, 0.0948, 1, 0, 1, 1), -- Tiny Treasure Chest
(45267, 52719, 0.0105, 1, 0, 1, 1), -- Greater Celestial Essence
(47081, 62421, 59.29, 1, 0, 1, 1), -- Scintillating Crystals
(47081, 62435, 14.18, 1, 0, 1, 1), -- Conductive Shards
(47081, 52325, 9.471, 1, 0, 1, 1), -- Volatile Fire
(47081, 59901, 0.9575, 1, 0, 1, 1), -- Heaving Plates of Protection
(47081, 68608, 0.946, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47081, 60201, 0.7498, 1, 0, 1, 1), -- Phase-Twister Leggings
(47081, 68729, 0.6518, 1, 0, 1, 1), -- Elementium Lockbox
(47086, 62421, 65.53, 1, 0, 1, 1), -- Scintillating Crystals
(47086, 62435, 14.91, 1, 0, 1, 1), -- Conductive Shards
(47086, 52325, 10.1, 1, 0, 1, 1), -- Volatile Fire
(47086, 58268, 3.4, 1, 0, 1, 1), -- Roasted Beef
(47086, 60201, 0.9075, 1, 0, 1, 1), -- Phase-Twister Leggings
(47086, 68608, 0.8964, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47086, 59901, 0.8559, 1, 0, 1, 1), -- Heaving Plates of Protection
(47086, 68729, 0.8116, 1, 0, 1, 1), -- Elementium Lockbox
(47086, 52719, 0.0282, 1, 0, 1, 1), -- Greater Celestial Essence
(47087, 53010, 31.7, 1, 0, 1, 6), -- Embersilk Cloth
(47087, 68198, 12.4, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(47087, 58268, 6.9, 1, 0, 1, 1), -- Roasted Beef
(47087, 58256, 4.6, 1, 0, 1, 1), -- Sparkling Oasis Water
(47087, 68197, 3.2, 1, 0, 1, 2), -- Scavenged Animal Parts
(47087, 68608, 1.672, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47087, 59901, 1.379, 1, 0, 1, 1), -- Heaving Plates of Protection
(47087, 60201, 1.24, 1, 0, 1, 1), -- Phase-Twister Leggings
(47087, 68729, 1.113, 1, 0, 1, 1), -- Elementium Lockbox
(47150, 62421, 58.79, 1, 0, 1, 1), -- Scintillating Crystals
(47150, 62435, 14.73, 1, 0, 1, 1), -- Conductive Shards
(47150, 52327, 9.259, 1, 0, 1, 1), -- Volatile Earth
(47150, 60201, 0.8839, 1, 0, 1, 1), -- Phase-Twister Leggings
(47150, 68608, 0.8461, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47150, 59901, 0.8354, 1, 0, 1, 1), -- Heaving Plates of Protection
(47150, 68729, 0.7383, 1, 0, 1, 1), -- Elementium Lockbox
(47151, 62421, 60.79, 1, 0, 1, 1), -- Scintillating Crystals
(47151, 62435, 13.66, 1, 0, 1, 1), -- Conductive Shards
(47151, 52328, 9.891, 1, 0, 1, 1), -- Volatile Air
(47151, 58268, 3.1, 1, 0, 1, 1), -- Roasted Beef
(47151, 58256, 2.7, 1, 0, 1, 1), -- Sparkling Oasis Water
(47151, 60201, 1.105, 1, 0, 1, 1), -- Phase-Twister Leggings
(47151, 59901, 0.9624, 1, 0, 1, 1), -- Heaving Plates of Protection
(47151, 68729, 0.8314, 1, 0, 1, 1), -- Elementium Lockbox
(47151, 68608, 0.7289, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47152, 53010, 30.8, 1, 0, 1, 6), -- Embersilk Cloth
(47152, 68198, 12.4, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(47152, 58268, 6, 1, 0, 1, 1), -- Roasted Beef
(47152, 68197, 5.6, 1, 0, 1, 2), -- Scavenged Animal Parts
(47152, 58256, 3, 1, 0, 1, 1), -- Sparkling Oasis Water
(47152, 68608, 1.48, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47152, 60201, 1.356, 1, 0, 1, 1), -- Phase-Twister Leggings
(47152, 59901, 1.25, 1, 0, 1, 1), -- Heaving Plates of Protection
(47152, 68729, 1.159, 1, 0, 1, 1), -- Elementium Lockbox
(47161, 53010, 31.1, 1, 0, 1, 6), -- Embersilk Cloth
(47161, 68198, 11.1, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(47161, 58268, 8.6, 1, 0, 1, 1), -- Roasted Beef
(47161, 68197, 4.9, 1, 0, 1, 2), -- Scavenged Animal Parts
(47161, 58256, 4.5, 1, 0, 1, 1), -- Sparkling Oasis Water
(47161, 68608, 1.542, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(47161, 59901, 1.437, 1, 0, 1, 1), -- Heaving Plates of Protection
(47161, 60201, 1.268, 1, 0, 1, 1), -- Phase-Twister Leggings
(47161, 68729, 1.238, 1, 0, 1, 1); -- Elementium Lockbox

DELETE FROM `reference_loot_template` WHERE `entry` IN (59521);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(59521, 59520, 0, 1, 1, 1, 1), -- Unheeded Warning
(59521, 59521, 0, 1, 1, 1, 1), -- Soul Blade
(59521, 59525, 0, 1, 1, 1, 1), -- Chelley's Staff of Dark Mending
(59521, 60202, 0, 1, 1, 1, 1), -- Tsanga's Helm
(59521, 60210, 0, 1, 1, 1, 1), -- Crossfire Carbine
(59521, 60211, 0, 1, 1, 1, 1); -- Bracers of the Dark Pool
