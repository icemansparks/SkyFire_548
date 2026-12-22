-- Level 87 trash of the Bastion of Twilight: 5.4.8 loot and gold, and the shared world drop lists of level 87.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The world drops the source repeats in every list are in shared lists (reference_loot_template 850001 to 850003 and 870002 to 870006).
-- A creature rolls each shared list once, with the chance its own rows for those items add up to in the source.
-- The 25-man template of the Twilight Portal Shaper (50201) uses the list of the normal one.

UPDATE `creature_template` SET `lootid` = 45265, `mingold` = 174634, `maxgold` = 174634 WHERE `entry` = 45265; -- Twilight Soul Blade
UPDATE `creature_template` SET `lootid` = 45687, `mingold` = 175178, `maxgold` = 175178 WHERE `entry` = 45687; -- Twilight-Shifter
UPDATE `creature_template` SET `lootid` = 45699, `mingold` = 175176, `maxgold` = 175176 WHERE `entry` = 45699; -- Twilight Shadow Mender
UPDATE `creature_template` SET `lootid` = 45700, `mingold` = 174820, `maxgold` = 174820 WHERE `entry` IN (45700, 50201); -- Twilight Portal Shaper
UPDATE `creature_template` SET `lootid` = 49813, `mingold` = 325407, `maxgold` = 325407 WHERE `entry` = 49813; -- Evolved Drakonaar
UPDATE `creature_template` SET `lootid` = 49817, `mingold` = 175154, `maxgold` = 175154 WHERE `entry` = 49817; -- Bound Inferno
UPDATE `creature_template` SET `lootid` = 49821, `mingold` = 175040, `maxgold` = 175040 WHERE `entry` = 49821; -- Bound Zephyr
UPDATE `creature_template` SET `lootid` = 49825, `mingold` = 174584, `maxgold` = 174584 WHERE `entry` = 49825; -- Bound Deluge
UPDATE `creature_template` SET `lootid` = 49826, `mingold` = 175074, `maxgold` = 175074 WHERE `entry` = 49826; -- Bound Rumbler

DELETE FROM `reference_loot_template` WHERE `entry` IN (870002, 870003, 870004);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(870002, 55288, 0.835, 1, 1, 1, 1), -- Irontree Axe
(870002, 55297, 0.955, 1, 1, 1, 1), -- Irontree Broadaxe
(870002, 55306, 0.173, 1, 1, 1, 1), -- Irontree Bow
(870002, 55315, 1.368, 1, 1, 1, 1), -- Blackwolf Cloak
(870002, 55324, 0.223, 1, 1, 1, 1), -- Irontree Crossbow
(870002, 55333, 1.205, 1, 1, 1, 1), -- Irontree Dagger
(870002, 55342, 0.737, 1, 1, 1, 1), -- Irontree Staff
(870002, 55351, 1.116, 1, 1, 1, 1), -- Irontree Knuckles
(870002, 55360, 0.306, 1, 1, 1, 1), -- Irontree Gun
(870002, 55369, 1.916, 1, 1, 1, 1), -- Blackwolf Scepter
(870002, 55378, 1.385, 1, 1, 1, 1), -- Blackwolf Crystal
(870002, 55387, 1.14, 1, 1, 1, 1), -- Irontree Mace
(870002, 55396, 0.847, 1, 1, 1, 1), -- Irontree Hammer
(870002, 55405, 2.629, 1, 1, 1, 1), -- Blackwolf Amulet
(870002, 55414, 0.884, 1, 1, 1, 1), -- Irontree Spear
(870002, 55423, 5.701, 1, 1, 1, 1), -- Blackwolf Ring
(870002, 55432, 1.285, 1, 1, 1, 1), -- Crystalvein Shield
(870002, 55441, 4.128, 1, 1, 1, 1), -- Blackwolf Spellblade
(870002, 55450, 0.755, 1, 1, 1, 1), -- Irontree Staff
(870002, 55459, 1.242, 1, 1, 1, 1), -- Irontree Sword
(870002, 55468, 0.612, 1, 1, 1, 1), -- Irontree Greatsword
(870002, 55486, 2.73, 1, 1, 1, 1), -- Blackwolf Wand
(870002, 55495, 1.965, 1, 1, 1, 1), -- Crystalvein Vambraces
(870002, 55504, 2.195, 1, 1, 1, 1), -- Crystalvein Breastplate
(870002, 55513, 2.006, 1, 1, 1, 1), -- Crystalvein Sabatons
(870002, 55522, 1.968, 1, 1, 1, 1), -- Crystalvein Gauntlets
(870002, 55531, 2.071, 1, 1, 1, 1), -- Crystalvein Helm
(870002, 55540, 2.127, 1, 1, 1, 1), -- Crystalvein Legplates
(870002, 55549, 1.915, 1, 1, 1, 1), -- Crystalvein Pauldrons
(870002, 55558, 1.798, 1, 1, 1, 1), -- Crystalvein Girdle
(870002, 55567, 1.773, 1, 1, 1, 1), -- Talondeep Bracers
(870002, 55576, 1.831, 1, 1, 1, 1), -- Talondeep Vest
(870002, 55585, 1.982, 1, 1, 1, 1), -- Talondeep Greaves
(870002, 55594, 2.252, 1, 1, 1, 1), -- Talondeep Gauntlets
(870002, 55603, 2.156, 1, 1, 1, 1), -- Talondeep Helm
(870002, 55612, 2.071, 1, 1, 1, 1), -- Talondeep Legguards
(870002, 55621, 1.825, 1, 1, 1, 1), -- Talondeep Spaulders
(870002, 55630, 1.95, 1, 1, 1, 1), -- Talondeep Belt
(870002, 55639, 1.762, 1, 1, 1, 1), -- Ravenholdt Bindings
(870002, 55648, 1.774, 1, 1, 1, 1), -- Ravenholdt Jerkin
(870002, 55657, 1.796, 1, 1, 1, 1), -- Ravenholdt Boots
(870002, 55666, 1.917, 1, 1, 1, 1), -- Ravenholdt Gloves
(870002, 55675, 1.64, 1, 1, 1, 1), -- Ravenholdt Hood
(870002, 55684, 1.891, 1, 1, 1, 1), -- Ravenholdt Britches
(870002, 55693, 1.753, 1, 1, 1, 1), -- Ravenholdt Shoulders
(870002, 55702, 1.675, 1, 1, 1, 1), -- Ravenholdt Waistband
(870002, 55711, 2.614, 1, 1, 1, 1), -- Bluefen Wristwraps
(870002, 55720, 2.405, 1, 1, 1, 1), -- Bluefen Robe
(870002, 55729, 2.89, 1, 1, 1, 1), -- Bluefen Sandals
(870002, 55738, 2.648, 1, 1, 1, 1), -- Bluefen Handwraps
(870002, 55747, 2.868, 1, 1, 1, 1), -- Bluefen Cowl
(870002, 55756, 2.855, 1, 1, 1, 1), -- Bluefen Leggings
(870002, 55765, 2.629, 1, 1, 1, 1), -- Bluefen Shoulderpads
(870002, 55774, 2.826, 1, 1, 1, 1), -- Bluefen Cord
(870003, 55477, 0.226, 1, 1, 1, 1), -- Irontree Knives
(870003, 62063, 3.014, 1, 1, 1, 1), -- Shattered War Mace
(870003, 62064, 4.32, 1, 1, 1, 1), -- Warped Greatsword
(870003, 62065, 4.289, 1, 1, 1, 1), -- Melted Cleaver
(870003, 62066, 3.08, 1, 1, 1, 1), -- Wolk's Blunted Shiv
(870003, 62067, 4.243, 1, 1, 1, 1), -- Flamewashed Mace
(870003, 62068, 4.544, 1, 1, 1, 1), -- Knog's Bow of Ineptitude
(870003, 62069, 3.368, 1, 1, 1, 1), -- Plugged Rifle
(870003, 62070, 4.768, 1, 1, 1, 1), -- Rusted Timber Axe
(870003, 62071, 2.546, 1, 1, 1, 1), -- Corroded Blade
(870003, 62072, 3.54, 1, 1, 1, 1), -- Robble's Wobbly Staff
(870003, 62105, 2.052, 1, 1, 1, 1), -- Bleached Plate Pants
(870003, 62106, 1.976, 1, 1, 1, 1), -- Bleached Plate Gloves
(870003, 62107, 1.947, 1, 1, 1, 1), -- Singed Belt
(870003, 62108, 2.151, 1, 1, 1, 1), -- Singed Armor
(870003, 62109, 1.871, 1, 1, 1, 1), -- Sodden Cloth Vest
(870003, 62110, 2.039, 1, 1, 1, 1), -- Sodden Cloth Shoulderpads
(870003, 62111, 1.898, 1, 1, 1, 1), -- Singed Shoulderpads
(870003, 62112, 2.517, 1, 1, 1, 1), -- Singed Pants
(870003, 62113, 2.196, 1, 1, 1, 1), -- Singed Gloves
(870003, 62114, 2, 1, 1, 1, 1), -- Singed Bracers
(870003, 62115, 2.134, 1, 1, 1, 1), -- Singed Boots
(870003, 62116, 2.108, 1, 1, 1, 1), -- Sodden Cloth Pants
(870003, 62117, 2.165, 1, 1, 1, 1), -- Sodden Cloth Gloves
(870003, 62118, 1.823, 1, 1, 1, 1), -- Sodden Cloth Bracers
(870003, 62119, 1.792, 1, 1, 1, 1), -- Sodden Cloth Boots
(870003, 62120, 1.546, 1, 1, 1, 1), -- Sodden Cloth Belt
(870003, 62121, 1.777, 1, 1, 1, 1), -- Sooty Mail Shoulderpads
(870003, 62122, 2.065, 1, 1, 1, 1), -- Sooty Mail Pants
(870003, 62123, 2.021, 1, 1, 1, 1), -- Sooty Mail Gloves
(870003, 62124, 1.971, 1, 1, 1, 1), -- Sooty Mail Bracers
(870003, 62125, 1.967, 1, 1, 1, 1), -- Sooty Mail Boots
(870003, 62126, 1.811, 1, 1, 1, 1), -- Bleached Plate Chestpiece
(870003, 62127, 1.908, 1, 1, 1, 1), -- Bleached Plate Shoulderpads
(870003, 62128, 1.913, 1, 1, 1, 1), -- Bleached Plate Bracers
(870003, 62129, 1.515, 1, 1, 1, 1), -- Bleached Plate Boots
(870003, 62130, 1.888, 1, 1, 1, 1), -- Bleached Plate Belt
(870003, 62131, 1.918, 1, 1, 1, 1), -- Sooty Mail Belt
(870003, 62132, 1.879, 1, 1, 1, 1), -- Sooty Mail Armor
(870003, 62133, 1.55, 1, 1, 1, 1), -- Sodden Cloth Hat
(870003, 62134, 1.85, 1, 1, 1, 1), -- Bleached Plate Helmet
(870003, 62135, 1.747, 1, 1, 1, 1), -- Singed Leather Helmet
(870003, 62136, 2.067, 1, 1, 1, 1), -- Sooty Mail Circlet
(870004, 66941, 5.671, 1, 1, 1, 1), -- Triple-Loop Belt
(870004, 66942, 6.108, 1, 1, 1, 1), -- Immaculate Br'etc Signet
(870004, 66972, 6.477, 1, 1, 1, 1), -- Crystalline Geoknife
(870004, 66973, 5.847, 1, 1, 1, 1), -- Ravenheart Longbow
(870004, 66974, 4.905, 1, 1, 1, 1), -- Nightrend Choker
(870004, 66975, 4.8, 1, 1, 1, 1), -- Hood of the Crying Rogue
(870004, 66976, 5.884, 1, 1, 1, 1), -- Spaulders of the Savage Beast
(870004, 66992, 7.741, 1, 1, 1, 1), -- Harbinger's Breastplate
(870004, 66993, 4.234, 1, 1, 1, 1), -- Sorrow's End
(870004, 66994, 4.699, 1, 1, 1, 1), -- Soul's Anguish
(870004, 67067, 5.151, 1, 1, 1, 1), -- Belt of Guardianship
(870004, 67069, 4.61, 1, 1, 1, 1), -- Shade of Death
(870004, 67071, 3.661, 1, 1, 1, 1), -- Staff of Old Woes
(870004, 67123, 5.373, 1, 1, 1, 1), -- Sinman's Helm of Succor
(870004, 67124, 6.207, 1, 1, 1, 1), -- Zulian Swirling Shield
(870004, 67125, 6.807, 1, 1, 1, 1), -- Bone-Inlaid Sarcophagus Key
(870004, 67126, 6.021, 1, 1, 1, 1), -- Roffle's Ruffly Gloves
(870004, 67127, 5.804, 1, 1, 1, 1); -- Bracers of Caustic Purification

DELETE FROM `creature_loot_template` WHERE `entry` IN (45265, 45687, 45699, 45700, 49813, 49817, 49821, 49825, 49826);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(45265, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45265, 870002, 16.49, 1, 0, -870002, 1), -- uncommon world drops, level 87
(45265, 870003, 10.25, 1, 0, -870003, 1), -- poor world drops, level 87
(45265, 870004, 0.5792, 1, 0, -870004, 1), -- rare world drops, level 87
(45265, 870005, 0.1765, 1, 0, -870005, 1), -- epic world drops
(45265, 870006, 0.235, 1, 0, -870006, 1), -- recipes
(45687, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45687, 870002, 14.7, 1, 0, -870002, 1), -- uncommon world drops, level 87
(45687, 870003, 9.397, 1, 0, -870003, 1), -- poor world drops, level 87
(45687, 870004, 0.4356, 1, 0, -870004, 1), -- rare world drops, level 87
(45687, 870005, 0.1373, 1, 0, -870005, 1), -- epic world drops
(45687, 870006, 0.1827, 1, 0, -870006, 1), -- recipes
(45699, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45699, 870002, 16.38, 1, 0, -870002, 1), -- uncommon world drops, level 87
(45699, 870003, 10.3, 1, 0, -870003, 1), -- poor world drops, level 87
(45699, 870004, 0.5376, 1, 0, -870004, 1), -- rare world drops, level 87
(45699, 870005, 0.1042, 1, 0, -870005, 1), -- epic world drops
(45699, 870006, 0.2869, 1, 0, -870006, 1), -- recipes
(45700, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(45700, 870002, 16.31, 1, 0, -870002, 1), -- uncommon world drops, level 87
(45700, 870003, 10.23, 1, 0, -870003, 1), -- poor world drops, level 87
(45700, 870004, 0.6233, 1, 0, -870004, 1), -- rare world drops, level 87
(45700, 870005, 0.1571, 1, 0, -870005, 1), -- epic world drops
(45700, 870006, 0.2016, 1, 0, -870006, 1), -- recipes
(49813, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(49813, 870002, 16.52, 1, 0, -870002, 1), -- uncommon world drops, level 87
(49813, 870003, 8.542, 1, 0, -870003, 1), -- poor world drops, level 87
(49813, 870004, 0.4768, 1, 0, -870004, 1), -- rare world drops, level 87
(49813, 870005, 0.2071, 1, 0, -870005, 1), -- epic world drops
(49813, 870006, 0.1442, 1, 0, -870006, 1), -- recipes
(49817, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(49817, 870002, 10.46, 1, 0, -870002, 1), -- uncommon world drops, level 87
(49817, 870003, 6.317, 1, 0, -870003, 1), -- poor world drops, level 87
(49817, 870004, 0.3771, 1, 0, -870004, 1), -- rare world drops, level 87
(49817, 870005, 0.112, 1, 0, -870005, 1), -- epic world drops
(49817, 870006, 0.0944, 1, 0, -870006, 1), -- recipes
(49821, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(49821, 870002, 10.7, 1, 0, -870002, 1), -- uncommon world drops, level 87
(49821, 870003, 6.174, 1, 0, -870003, 1), -- poor world drops, level 87
(49821, 870004, 0.3791, 1, 0, -870004, 1), -- rare world drops, level 87
(49821, 870005, 0.089, 1, 0, -870005, 1), -- epic world drops
(49821, 870006, 0.1051, 1, 0, -870006, 1), -- recipes
(49825, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(49825, 870002, 11.27, 1, 0, -870002, 1), -- uncommon world drops, level 87
(49825, 870003, 5.799, 1, 0, -870003, 1), -- poor world drops, level 87
(49825, 870004, 0.4972, 1, 0, -870004, 1), -- rare world drops, level 87
(49825, 870005, 0.0666, 1, 0, -870005, 1), -- epic world drops
(49825, 870006, 0.2205, 1, 0, -870006, 1), -- recipes
(49826, 59521, 2.5, 1, 0, -59521, 1), -- epics of the Bastion of Twilight trash
(49826, 870002, 10.5, 1, 0, -870002, 1), -- uncommon world drops, level 87
(49826, 870003, 8.101, 1, 0, -870003, 1), -- poor world drops, level 87
(49826, 870004, 0.4586, 1, 0, -870004, 1), -- rare world drops, level 87
(49826, 870005, 0.1073, 1, 0, -870005, 1), -- epic world drops
(49826, 870006, 0.074, 1, 0, -870006, 1), -- recipes
(45265, 53010, 36.4, 1, 0, 1, 6), -- Embersilk Cloth
(45265, 68198, 13.3, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45265, 58268, 7.4, 1, 0, 1, 1), -- Roasted Beef
(45265, 58256, 4.6, 1, 0, 1, 1), -- Sparkling Oasis Water
(45265, 68197, 4, 1, 0, 1, 2), -- Scavenged Animal Parts
(45265, 68608, 1.338, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45265, 59901, 1.304, 1, 0, 1, 1), -- Heaving Plates of Protection
(45265, 60201, 1.269, 1, 0, 1, 1), -- Phase-Twister Leggings
(45265, 68729, 1.1, 1, 0, 1, 1), -- Elementium Lockbox
(45265, 67539, 0.0868, 1, 0, 1, 1), -- Tiny Treasure Chest
(45687, 53010, 45.65, 1, 0, 1, 1), -- Embersilk Cloth
(45687, 68198, 13.7, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45687, 58256, 4.335, 1, 0, 1, 1), -- Sparkling Oasis Water
(45687, 58268, 4.2, 1, 0, 1, 1), -- Roasted Beef
(45687, 68197, 2.1, 1, 0, 1, 2), -- Scavenged Animal Parts
(45687, 59901, 1.429, 1, 0, 1, 1), -- Heaving Plates of Protection
(45687, 68729, 1.15, 1, 0, 1, 1), -- Elementium Lockbox
(45687, 60201, 1.142, 1, 0, 1, 1), -- Phase-Twister Leggings
(45687, 68608, 1.138, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45699, 53010, 45.12, 1, 0, 1, 1), -- Embersilk Cloth
(45699, 68198, 14.1, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45699, 58268, 6.1, 1, 0, 1, 1), -- Roasted Beef
(45699, 58256, 2, 1, 0, 1, 1), -- Sparkling Oasis Water
(45699, 60201, 1.237, 1, 0, 1, 1), -- Phase-Twister Leggings
(45699, 68729, 1.233, 1, 0, 1, 1), -- Elementium Lockbox
(45699, 68608, 1.171, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(45699, 59901, 1.154, 1, 0, 1, 1), -- Heaving Plates of Protection
(45699, 68197, 1, 1, 0, 1, 2), -- Scavenged Animal Parts
(45699, 52719, 0.0787, 1, 0, 1, 1), -- Greater Celestial Essence
(45700, 53010, 37.5, 1, 0, 1, 6), -- Embersilk Cloth
(45700, 58268, 6.9, 1, 0, 1, 1), -- Roasted Beef
(45700, 68197, 6.9, 1, 0, 1, 2), -- Scavenged Animal Parts
(45700, 68198, 5.6, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(45700, 58256, 4.2, 1, 0, 1, 1), -- Sparkling Oasis Water
(45700, 68729, 1.573, 1, 0, 1, 1), -- Elementium Lockbox
(45700, 59901, 1.325, 1, 0, 1, 1), -- Heaving Plates of Protection
(45700, 60201, 1.26, 1, 0, 1, 1), -- Phase-Twister Leggings
(45700, 68608, 1.116, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49813, 53010, 27.9, 1, 0, 1, 6), -- Embersilk Cloth
(49813, 68198, 12.1, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(49813, 68197, 7.1, 1, 0, 1, 2), -- Scavenged Animal Parts
(49813, 58268, 6.4, 1, 0, 1, 1), -- Roasted Beef
(49813, 58256, 4.3, 1, 0, 1, 1), -- Sparkling Oasis Water
(49813, 60201, 2.465, 1, 0, 1, 1), -- Phase-Twister Leggings
(49813, 59901, 2.446, 1, 0, 1, 1), -- Heaving Plates of Protection
(49813, 68608, 2.227, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49813, 68729, 1.048, 1, 0, 1, 1), -- Elementium Lockbox
(49817, 62421, 67.51, 1, 0, 1, 1), -- Scintillating Crystals
(49817, 62435, 15.8, 1, 0, 1, 1), -- Conductive Shards
(49817, 68729, 0.9144, 1, 0, 1, 1), -- Elementium Lockbox
(49817, 59901, 0.7576, 1, 0, 1, 1), -- Heaving Plates of Protection
(49817, 60201, 0.7203, 1, 0, 1, 1), -- Phase-Twister Leggings
(49817, 68608, 0.6979, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49821, 62421, 67.44, 1, 0, 1, 1), -- Scintillating Crystals
(49821, 62435, 15.21, 1, 0, 1, 1), -- Conductive Shards
(49821, 59901, 0.9443, 1, 0, 1, 1), -- Heaving Plates of Protection
(49821, 68729, 0.7881, 1, 0, 1, 1), -- Elementium Lockbox
(49821, 68608, 0.7844, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49821, 60201, 0.7807, 1, 0, 1, 1), -- Phase-Twister Leggings
(49825, 62421, 66.57, 1, 0, 1, 1), -- Scintillating Crystals
(49825, 62435, 14.67, 1, 0, 1, 1), -- Conductive Shards
(49825, 68729, 0.9413, 1, 0, 1, 1), -- Elementium Lockbox
(49825, 68608, 0.9324, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49825, 59901, 0.9013, 1, 0, 1, 1), -- Heaving Plates of Protection
(49825, 60201, 0.7193, 1, 0, 1, 1), -- Phase-Twister Leggings
(49826, 62421, 67.08, 1, 0, 1, 1), -- Scintillating Crystals
(49826, 62435, 15.29, 1, 0, 1, 1), -- Conductive Shards
(49826, 59901, 0.9018, 1, 0, 1, 1), -- Heaving Plates of Protection
(49826, 68729, 0.8649, 1, 0, 1, 1), -- Elementium Lockbox
(49826, 60201, 0.8353, 1, 0, 1, 1), -- Phase-Twister Leggings
(49826, 68608, 0.7059, 1, 0, 1, 1), -- Dragonwreck Throwing Axe
(49826, 52719, 0.0424, 1, 0, 1, 1); -- Greater Celestial Essence
