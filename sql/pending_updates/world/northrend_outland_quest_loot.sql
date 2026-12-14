-- Quest objective items 5.4.8 drops from spawned holders that have no source for them, region northrend.
-- Generated from the alexkulya/pandaria_5.4.8 world database, release 2026_08_16.
-- Only the rows that drop the quest item, not the holders' whole loot. Rerunnable: template UPDATEs are
-- guarded by the empty value they replace; each written loot row and its conditions are deleted and rewritten.
-- 24 loot rows, 22 loot ids set, 0 conditions.

UPDATE `creature_template` SET `lootid`=42527 WHERE `entry`=42527 AND `lootid`=0;
UPDATE `creature_template` SET `skinloot`=42527 WHERE `entry`=42527 AND `skinloot`=0;
UPDATE `creature_template` SET `lootid`=42606 WHERE `entry`=42606 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=42607 WHERE `entry`=42607 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=42780 WHERE `entry`=42780 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43123 WHERE `entry`=43123 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43158 WHERE `entry`=43158 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43181 WHERE `entry`=43181 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43218 WHERE `entry`=43218 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43339 WHERE `entry`=43339 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43367 WHERE `entry`=43367 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43368 WHERE `entry`=43368 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43456 WHERE `entry`=43456 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43598 WHERE `entry`=43598 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=43992 WHERE `entry`=43992 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44220 WHERE `entry`=44220 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44221 WHERE `entry`=44221 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44847 WHERE `entry`=44847 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44849 WHERE `entry`=44849 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44855 WHERE `entry`=44855 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44879 WHERE `entry`=44879 AND `lootid`=0;
UPDATE `creature_template` SET `lootid`=44988 WHERE `entry`=44988 AND `lootid`=0;
DELETE FROM `creature_loot_template` WHERE (`entry`,`item`) IN ((29915,41843),(42527,58168),(42606,58501),(42607,58501),(42780,58168),(43123,59062),(43158,60814),(43181,58959),(43218,60264),(43339,58959),(43367,60767),(43368,60767),(43456,59144),(43598,59323),(43992,60383),(44220,60487),(44221,60383),(44847,60745),(44849,60745),(44855,60745),(44879,60264),(44988,60814),(55601,50219));
INSERT INTO `creature_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(29915,41843,-100,1,0,1,1),
(42527,58168,-89.7146,1,0,1,1),
(42606,58501,-100,1,0,1,1),
(42607,58501,-100,1,0,1,1),
(42780,58168,-61.144,1,0,1,1),
(43123,59062,-75.3257,1,0,1,1),
(43158,60814,-38.2209,1,0,1,1),
(43181,58959,-42.2417,1,0,1,1),
(43218,60264,-85.5141,1,0,1,1),
(43339,58959,-25.537,1,0,1,1),
(43367,60767,-12.4672,1,0,1,1),
(43368,60767,-42.0796,1,0,1,1),
(43456,59144,-100,1,0,1,1),
(43598,59323,-100,1,0,1,1),
(43992,60383,-56.4154,1,0,1,1),
(44220,60487,-87.957,1,0,1,1),
(44221,60383,-19.4157,1,0,1,1),
(44847,60745,-31.3556,1,0,1,1),
(44849,60745,-29.9617,1,0,1,1),
(44855,60745,-15.2627,1,0,1,1),
(44879,60264,-0.4001,1,0,1,1),
(44988,60814,-2.1245,1,0,1,1),
(55601,50219,0.00220478,1,0,1,1);
DELETE FROM `skinning_loot_template` WHERE (`entry`,`item`) IN ((42527,58168));
INSERT INTO `skinning_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(42527,58168,0.3723,1,0,1,1);

-- Quest objective items 5.4.8 drops from spawned holders that have no source for them, region outland.
-- Generated from the alexkulya/pandaria_5.4.8 world database, release 2026_08_16.
-- Only the rows that drop the quest item, not the holders' whole loot. Rerunnable: template UPDATEs are
-- guarded by the empty value they replace; each written loot row and its conditions are deleted and rewritten.
-- 8 loot rows, 1 loot ids set, 0 conditions.

UPDATE `creature_template` SET `lootid`=19400 WHERE `entry`=19400 AND `lootid`=0;
DELETE FROM `creature_loot_template` WHERE (`entry`,`item`) IN ((16863,23214),(16879,23214),(16880,23214),(18456,25850),(18457,25850),(19263,28047),(19312,28099),(19400,31252));
INSERT INTO `creature_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(16863,23214,-15,1,0,1,1),
(16879,23214,-15,1,0,1,1),
(16880,23214,-15,1,0,1,1),
(18456,25850,-15,1,0,1,1),
(18457,25850,-15,1,0,1,1),
(19263,28047,-100,1,0,1,1),
(19312,28099,-100,1,0,1,1),
(19400,31252,-100,1,0,1,1);
