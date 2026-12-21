-- 13 gameobject templates were quest givers (type 2) without data. None starts or ends a quest;
-- in 5.4.8 they are clickable objects (type 10, goober) with a lock, most with a spell, two for a quest.
-- Values: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16.
-- Left out: spell 127683 of 214477, which the 5.4.8 client data does not have.
-- Rerunnable: an UPDATE only touches a row that still is a quest giver without these values.

-- three Oubliette Shackles: cast Shatter Oubliette
UPDATE `gameobject_template` SET `type` = 10, `data0` = 43, `data3` = 3000, `data10` = 111595, `data23` = 1 WHERE `entry` IN (210527,210533,210535) AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data23` = 0;
-- Hozen in the Mist
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 3000, `data10` = 126382, `data14` = 24589, `data22` = 16604, `data23` = 1 WHERE `entry` = 212527 AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data14` = 0 AND `data22` = 0 AND `data23` = 0;
-- Fish Tales
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 3000, `data10` = 126383, `data14` = 24589, `data22` = 16604, `data23` = 1 WHERE `entry` = 212528 AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data14` = 0 AND `data22` = 0 AND `data23` = 0;
-- The Dark Heart of the Mogu
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 3000, `data10` = 126385, `data14` = 24589, `data22` = 16604, `data23` = 1 WHERE `entry` = 212529 AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data14` = 0 AND `data22` = 0 AND `data23` = 0;
-- What Is Worth Fighting For
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 3000, `data10` = 126386, `data14` = 24589, `data22` = 16604, `data23` = 1 WHERE `entry` = 212531 AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data14` = 0 AND `data22` = 0 AND `data23` = 0;
-- The Song of the Yaungol
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 3000, `data10` = 126387, `data14` = 24589, `data22` = 16604, `data23` = 1 WHERE `entry` = 212534 AND `type` = 2 AND `data0` = 0 AND `data3` = 0 AND `data10` = 0 AND `data14` = 0 AND `data22` = 0 AND `data23` = 0;
-- Pheromone Mine, for quest 31504
UPDATE `gameobject_template` SET `type` = 10, `data0` = 1690, `data1` = 31504, `data3` = 5000, `data10` = 126873, `data23` = 1 WHERE `entry` = 214341 AND `type` = 2 AND `data0` = 0 AND `data1` = 0 AND `data3` = 0 AND `data10` = 0 AND `data23` = 0;
-- Deactivate Final Spirit Wall
UPDATE `gameobject_template` SET `type` = 10, `data0` = 93, `data3` = 1000 WHERE `entry` = 214477 AND `type` = 2 AND `data0` = 0 AND `data3` = 0;
-- Powder Magazine, for quest 32128
UPDATE `gameobject_template` SET `type` = 10, `flags` = 4, `data0` = 1852, `data1` = 32128, `data3` = 3000, `data10` = 133552, `data23` = 1 WHERE `entry` = 216231 AND `type` = 2 AND `flags` = 0 AND `data0` = 0 AND `data1` = 0 AND `data3` = 0 AND `data10` = 0 AND `data23` = 0;
-- Untamed Amber
UPDATE `gameobject_template` SET `type` = 10, `data0` = 1691, `data2` = 34538, `data3` = 3000, `data5` = 1, `data22` = 19763 WHERE `entry` = 216360 AND `type` = 2 AND `data0` = 0 AND `data2` = 0 AND `data3` = 0 AND `data5` = 0 AND `data22` = 0;
-- A Keg of Metal Brew
UPDATE `gameobject_template` SET `type` = 10, `data0` = 43, `data3` = 3000 WHERE `entry` = 216362 AND `type` = 2 AND `data0` = 0 AND `data3` = 0;
