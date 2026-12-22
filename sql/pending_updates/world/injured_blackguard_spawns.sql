-- Injured Gao-Ran Blackguard (61692), Townlong Steppes: Back on Their Feet (30892) wants eight healed,
-- SFDB spawns two and respawns them after 120 s. 5.4.8 spawns fifteen with a respawn of 60 s.
-- Source: alexkulya/pandaria_5.4.8 world release 2026_08_16, 13 of its 15 spawns of the entry; the other
-- two (523267, 523288) are SFDB's 8177397 and 8177398 at the same spots.
-- Rerunnable. Undo: run the DELETE, then set `spawntimesecs` of 8177397 and 8177398 back to 120.

UPDATE `creature` SET `spawntimesecs`=60 WHERE `guid` IN (8177397,8177398) AND `id`=61692;

SET @CGUID := 9005000;
DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID AND @CGUID+12;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID+0,61692,870,1,0,0,1232.7,2782.86,263.446,0.439045,60,7.786,1),
(@CGUID+1,61692,870,1,0,0,1175.53,2876.1,270.816,3.87242,60,7.786,1),
(@CGUID+2,61692,870,1,0,0,1075.47,2812.07,288.07,0.28269,60,7.786,1),
(@CGUID+3,61692,870,1,0,0,1145.61,2956.8,284.176,5.75829,60,7.786,1),
(@CGUID+4,61692,870,1,0,0,1187.67,2744.15,263.762,0.967996,60,7.786,1),
(@CGUID+5,61692,870,1,0,0,1195.64,2789.25,269.379,4.11225,60,7.786,1),
(@CGUID+6,61692,870,1,0,0,1156.69,2756.77,288.227,4.45314,60,7.786,1),
(@CGUID+7,61692,870,1,0,0,1220.79,2787.6,265.582,2.41714,60,7.786,1),
(@CGUID+8,61692,870,1,0,0,1166.6,2928.51,277.737,3.56624,60,7.786,1),
(@CGUID+9,61692,870,1,0,0,1191.91,2854.68,267.394,4.95858,60,7.786,1),
(@CGUID+10,61692,870,1,0,0,1133.38,2769.79,287.461,0.859531,60,7.786,1),
(@CGUID+11,61692,870,1,0,0,1194.41,2690.78,280.893,3.06126,60,7.786,1),
(@CGUID+12,61692,870,1,0,0,1171.24,2673.79,290.741,1.47447,60,7.786,1);
