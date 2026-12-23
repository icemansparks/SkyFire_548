-- Shannox stands in Firelands in every raid mode, with Riplimb and Rageface beside him.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16 (his spawn), and its boss_shannox.cpp (the dogs' places).
-- Ported data. The dogs stood about 300 yards away from there, without him.
SET @CGUID := 14194000;

DELETE FROM `creature` WHERE `guid` = @CGUID+0;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(@CGUID+0, 53691, 720, 120, 0, 0, 0, 0, -149.515, 192.755, 46.2, 3.73, 604800, 0, 0, 0, 0, 0, 0, 0, 0); -- Shannox

UPDATE `creature` SET `position_x` = -153.604, `position_y` = 198.994, `position_z` = 46.174, `orientation` = 3.68, `spawntimesecs` = 604800 WHERE `guid` = 220389 AND `id` = 53694; -- Riplimb
UPDATE `creature` SET `position_x` = -145.179, `position_y` = 184.976, `position_z` = 46.168, `orientation` = 3.34, `spawntimesecs` = 604800 WHERE `guid` = 220390 AND `id` = 53695; -- Rageface
