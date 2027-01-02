-- Teldrassil and Darkshore: the last spawns the 5.4.8 world DB has and this world lacks, and one node per herb or ore spot.
-- Spawn rows: world DB of alexkulya/pandaria_5.4.8 release 2026_08_16, zones 141 and 148.
-- Left out: 34368, 34370 and 34376 (quest scripts summon them) and 34293 (rides 34282 through
-- vehicle_template_accessory). 34347 stands still: its source path is one recorded move.
-- Creature guids 14194100-14194110, gameobject guids 1645000-1645011.

SET @CGUID := 14194100;
SET @OGUID := 1645000;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+10 AND `id` IN (2009,2010,2015,32969,34009,34339,34347);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `modelid`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `MovementType`) VALUES
(@CGUID+0, 2009, 1, 1, 897, 9750.29, 1583.85, 1299.60, 4.498, 300, 3, 1), -- Gnarlpine Shaman
(@CGUID+1, 2009, 1, 1, 897, 9852.57, 1517.64, 1343.22, 2.906, 300, 3, 1), -- Gnarlpine Shaman
(@CGUID+2, 2010, 1, 1, 6801, 9289.33, 1019.70, 1303.58, 0.596, 60, 3, 1), -- Gnarlpine Defender
(@CGUID+3, 2015, 1, 1, 3021, 10640.60, 2022.81, 1329.09, 3.766, 300, 3, 1), -- Bloodfeather Harpy
(@CGUID+4, 32969, 1, 1, 4846, 7405.97, -123.99, 3.60, 0.463, 300, 0, 0), -- Lor'danel Sentinel
(@CGUID+5, 34009, 1, 1, 20604, 6481.52, -122.98, 2.12, 1.955, 300, 3, 1), -- Withered Ent
(@CGUID+6, 34009, 1, 1, 20604, 6489.54, -85.64, -0.72, 1.962, 300, 3, 1), -- Withered Ent
(@CGUID+7, 34009, 1, 1, 20604, 6501.72, -151.57, 1.79, 3.577, 300, 3, 1), -- Withered Ent
(@CGUID+8, 34009, 1, 1, 20604, 6547.76, -77.65, 7.04, 4.718, 300, 3, 1), -- Withered Ent
(@CGUID+9, 34339, 1, 1, 478, 4586.30, 557.10, 9.97, 1.885, 300, 3, 1), -- Greymist Refugee
(@CGUID+10, 34347, 1, 1, 3619, 4684.61, 723.11, -0.81, 4.406, 300, 0, 0); -- Happy Greymist Murloc

DELETE FROM `gameobject` WHERE `guid` BETWEEN @OGUID+0 AND @OGUID+11 AND `id` IN (13873,180682,180683,194090,194103,194104,194209);
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID+0, 13873, 1, 1, 7417.82, -851.00, 17.57, 0.628, 0, 0, 0.308866, 0.951106, 300, 100, 1), -- Cat Figurine
(@OGUID+1, 13873, 1, 1, 7646.02, -907.38, 18.68, 2.653, 0, 0, 0.970295, 0.241925, 300, 100, 1), -- Cat Figurine
(@OGUID+2, 180682, 1, 1, 6052.20, -55.71, 0.00, 3.142, 0, 0, -1, 0, 300, 255, 1), -- Oily Blackmouth School
(@OGUID+3, 180682, 1, 1, 7445.47, -469.81, 0.00, 3.142, 0, 0, -1, 0, 300, 255, 1), -- Oily Blackmouth School
(@OGUID+4, 180683, 1, 1, 5918.33, 38.32, 0.00, -3.142, 0, 0, -1, 0, 300, 255, 1), -- Firefin Snapper School
(@OGUID+5, 194090, 1, 1, 7194.44, -860.63, 45.39, 2.164, 0, 0, 0.882947, 0.469473, 300, 100, 1), -- Highborne Relic
(@OGUID+6, 194090, 1, 1, 7620.74, -873.16, 16.48, -2.897, 0, 0, -0.992546, 0.12187, 300, 100, 1), -- Highborne Relic
(@OGUID+7, 194090, 1, 1, 7658.79, -1013.26, 40.08, -1.728, 0, 0, -0.760405, 0.649449, 300, 100, 1), -- Highborne Relic
(@OGUID+8, 194103, 1, 1, 7909.73, -1043.76, 32.60, 2.723, 0, 0, 0.978148, 0.207912, 300, 255, 1), -- Shatterspear Armaments
(@OGUID+9, 194103, 1, 1, 7968.10, -1108.37, 34.90, -1.728, 0, 0, -0.760405, 0.649449, 300, 255, 1), -- Shatterspear Armaments
(@OGUID+10, 194104, 1, 1, 7732.76, -1040.63, 38.03, 0.419, 0, 0, 0.207912, 0.978148, 300, 255, 1), -- Shatterspear Armaments
(@OGUID+11, 194209, 1, 1, 6462.05, -40.15, 0.09, -1.012, 0, 0, -0.484809, 0.87462, 300, 100, 1); -- Fuming Toadstool

-- Fixed herb and ore nodes within 5 yards of a pooled node of the same entry: both stood there at once. The pooled one stays.
DELETE FROM `gameobject` WHERE `id` IN (1617,1618,1619,1620,1731) AND `guid` IN (
15905,15906,15910,15918,15952,15957,15961,15981,15982,15989,15991,15994,
16003,16004,16007,16010,16017,16032,16044,16052,16070,16075,16082,16092,
16449,16459,16461,16462,16466,16468,16471,16476,16482,16483,16484,16485,
16486,16487,16488,16490,16495,16496,16497,16498,16501,16502,78429,1033006,
1033012,1033015,1033032,1033035,1033037,1033051,1033054,1033073,1033074,1033077,1033078,1033083,
1033088,1033095,1033098,1033100,1033106,1033109,1033117,1033119,1033126,1033130,1033134,1033135,
1033140,1033141,1033150,1033187,1033208,1033211,1033234,1033241,1033243,1033252,1033256,1033265,
1033275,1033453,1033454,1033456,1033462,1043240,1043349
);
