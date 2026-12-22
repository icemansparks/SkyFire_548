-- Twilight Portals of the Obsidian Sanctum (map 615), hidden until a drake opens the nearest one.
-- Source: TrinityCore 4.3.4 (TDB 434.22011, guids 6409-6412), because the 5.4.8 world DB of alexkulya/pandaria_5.4.8 has
-- only one of the four. Its template 193988 is the same in both. The raid is unchanged since Wrath.
-- spawnMask 24 is 10 and 25-man (1 << DifficultyID), as the other spawns of the map.
SET @OGUID := 9070000;

DELETE FROM `gameobject` WHERE `guid` BETWEEN @OGUID+0 AND @OGUID+3 AND `id` = 193988;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID+0, 193988, 615, 24, 3246.47, 515.266, 58.6196, 1.54789, 0, 0, 0.698962, 0.715159, -300, 0, 1), -- Sartharion's island
(@OGUID+1, 193988, 615, 24, 3154.78, 515.889, 90.9767, 3.18872, 0, 0, 0.999722, -0.0235615, -300, 0, 1), -- Vesperon
(@OGUID+2, 193988, 615, 24, 3216.13, 648.325, 87.0783, 0.693027, 0, 0, 0.339621, 0.940562, -300, 0, 1), -- Tenebron
(@OGUID+3, 193988, 615, 24, 3383.81, 532.522, 96.971, 3.43866, 0, 0, 0.988989, -0.147988, -300, 0, 1); -- Shadron

UPDATE `gameobject_template` SET `ScriptName` = 'go_obsidian_twilight_portal' WHERE `entry` = 193988;

-- The creatures inside were friendly to players (faction 35), so nobody could kill them.
-- 10-man rows: faction, level and expansion of the 5.4.8 world DB of alexkulya/pandaria_5.4.8.
UPDATE `creature_template` SET `faction_A` = 14, `faction_H` = 14 WHERE `entry` IN (31204, 31214, 31219);
UPDATE `creature_template` SET `minlevel` = 80, `maxlevel` = 80, `exp` = 2 WHERE `entry` = 31204;
-- The whelp hits like its twin 30890: both sources give the two the same level, class and base damage.
UPDATE `creature_template` SET `minlevel` = 81, `maxlevel` = 81, `exp` = 2, `mindmg` = 673, `maxdmg` = 1145, `attackpower` = 708 WHERE `entry` = 31214;
-- 25-man rows (difficulty_entry_1), which the 5.4.8 world DB lacks: the faction of the 10-man row, exp from TDB 434.22011.
UPDATE `creature_template` SET `faction_A` = 103, `faction_H` = 103 WHERE `entry` IN (31539, 31541);
UPDATE `creature_template` SET `faction_A` = 14, `faction_H` = 14 WHERE `entry` IN (31543, 31547, 31548);
UPDATE `creature_template` SET `exp` = 2 WHERE `entry` IN (31539, 31540, 31547, 31548);
-- Sartharion's eggs had no script and never hatched (guess: neither source names one, their twin 30882 has it).
UPDATE `creature_template` SET `ScriptName` = 'npc_twilight_eggs' WHERE `entry` = 31204;
