-- Siege of Niuzao Temple (map 1011): the mantid packs: Sik'thik Vanguard, Bladedancer and Battle-Mender.
-- Spawn rows ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830111;
SET @PATH := @CGUID*10;

UPDATE `creature_template` SET `ScriptName`='npc_sikthik_vanguard' WHERE `entry`=61434;
UPDATE `creature_template` SET `ScriptName`='npc_sikthik_bladedancer' WHERE `entry`=61436;
UPDATE `creature_template` SET `ScriptName`='npc_sikthik_battle_mender' WHERE `entry`=67093;

-- Placeholder templates (level 1, friendly) take the source's values. Damage stays empty: the core's base damage of level 89 and 90 applies.
UPDATE `creature_template` SET `minlevel`=89,`maxlevel`=89,`faction_A`=16,`faction_H`=16,`unit_flags`=`unit_flags`|32768 WHERE `entry` IN (61434,61436);
-- The Battle-Mender is a mage in the source; class 1 has no mana
UPDATE `creature_template` SET `minlevel`=90,`maxlevel`=90,`faction_A`=16,`faction_H`=16,`unit_class`=8,`unit_flags`=`unit_flags`|32768 WHERE `entry`=67093;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID AND @CGUID+26;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID+0,61434,1011,262,1648.17,5395.33,139.89,2.818,7200,0,0),
(@CGUID+1,61434,1011,262,1669.73,5382.70,140.46,0.009,7200,0,2),
(@CGUID+2,61434,1011,262,1669.85,5388.72,140.30,0.000,7200,0,0),
(@CGUID+3,61434,1011,262,1707.58,5225.16,123.55,5.727,7200,0,0),
(@CGUID+4,61434,1011,262,1711.10,5230.34,123.55,5.727,7200,0,0),
(@CGUID+5,61434,1011,262,1717.94,5287.91,126.46,4.079,7200,0,0),
(@CGUID+6,61434,1011,262,1732.15,5262.55,123.80,5.680,7200,0,0),
(@CGUID+7,61434,1011,262,1735.92,5267.55,123.90,5.680,7200,0,0),
(@CGUID+8,61434,1011,262,1739.96,5327.31,133.69,0.870,7200,0,0),
(@CGUID+9,61434,1011,262,1764.69,5402.31,143.17,5.229,7200,0,0),
(@CGUID+10,61434,1011,262,1811.01,5325.85,143.08,0.599,7200,0,0),
(@CGUID+11,61434,1011,262,1848.76,5352.68,143.72,0.674,7200,0,0),
(@CGUID+12,61436,1011,262,1650.07,5389.15,140.22,2.818,7200,0,0),
(@CGUID+13,61436,1011,262,1653.97,5397.65,140.16,2.632,7200,0,0),
(@CGUID+14,61436,1011,262,1701.13,5224.33,123.55,5.727,7200,0,0),
(@CGUID+15,61436,1011,262,1708.78,5237.17,123.57,5.727,7200,0,0),
(@CGUID+16,61436,1011,262,1716.46,5294.04,128.05,4.070,7200,0,0),
(@CGUID+17,61436,1011,262,1724.39,5289.04,126.67,4.256,7200,0,0),
(@CGUID+18,61436,1011,262,1725.67,5262.02,123.92,5.680,7200,0,0),
(@CGUID+19,61436,1011,262,1733.72,5275.04,124.44,5.680,7200,0,0),
(@CGUID+20,61436,1011,262,1735.01,5322.98,132.77,1.666,7200,0,0),
(@CGUID+21,61436,1011,262,1744.37,5322.86,132.75,1.479,7200,0,0),
(@CGUID+22,67093,1011,262,1656.16,5392.10,140.21,2.725,7200,0,0),
(@CGUID+23,67093,1011,262,1666.39,5385.95,140.29,6.189,7200,0,0),
(@CGUID+24,67093,1011,262,1703.47,5231.66,123.55,5.681,7200,0,0),
(@CGUID+25,67093,1011,262,1729.04,5269.34,123.92,5.574,7200,0,0),
(@CGUID+26,67093,1011,262,1739.77,5320.82,132.31,1.533,7200,0,0);

-- Patrol of a Vanguard, followed by a second one and a Battle-Mender at their spawn offsets.
-- The source gives each its own path; the lengths differ, so they would drift apart.
DELETE FROM `creature_addon` WHERE `guid` IN (@CGUID+1,@CGUID+2,@CGUID+23);
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES
(@CGUID+1,@PATH+10,1),
(@CGUID+2,0,1),
(@CGUID+23,0,1);
DELETE FROM `creature_formations` WHERE `memberGUID` IN (@CGUID+1,@CGUID+2,@CGUID+23);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`) VALUES
(@CGUID+1,@CGUID+1,0,0,2),
(@CGUID+1,@CGUID+2,6,270,2),
(@CGUID+1,@CGUID+23,4.7,316,2);
DELETE FROM `waypoint_data` WHERE `id`=@PATH+10;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(@PATH+10,1,1721.94,5382.70,140.29,0.000,0,0,0,100,0),
(@PATH+10,2,1735.77,5363.95,138.61,0.000,0,0,0,100,0),
(@PATH+10,3,1721.94,5382.70,140.29,0.000,0,0,0,100,0),
(@PATH+10,4,1669.72,5382.70,140.45,0.000,0,0,0,100,0);
