-- Trash of Dragon Soul: 5.4.8 loot and gold.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The world drops the source repeats in every list are in shared lists (reference_loot_template 850001 to 850003 and 870002 to 870006).
-- A creature rolls each shared list once, with the chance its own rows for those items add up to in the source.
-- The creatures with a 25-man template of their own use the list of the normal one there too.

UPDATE `creature_template` SET `lootid` = 57158, `mingold` = 180755, `maxgold` = 180755 WHERE `entry` IN (57158, 57292); -- Earthen Destroyer
UPDATE `creature_template` SET `lootid` = 57159, `mingold` = 155678, `maxgold` = 155678 WHERE `entry` IN (57159, 57293); -- Earthen Soldier
UPDATE `creature_template` SET `lootid` = 57160, `mingold` = 175379, `maxgold` = 175379 WHERE `entry` IN (57160, 57294); -- Ancient Water Lord
UPDATE `creature_template` SET `lootid` = 57875, `mingold` = 165734, `maxgold` = 165734 WHERE `entry` = 57875; -- Eye of Go'rath
UPDATE `creature_template` SET `lootid` = 57877, `mingold` = 177981, `maxgold` = 177981 WHERE `entry` = 57877; -- Flail of Go'rath
UPDATE `creature_template` SET `lootid` = 57890, `mingold` = 176980, `maxgold` = 176980 WHERE `entry` = 57890; -- Claw of Go'rath
UPDATE `creature_template` SET `lootid` = 57280, `mingold` = 102030, `maxgold` = 102030 WHERE `entry` IN (57280, 57296); -- Twilight Siege Captain
UPDATE `creature_template` SET `lootid` = 57333, `mingold` = 174737, `maxgold` = 174737 WHERE `entry` IN (57333, 57425); -- Acidic Globule
UPDATE `creature_template` SET `lootid` = 57382, `mingold` = 172449, `maxgold` = 172449 WHERE `entry` IN (57382, 57426); -- Dark Globule
UPDATE `creature_template` SET `lootid` = 57384, `mingold` = 171309, `maxgold` = 171309 WHERE `entry` IN (57384, 57427); -- Cobalt Globule
UPDATE `creature_template` SET `lootid` = 57386, `mingold` = 172260, `maxgold` = 172260 WHERE `entry` IN (57386, 57428); -- Crimson Globule
UPDATE `creature_template` SET `lootid` = 57387, `mingold` = 175007, `maxgold` = 175007 WHERE `entry` = 57387; -- Glowing Globule
UPDATE `creature_template` SET `lootid` = 57388, `mingold` = 174128, `maxgold` = 174128 WHERE `entry` IN (57388, 57430); -- Shadowed Globule

DELETE FROM `creature_loot_template` WHERE `entry` IN (57158, 57159, 57160, 57875, 57877, 57890, 57280, 57333, 57382, 57384, 57386, 57387, 57388);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(57158, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57158, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57158, 850001, 0.6227, 1, 0, -850001, 1), -- uncommon world drops, level 85
(57158, 850002, 4.373, 1, 0, -850002, 1), -- poor world drops, level 85
(57159, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57159, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57160, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57160, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57160, 850001, 31.41, 1, 0, -850001, 1), -- uncommon world drops, level 85
(57160, 850002, 48.52, 1, 0, -850002, 1), -- poor world drops, level 85
(57160, 850003, 3.757, 1, 0, -850003, 1), -- rare world drops, level 85
(57160, 870005, 0.6958, 1, 0, -870005, 1), -- epic world drops
(57875, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57875, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57875, 850001, 26.43, 1, 0, -850001, 1), -- uncommon world drops, level 85
(57875, 850002, 46.71, 1, 0, -850002, 1), -- poor world drops, level 85
(57875, 850003, 2.854, 1, 0, -850003, 1), -- rare world drops, level 85
(57875, 870005, 1.343, 1, 0, -870005, 1), -- epic world drops
(57877, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57877, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57890, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57890, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57890, 850001, 3.331, 1, 0, -850001, 1), -- uncommon world drops, level 85
(57890, 850003, 1.02, 1, 0, -850003, 1), -- rare world drops, level 85
(57280, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57280, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57333, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57333, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57333, 870003, 2.666, 1, 0, -870003, 1), -- poor world drops, level 87
(57382, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57382, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57384, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57384, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57384, 870003, 2.647, 1, 0, -870003, 1), -- poor world drops, level 87
(57386, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57386, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57386, 870002, 0.981, 1, 0, -870002, 1), -- uncommon world drops, level 87
(57386, 870003, 1.731, 1, 0, -870003, 1), -- poor world drops, level 87
(57387, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57387, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57388, 72002, 3.5, 1, 0, -72002, 1), -- patterns and plans of Dragon Soul
(57388, 78882, 1.5, 1, 0, -78882, 1), -- epics of the Dragon Soul trash
(57388, 870003, 3.671, 1, 0, -870003, 1), -- poor world drops, level 87
(57158, 68729, 2.102, 1, 0, 1, 1), -- Elementium Lockbox
(57159, 68729, 3.161, 1, 0, 1, 1), -- Elementium Lockbox
(57160, 68729, 3.756, 1, 0, 1, 1), -- Elementium Lockbox
(57160, 67539, 0.1739, 1, 0, 1, 1), -- Tiny Treasure Chest
(57875, 68729, 3.224, 1, 0, 1, 1), -- Elementium Lockbox
(57877, 68729, 2.41, 1, 0, 1, 1), -- Elementium Lockbox
(57890, 68729, 1.971, 1, 0, 1, 1), -- Elementium Lockbox
(57333, 68729, 3.11, 1, 0, 1, 1), -- Elementium Lockbox
(57382, 68729, 2.567, 1, 0, 1, 1), -- Elementium Lockbox
(57384, 68729, 2.62, 1, 0, 1, 1), -- Elementium Lockbox
(57387, 68729, 1.873, 1, 0, 1, 1), -- Elementium Lockbox
(57388, 68729, 1.57, 1, 0, 1, 1); -- Elementium Lockbox

DELETE FROM `reference_loot_template` WHERE `entry` IN (72002, 78882);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(72002, 71999, 0, 1, 1, 1, 1), -- Pattern: Leggings of Nature's Champion
(72002, 72000, 0, 1, 1, 1, 1), -- Pattern: World Mender's Pants
(72002, 72001, 0, 1, 1, 1, 1), -- Plans: Pyrium Legplates of Purified Evil
(72002, 72002, 0, 1, 1, 1, 1), -- Pattern: Lavaquake Legwraps
(72002, 72003, 0, 1, 1, 1, 1), -- Pattern: Dreamwraps of the Light
(72002, 72004, 0, 1, 1, 1, 1), -- Pattern: Bracers of Unconquered Power
(72002, 72005, 0, 1, 1, 1, 1), -- Pattern: Deathscale Leggings
(72002, 72006, 0, 1, 1, 1, 1), -- Pattern: Bladeshadow Leggings
(72002, 72007, 0, 1, 1, 1, 1), -- Pattern: Rended Earth Leggings
(72002, 72008, 0, 1, 1, 1, 1), -- Pattern: Bracers of Flowing Serenity
(72002, 72009, 0, 1, 1, 1, 1), -- Pattern: Thundering Deathscale Wristguards
(72002, 72010, 0, 1, 1, 1, 1), -- Pattern: Bladeshadow Wristguards
(72002, 72011, 0, 1, 1, 1, 1), -- Pattern: Bracers of the Hunter-Killer
(72002, 72012, 0, 1, 1, 1, 1), -- Plans: Unstoppable Destroyer's Legplates
(72002, 72013, 0, 1, 1, 1, 1), -- Plans: Foundations of Courage
(72002, 72014, 0, 1, 1, 1, 1), -- Plans: Soul Redeemer Bracers
(72002, 72015, 0, 1, 1, 1, 1), -- Plans: Bracers of Destructive Strength
(72002, 72016, 0, 1, 1, 1, 1), -- Plans: Titanguard Wristplates
(78882, 77192, 0, 1, 1, 1, 1), -- Ruinblaster Shotgun
(78882, 77938, 0, 1, 1, 1, 1), -- Dragonfire Orb
(78882, 78878, 0, 1, 1, 1, 1), -- Spine of the Thousand Cuts
(78882, 78879, 0, 1, 1, 1, 1), -- Sash of Relentless Truth
(78882, 78882, 0, 1, 1, 1, 1), -- Nightblind Cinch
(78882, 78884, 0, 1, 1, 1, 1), -- Girdle of Fungal Dreams
(78882, 78885, 0, 1, 1, 1, 1), -- Dragoncarver Belt
(78882, 78886, 0, 1, 1, 1, 1), -- Belt of Ghostly Graces
(78882, 78887, 0, 1, 1, 1, 1), -- Girdle of Soulful Mending
(78882, 78888, 0, 1, 1, 1, 1), -- Waistguard of Bleeding Bone
(78882, 78889, 0, 1, 1, 1, 1); -- Waistplate of the Desecrated Future
