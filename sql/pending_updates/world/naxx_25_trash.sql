-- 51 trash creatures that Naxxramas has only in 25-man, which makes its packs as large as in Wrath.
-- Positions: TrinityCore commit b1e26fbefd (3.3.5 world data; no 5.4.8 source has these spawns). That commit has 59
-- rows; the other 8 are in the update that adds the Wrath raids' missing 5.4.8 spawns.
-- Health, mana, equipment and respawn time follow the 10-man spawns of the same creature.
-- spawnMask bits are 1 << DifficultyID: 8 is 10-man, 16 is 25-man.
-- Creature guids 14191100-14191150.

SET @CGUID := 14191100;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+50 AND `id` IN (15974,15975,15977,16017,16018,16020,16022,16025,16145,16146,16163,16164,16244);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `curhealth`, `curmana`, `MovementType`) VALUES
(@CGUID+0, 15974, 533, 16, 0, 3136.05, -3790.62, 273.945, 5.39422, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+1, 16017, 533, 16, 0, 3057.63, -3355.74, 298.318, 4.84215, 3600, 0, 143363, 0, 0), -- Patchwork Golem
(@CGUID+2, 16017, 533, 16, 0, 3087.46, -3383.87, 298.318, 3.03101, 3600, 0, 143363, 0, 0), -- Patchwork Golem
(@CGUID+3, 16018, 533, 16, 0, 3015.05, -3249.24, 294.064, 1.06451, 3600, 5, 175946, 0, 1), -- Bile Retcher
(@CGUID+4, 16017, 533, 16, 0, 3176.87, -3288.76, 294.613, 3.82912, 3600, 0, 143363, 0, 0), -- Patchwork Golem
(@CGUID+5, 16017, 533, 16, 0, 3151.18, -3263.17, 294.557, 3.87467, 3600, 0, 143363, 0, 0), -- Patchwork Golem
(@CGUID+6, 16018, 533, 16, 0, 3098.08, -3294.17, 294.513, 5.40384, 3600, 0, 175946, 0, 0), -- Bile Retcher
(@CGUID+7, 16018, 533, 16, 0, 3147.82, -3343.48, 294.51, 2.20334, 3600, 0, 175946, 0, 0), -- Bile Retcher
(@CGUID+8, 16018, 533, 16, 0, 2993.59, -3190.74, 294.064, 6.18138, 3600, 5, 175946, 0, 1), -- Bile Retcher
(@CGUID+9, 16020, 533, 16, 0, 3106.62, -3090.78, 294.076, 1.63392, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+10, 16022, 533, 16, 0, 3108.89, -3089.7, 294.076, 2.55362, 3600, 0, 31500, 19970, 0), -- Surgical Assistant
(@CGUID+11, 16020, 533, 16, 0, 3110.8, -3087.76, 294.077, 2.79317, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+12, 16020, 533, 16, 0, 3023.93, -3146.8, 294.077, 1.45068, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+13, 16022, 533, 16, 0, 3021.76, -3145.79, 294.078, 0.678631, 3600, 0, 31500, 19970, 0), -- Surgical Assistant
(@CGUID+14, 16020, 533, 16, 0, 3029.79, -3135.51, 294.077, 3.95924, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+15, 16020, 533, 16, 0, 2999.48, -3244.25, 294.064, 4.90094, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+16, 16022, 533, 16, 0, 2997.56, -3245.05, 294.064, 5.446, 3600, 0, 31500, 19970, 0), -- Surgical Assistant
(@CGUID+17, 16020, 533, 16, 0, 3005.48, -3251.53, 294.064, 2.44627, 3600, 0, 78198, 8162, 0), -- Mad Scientist
(@CGUID+18, 16025, 533, 16, 0, 3201.28, -3337.53, 292.595, 0.0107462, 3600, 0, 215696, 0, 0), -- Stitched Giant
(@CGUID+19, 15975, 533, 16, 0, 3074.66, -3555.23, 287.075, 4.38623, 3600, 3, 91231, 0, 1), -- Carrion Spinner
(@CGUID+20, 15974, 533, 16, 0, 3060.29, -3538.29, 287.076, 3.34557, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+21, 15977, 533, 16, 0, 3090.58, -3572.9, 287.078, 4.64148, 3600, 3, 26066, 0, 1), -- Poisonous Skitterer
(@CGUID+22, 15977, 533, 16, 0, 3102.77, -3580.94, 287.078, 5.65386, 3600, 3, 26066, 0, 1), -- Poisonous Skitterer
(@CGUID+23, 15977, 533, 16, 0, 3117.38, -3487.72, 287.074, 1.55016, 3600, 3, 26066, 0, 1), -- Poisonous Skitterer
(@CGUID+24, 15977, 533, 16, 0, 3109.68, -3484.55, 287.074, 2.66935, 3600, 3, 26066, 0, 1), -- Poisonous Skitterer
(@CGUID+25, 15974, 533, 16, 0, 3158.04, -3544.16, 287.08, 0.29352, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+26, 15975, 533, 16, 0, 3158.86, -3525.38, 287.12, 1.11583, 3600, 3, 91231, 0, 1), -- Carrion Spinner
(@CGUID+27, 15975, 533, 16, 0, 3172.64, -3472.76, 287.03, 2.25858, 3600, 3, 91231, 0, 1), -- Carrion Spinner
(@CGUID+28, 15975, 533, 16, 0, 3160.08, -3644.04, 287.09, 0.907693, 3600, 0, 91231, 0, 0), -- Carrion Spinner
(@CGUID+29, 15975, 533, 16, 0, 3176.79, -3647.41, 287.081, 1.56115, 3600, 0, 91231, 0, 0), -- Carrion Spinner
(@CGUID+30, 15975, 533, 16, 0, 3202.5, -3586.17, 282.737, 3.88592, 3600, 0, 91231, 0, 0), -- Carrion Spinner
(@CGUID+31, 15975, 533, 16, 0, 3210.6, -3597.22, 287.1, 4.12155, 3600, 0, 91231, 0, 0), -- Carrion Spinner
(@CGUID+32, 15977, 533, 16, 0, 3293.95, -3706.6, 271.481, 0.630457, 3600, 0, 26066, 0, 0), -- Poisonous Skitterer
(@CGUID+33, 15977, 533, 16, 0, 3306.74, -3700.85, 266.515, 0.838583, 3600, 0, 26066, 0, 0), -- Poisonous Skitterer
(@CGUID+34, 15974, 533, 16, 0, 3090.93, -3881.53, 267.593, 6.24209, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+35, 15974, 533, 16, 0, 3303.5, -3890.77, 294.66, 5.27999, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+36, 15975, 533, 16, 0, 3399.68, -3837.23, 294.682, 0.222017, 3600, 3, 91231, 0, 1), -- Carrion Spinner
(@CGUID+37, 15974, 533, 16, 0, 3408.49, -3816.95, 294.689, 4.47495, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+38, 15974, 533, 16, 0, 3460.21, -3744.45, 294.661, 3.14998, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+39, 15974, 533, 16, 0, 3459.31, -3523.3, 267.592, 4.02806, 3600, 3, 78198, 0, 1), -- Dread Creeper
(@CGUID+40, 16244, 533, 16, 0, 2934.23, -3512.93, 297.647, 1.84256, 3600, 0, 156396, 0, 0), -- Infectious Ghoul
(@CGUID+41, 16244, 533, 16, 0, 2875.62, -3549.17, 297.615, 0.475963, 3600, 0, 156396, 0, 0), -- Infectious Ghoul
(@CGUID+42, 16244, 533, 16, 0, 2897.68, -3480.89, 297.866, 3.6961, 3600, 0, 156396, 0, 0), -- Infectious Ghoul
(@CGUID+43, 16146, 533, 16, 1, 2897.7, -3320.73, 298.146, 3.0717, 3600, 0, 0, 0, 0), -- Death Knight
(@CGUID+44, 16146, 533, 16, 1, 2842.4, -3128.89, 273.813, 1.41843, 3600, 0, 0, 0, 0), -- Death Knight
(@CGUID+45, 16146, 533, 16, 1, 2849.48, -3121.01, 273.796, 3.59485, 3600, 0, 0, 0, 0), -- Death Knight
(@CGUID+46, 16164, 533, 16, 0, 2781.04, -3267.39, 267.813, 2.43245, 3600, 0, 91231, 0, 0), -- Shade of Naxxramas
(@CGUID+47, 16146, 533, 16, 1, 2793.1, -3392.52, 267.685, 2.40889, 3600, 0, 0, 0, 0), -- Death Knight
(@CGUID+48, 16145, 533, 16, 1, 2787.12, -3399.17, 267.685, 2.40889, 3600, 0, 156396, 0, 0), -- Death Knight Captain
(@CGUID+49, 16163, 533, 16, 1, 2907.67, -3166.58, 273.787, 3.09611, 3600, 0, 156396, 20405, 0), -- Death Knight Cavalier
(@CGUID+50, 16163, 533, 16, 1, 2827.98, -3128.95, 273.824, 4.67476, 3600, 0, 156396, 20405, 0); -- Death Knight Cavalier

-- In 25-man a Patchwork Golem stands on the spot of each of these two Bile Retchers, so they are 10-man only (same commit).
UPDATE `creature` SET `spawnMask` = 8 WHERE `guid` IN (128075,128084) AND `id` = 16018;

-- Death Knight Cavaliers ride, like the ones already here.
DELETE FROM `creature_addon` WHERE `guid` IN (@CGUID+49,@CGUID+50);
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(@CGUID+49, 0, 25278, 0, 1, 0, NULL),
(@CGUID+50, 0, 25278, 0, 1, 0, NULL);

-- Each spawn stays dead with the boss its pack is linked to. @CGUID+39 stands in a pack without a link.
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` BETWEEN @CGUID+0 AND @CGUID+50);
INSERT INTO `linked_respawn` (`guid`, `linkedGuid`, `linkType`) VALUES
(@CGUID+19, 127814, 0), -- Anub'Rekhan
(@CGUID+20, 127814, 0), -- Anub'Rekhan
(@CGUID+21, 127814, 0), -- Anub'Rekhan
(@CGUID+22, 127814, 0), -- Anub'Rekhan
(@CGUID+23, 127814, 0), -- Anub'Rekhan
(@CGUID+24, 127814, 0), -- Anub'Rekhan
(@CGUID+25, 127814, 0), -- Anub'Rekhan
(@CGUID+26, 127814, 0), -- Anub'Rekhan
(@CGUID+27, 127814, 0), -- Anub'Rekhan
(@CGUID+28, 127800, 0), -- Grand Widow Faerlina
(@CGUID+29, 127800, 0), -- Grand Widow Faerlina
(@CGUID+30, 127800, 0), -- Grand Widow Faerlina
(@CGUID+31, 127800, 0), -- Grand Widow Faerlina
(@CGUID+32, 127800, 0), -- Grand Widow Faerlina
(@CGUID+33, 127800, 0), -- Grand Widow Faerlina
(@CGUID+0, 130960, 0), -- Maexxna
(@CGUID+34, 130960, 0), -- Maexxna
(@CGUID+35, 130960, 0), -- Maexxna
(@CGUID+36, 130960, 0), -- Maexxna
(@CGUID+37, 130960, 0), -- Maexxna
(@CGUID+38, 130960, 0), -- Maexxna
(@CGUID+1, 128135, 0), -- Patchwerk
(@CGUID+2, 128135, 0), -- Patchwerk
(@CGUID+3, 128135, 0), -- Patchwerk
(@CGUID+4, 128135, 0), -- Patchwerk
(@CGUID+5, 128135, 0), -- Patchwerk
(@CGUID+6, 128135, 0), -- Patchwerk
(@CGUID+7, 128135, 0), -- Patchwerk
(@CGUID+8, 128135, 0), -- Patchwerk
(@CGUID+9, 128135, 0), -- Patchwerk
(@CGUID+10, 128135, 0), -- Patchwerk
(@CGUID+11, 128135, 0), -- Patchwerk
(@CGUID+12, 128135, 0), -- Patchwerk
(@CGUID+13, 128135, 0), -- Patchwerk
(@CGUID+14, 128135, 0), -- Patchwerk
(@CGUID+15, 128135, 0), -- Patchwerk
(@CGUID+16, 128135, 0), -- Patchwerk
(@CGUID+17, 128135, 0), -- Patchwerk
(@CGUID+18, 127781, 0), -- Grobbulus
(@CGUID+40, 127801, 0), -- Noth the Plaguebringer
(@CGUID+41, 127801, 0), -- Noth the Plaguebringer
(@CGUID+42, 127801, 0), -- Noth the Plaguebringer
(@CGUID+43, 128312, 0), -- Instructor Razuvious
(@CGUID+44, 128312, 0), -- Instructor Razuvious
(@CGUID+45, 128312, 0), -- Instructor Razuvious
(@CGUID+49, 128312, 0), -- Instructor Razuvious
(@CGUID+50, 128312, 0), -- Instructor Razuvious
(@CGUID+46, 128311, 0), -- Gothik the Harvester
(@CGUID+47, 128311, 0), -- Gothik the Harvester
(@CGUID+48, 128311, 0); -- Gothik the Harvester
