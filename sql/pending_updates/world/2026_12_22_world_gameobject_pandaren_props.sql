-- 20 gameobject templates held older objects (Elwynn Fence, Fire Totem and others). In 5.4.8 these ids are
-- Pandaren props in the Valley of the Four Winds: 18 buttons without a name and 2 quest chests.
-- Values: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16; the build stamps come from there.
-- That release keeps the older names on the two chests. Yoon's Apples and Yoon's Craneberries are the names in
-- its ruRU locale rows and on Wowhead MoP Classic, and they match the chests' loot.
-- No spawn, quest, condition, SmartAI row, C++ script or SpellEffect.dbc row uses the older objects.
-- data1 and data6 are listed because their column default is -1.
-- Rerunnable: every INSERT follows a DELETE of the same keys.
DELETE FROM `gameobject_template` WHERE `entry` IN (
    211020, 211022, 211029, 211032, 211033, 211034, 211035, 211036, 211050, 211051,
    211052, 211053, 211054, 211062, 211063, 211064, 211065, 211067, 211068, 211084);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`faction`,`flags`,`size`,`data0`,`data1`,`data2`,`data6`,`WDBVerified`) VALUES
(211020,3,9605,'Yoon''s Apples',0,0,1,43,41460,0,0,18019), -- apple barrel
(211022,3,11338,'Yoon''s Craneberries',0,0,0.4,43,41462,0,0,18019), -- grain basket
(211029,1,10782,'',114,0,1,0,0,0,0,18414), -- scarecrow
(211032,1,11358,'',114,0,1,0,0,0,0,18414), -- rice sieve
(211033,1,11357,'',114,0,1,0,0,0,0,18414), -- ladder
(211034,1,11354,'',114,0,1,0,0,0,0,18414), -- sack
(211035,1,10776,'',114,0,1,0,0,0,0,18414), -- hoe
(211036,1,11346,'',114,0,1,0,0,0,0,18414), -- keg
(211050,1,11340,'',114,0,1,0,0,0,0,18414), -- weapon
(211051,1,11341,'',114,0,1,0,0,0,0,18414), -- weapon
(211052,1,11341,'',114,0,1,0,0,0,0,18414), -- weapon
(211053,1,11342,'',114,0,1,0,0,0,0,18414), -- anvil hammer
(211054,1,11342,'',114,0,1,0,0,0,0,18414), -- anvil hammer
(211062,1,11347,'',114,0,1,0,0,0,0,18414), -- keg
(211063,1,11345,'',114,0,1,0,0,0,0,18414), -- keg
(211064,1,11346,'',114,0,1,0,0,0,0,18414), -- keg
(211065,1,11346,'',114,0,1,0,0,0,0,18414), -- keg
(211067,1,11344,'',114,0,1,0,0,0,0,18414), -- bamboo mug
(211068,1,11344,'',114,0,1,0,0,0,0,18414), -- bamboo mug
(211084,1,11349,'',114,0,0.58,0,0,0,0,18414); -- grain bucket

-- Loot of the two chests: 8 Yoon's Apple, 50 Yoon's Craneberry, only for a quest that asks for them.
DELETE FROM `gameobject_loot_template` WHERE (`entry`,`item`) IN ((41460,80234),(41462,80235));
INSERT INTO `gameobject_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(41460,80234,-100,1,0,8,8),
(41462,80235,-100,1,0,50,50);
