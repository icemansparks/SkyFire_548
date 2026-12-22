-- 59 creatures and 7 gameobjects the Wrath raids have in 5.4.8 but were never spawned here: Ulduar's 25-man
-- Choppers, 25-man pack members in Naxxramas and Icecrown Citadel, Hodir's and Thorim's caches and others.
-- Positions and spawnMask: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Added only where the TrinityCore
-- 4.3.4 world DB (TDB 434.22011) has more of the entry too, or where a boss script or 25-man fight needs it.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes.
-- Set apart from the 5.4.8 rows:
--   Icecrown Citadel's 36724, 36807, 36811 and 37012 get 80 (25-man), not 120: the TDB has the extra ones for 25-man only.
--   Naxxramas' 15974, 15975, 16017 and 16803 get 16 (25-man), not 24: TrinityCore's 25-man rows for the first three,
--   and Razuvious has two Understudies in 10-man, four in 25-man.
-- Equipment and respawn times follow the spawns already here. The caches have a negative respawn time: they stay
-- hidden until the instance script shows them.
-- Creature guids 14191000-14191058, gameobject guids 9067000-9067006.

SET @CGUID := 14191000;
SET @OGUID := 9067000;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+58 AND `id` IN (15974,15975,16017,16163,16505,16803,16980,33062,33235,33874,33956,33957,34134,34190,34198,34199,36724,36807,36811,37011,37012,37595,37662,37664,37665,37666);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `curhealth`, `curmana`) VALUES
-- Naxxramas
(@CGUID+0, 15974, 533, 16, 0, 3185.74, -3486.77, 287.076, 2.14551, 3600, 78198, 0), -- Dread Creeper
(@CGUID+1, 15974, 533, 16, 0, 3131.63, -3778.57, 273.948, 1.41459, 3600, 78198, 0), -- Dread Creeper
(@CGUID+2, 15975, 533, 16, 0, 3095.29, -3879.7, 267.594, 5.42009, 3600, 91231, 0), -- Carrion Spinner
(@CGUID+3, 15975, 533, 16, 0, 3314.4, -3876.26, 294.66, 3.24686, 3600, 91231, 0), -- Carrion Spinner
(@CGUID+4, 15975, 533, 16, 0, 3451.79, -3732.9, 294.661, 0.313404, 3600, 91231, 0), -- Carrion Spinner
(@CGUID+5, 15975, 533, 16, 0, 3461.29, -3525.49, 267.594, 5.46562, 3600, 91231, 0), -- Carrion Spinner
(@CGUID+6, 16017, 533, 16, 0, 3158.01, -3333.05, 294.002, 2.31122, 3600, 143363, 0), -- Patchwork Golem
(@CGUID+7, 16017, 533, 16, 0, 3107.86, -3282, 294.068, 5.43677, 3600, 143363, 0), -- Patchwork Golem
(@CGUID+8, 16163, 533, 24, 1, 2933.33, -3167.42, 273.787, 3.16117, 3600, 156396, 40810), -- Death Knight Cavalier
(@CGUID+9, 16163, 533, 24, 1, 2933.45, -3171.39, 273.787, 3.11798, 3600, 156396, 40810), -- Death Knight Cavalier
(@CGUID+10, 16163, 533, 24, 1, 2824.58, -3089.94, 273.839, 4.59296, 3600, 156396, 40810), -- Death Knight Cavalier
(@CGUID+11, 16163, 533, 24, 1, 2787.57, -2985.02, 240.526, 3.11338, 3600, 156396, 40810), -- Death Knight Cavalier
(@CGUID+12, 16505, 533, 16, 1, 3347.21, -3620.1, 260.997, 4.54799, 3600, 521320, 0), -- Naxxramas Follower
(@CGUID+13, 16505, 533, 16, 1, 3359.7, -3619.8, 260.997, 4.72863, 3600, 521320, 0), -- Naxxramas Follower
(@CGUID+14, 16803, 533, 16, 1, 2758.81, -3111.74, 267.685, 3.601, 25, 404430, 0), -- Death Knight Understudy
(@CGUID+15, 16803, 533, 16, 1, 2762.35, -3084.61, 267.685, 2.14801, 25, 404430, 0), -- Death Knight Understudy
(@CGUID+16, 16980, 533, 24, 0, 3762.38, -5115.86, 143.938, 0.191986, 3600, 13945, 0), -- The Lich King
-- Ulduar
(@CGUID+17, 33062, 603, 16, 0, -718.173, -122.482, 430.143, 6.27999, 180, 504000, 100), -- Salvaged Chopper
(@CGUID+18, 33062, 603, 16, 0, -717.931, -113.959, 430.188, 6.17003, 180, 504000, 100), -- Salvaged Chopper
(@CGUID+19, 33062, 603, 16, 0, -717.602, -110.131, 430.101, 6.16218, 180, 504000, 100), -- Salvaged Chopper
(@CGUID+20, 33235, 603, 24, 1, 1441.17, 118.922, 423.641, 3.16961, 7200, 75600, 0), -- Brann Bronzebeard
(@CGUID+21, 33874, 603, 24, 0, 1435.72, 118.918, 424.982, 0, 7200, 0, 0), -- Archivum System
(@CGUID+22, 33956, 603, 24, 1, 1438.6, 114.639, 423.642, 2.11325, 7200, 75600, 0), -- Prospector Doren
(@CGUID+23, 33957, 603, 24, 1, 1438.39, 123.697, 423.641, 4.30058, 7200, 75600, 0), -- Prospector Loren
(@CGUID+24, 34134, 603, 24, 0, 1799.6, -359.795, 412.717, 0.113648, 604800, 234594, 163240), -- Winter Revenant
(@CGUID+25, 34190, 603, 16, 0, 1677.32, -14.1168, 427.311, 3.12699, 604800, 404430, 0), -- Hardened Iron Golem
(@CGUID+26, 34190, 603, 16, 0, 1554.54, -12.0171, 420.965, 3.67755, 604800, 404430, 0), -- Hardened Iron Golem
(@CGUID+27, 34198, 603, 16, 0, 1675.32, -8.16384, 427.311, 3.92024, 604800, 337025, 125070), -- Iron Mender
(@CGUID+28, 34198, 603, 16, 0, 1553.85, -15.9488, 420.967, 3.17096, 604800, 337025, 125070), -- Iron Mender
(@CGUID+29, 34199, 603, 24, 0, 1675.99, -18.1153, 427.31, 3.91709, 604800, 471835, 0), -- Lightning Charged Iron Dwarf
(@CGUID+30, 34199, 603, 16, 0, 1557.95, -22.6687, 420.965, 3.19845, 604800, 471835, 0), -- Lightning Charged Iron Dwarf
-- Icecrown Citadel
(@CGUID+31, 36724, 631, 80, 0, -224.241, 2178.93, 37.9852, 0.908123, 86400, 378000, 99850), -- Servant of the Throne
(@CGUID+32, 36724, 631, 80, 0, -245.911, 2211.64, 42.5645, 0, 86400, 378000, 99850), -- Servant of the Throne
(@CGUID+33, 36724, 631, 80, 0, -244.297, 2207.64, 42.5645, 0, 86400, 378000, 99850), -- Servant of the Throne
(@CGUID+34, 36807, 631, 80, 0, -569.969, 2225.58, 49.4766, 3.45594, 86400, 808800, 91600), -- Deathspeaker Disciple
(@CGUID+35, 36807, 631, 80, 0, -570.725, 2196.75, 49.4766, 2.96586, 86400, 808800, 91600), -- Deathspeaker Disciple
(@CGUID+36, 36811, 631, 80, 1, -584.671, 2201.25, 49.4766, 2.969, 86400, 808800, 91600), -- Deathspeaker Attendant
(@CGUID+37, 36811, 631, 80, 1, -582.913, 2221.06, 49.4766, 3.29101, 86400, 808800, 91600), -- Deathspeaker Attendant
(@CGUID+38, 37011, 631, 120, 0, -169.917, 2217.26, 35.2333, 1.41785, 86400, 478800, 0), -- The Damned
(@CGUID+39, 37011, 631, 120, 0, -186.856, 2220.03, 35.2335, 6.2559, 86400, 478800, 0), -- The Damned
(@CGUID+40, 37012, 631, 80, 1, -232.966, 2237.71, 37.9851, 5.5883, 86400, 315000, 0), -- Ancient Skeletal Soldier
(@CGUID+41, 37012, 631, 80, 1, -228.857, 2182.93, 37.9852, 0.793459, 86400, 315000, 0), -- Ancient Skeletal Soldier
(@CGUID+42, 37012, 631, 80, 1, -299.567, 2222.43, 41.9794, 6.16176, 86400, 315000, 0), -- Ancient Skeletal Soldier
(@CGUID+43, 37012, 631, 80, 1, -300.118, 2201.21, 41.9828, 0.12597, 86400, 315000, 0), -- Ancient Skeletal Soldier
(@CGUID+44, 37595, 631, 80, 1, 4513.29, 2769.01, 404.067, 0.00728846, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+45, 37595, 631, 80, 1, 4519.32, 2764.17, 351.184, 0.883007, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+46, 37595, 631, 80, 1, 4573.47, 2860.66, 384.768, 4.80607, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+47, 37595, 631, 80, 1, 4572.72, 2678.5, 384.768, 1.28749, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+48, 37595, 631, 80, 1, 4624.08, 2779.59, 361.248, 1.79407, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+49, 37595, 631, 80, 1, 4630.94, 2742.31, 361.25, 2.3517, 86400, 1294080, 91600), -- Darkfallen Blood Knight
(@CGUID+50, 37662, 631, 120, 1, 4644.33, 2800.22, 361.176, 3.4797, 86400, 647040, 91600), -- Darkfallen Commander
(@CGUID+51, 37664, 631, 80, 0, 4521.42, 2776.42, 351.184, 4.89247, 86400, 1294080, 91600), -- Darkfallen Archmage
(@CGUID+52, 37664, 631, 80, 0, 4576.91, 2850.71, 384.768, 2.25745, 86400, 1294080, 91600), -- Darkfallen Archmage
(@CGUID+53, 37664, 631, 80, 0, 4578.81, 2689.04, 384.768, 3.99711, 86400, 1294080, 91600), -- Darkfallen Archmage
(@CGUID+54, 37665, 631, 120, 1, 4641.38, 2800.79, 361.167, 4.74718, 86400, 1725440, 91600), -- Darkfallen Lieutenant
(@CGUID+55, 37666, 631, 80, 1, 4530.83, 2769.05, 404.067, 3.11746, 86400, 2156960, 0), -- Darkfallen Tactician
(@CGUID+56, 37666, 631, 80, 1, 4627.18, 2790.83, 361.248, 4.09528, 86400, 2156960, 0), -- Darkfallen Tactician
(@CGUID+57, 37666, 631, 80, 1, 4627.24, 2754.72, 361.248, 4.41337, 86400, 2156960, 0), -- Darkfallen Tactician
(@CGUID+58, 37666, 631, 120, 1, 4641.99, 2803.58, 361.166, 4.77465, 86400, 2156960, 0); -- Darkfallen Tactician

DELETE FROM `gameobject` WHERE `guid` BETWEEN @OGUID+0 AND @OGUID+6 AND `id` IN (194200,194201,194312,194314,195036,201888,201889);
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
-- Ulduar
(@OGUID+0, 194200, 603, 8, 2036.17, -201.843, 432.687, 3.14159, 0, 0, 1.000000, 0.000001, -604800, 255, 1), -- Rare Cache of Winter
(@OGUID+1, 194201, 603, 16, 2036.17, -201.843, 432.687, 3.14159, 0, 0, 1.000000, 0.000001, -604800, 255, 1), -- Rare Cache of Winter
(@OGUID+2, 194312, 603, 8, 2134.95, -286.436, 419.505, 1.58825, 0, 0, 0.713251, 0.700909, -604800, 255, 1), -- Cache of Storms
(@OGUID+3, 194314, 603, 16, 2134.95, -286.436, 419.505, 1.58825, 0, 0, 0.713251, 0.700909, -604800, 255, 1), -- Cache of Storms
(@OGUID+4, 195036, 603, 24, 1817.2, 74.4416, 342.325, 1.43781, 0, 0, 0.658561, 0.752527, 604800, 255, 1), -- Pure Saronite Deposit
-- Icecrown Citadel
(@OGUID+5, 201888, 631, 120, 4312.29, 3025.22, 360.518, 2.92954, 0, 0, 0.994384, 0.105828, 604800, 255, 1), -- Geist Alarm
(@OGUID+6, 201889, 631, 120, 4403.27, 3027.19, 360.52, 0.0274907, 0, 0, 0.013745, 0.999906, 604800, 255, 1); -- Geist Alarm

-- Thorim's death shows his cache only through his boss script, which he never had.
UPDATE `creature_template` SET `ScriptName` = 'boss_thorim' WHERE `entry` = 32865 AND `ScriptName` = '';

-- Death Knight Cavaliers ride, like the ones already here.
DELETE FROM `creature_addon` WHERE `guid` BETWEEN @CGUID+8 AND @CGUID+11;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(@CGUID+8, 0, 25278, 0, 1, 0, NULL),
(@CGUID+9, 0, 25278, 0, 1, 0, NULL),
(@CGUID+10, 0, 25278, 0, 1, 0, NULL),
(@CGUID+11, 0, 25278, 0, 1, 0, NULL);

-- Each Naxxramas spawn stays dead with the boss its pack is linked to. @CGUID+5 stands in a pack without a link.
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND `guid` BETWEEN @CGUID+0 AND @CGUID+15;
INSERT INTO `linked_respawn` (`guid`, `linkedGuid`, `linkType`) VALUES
(@CGUID+0, 127814, 0), -- Anub'Rekhan
(@CGUID+12, 127800, 0), -- Grand Widow Faerlina
(@CGUID+13, 127800, 0), -- Grand Widow Faerlina
(@CGUID+1, 130960, 0), -- Maexxna
(@CGUID+2, 130960, 0), -- Maexxna
(@CGUID+3, 130960, 0), -- Maexxna
(@CGUID+4, 130960, 0), -- Maexxna
(@CGUID+6, 128135, 0), -- Patchwerk
(@CGUID+7, 128135, 0), -- Patchwerk
(@CGUID+8, 128312, 0), -- Instructor Razuvious
(@CGUID+9, 128312, 0), -- Instructor Razuvious
(@CGUID+10, 128312, 0), -- Instructor Razuvious
(@CGUID+14, 128312, 0), -- Instructor Razuvious
(@CGUID+15, 128312, 0), -- Instructor Razuvious
(@CGUID+11, 130963, 0); -- Baron Rivendare
