-- Siege of Niuzao Temple (map 1011): the helpers of the Commander Vo'jak event. Li Chu, Lo Chu, the tar kegs, the tar puddles and the dead Sik'thik Warden.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830271;

UPDATE `creature_template` SET `ScriptName`='npc_sap_puddle_vojak' WHERE `entry`=61579;
UPDATE `creature_template` SET `ScriptName`='npc_chu_helper' WHERE `entry` IN (61812,62794);
UPDATE `creature_template` SET `ScriptName`='npc_mantid_tar_keg' WHERE `entry`=61817;
-- The warden lies dead on the platform (unit flag 536870912) and can't be fought (2, 256, 512)
UPDATE `creature_template` SET `AIName`='NullCreatureAI',`minlevel`=89,`maxlevel`=89,`unit_flags`=`unit_flags`|536871682 WHERE `entry`=62795;

-- Clicking a tar keg gives the clicker the carrying aura; flags 3: the clicker casts it on itself
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=61817 AND `spell_id` IN (46598,123032);
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(61817,123032,3,0);

DELETE FROM `spell_script_names` WHERE `spell_id` IN (120270,120405,122346);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(120270,'spell_vojak_caustic_tar'),
(120405,'spell_grab_barrel'),
(122346,'spell_barrel_assignment');

-- Nobody already slowed by the tar is hit again, so the one second aura gets to tick. Throwing a keg ends the carrying auras.
DELETE FROM `spell_linked_spell` WHERE (`spell_trigger`,`spell_effect`,`type`) IN ((120270,-120270,2),(120473,120270,2),(123039,-123035,0),(123039,-123032,0));
INSERT INTO `spell_linked_spell` (`spell_trigger`,`spell_effect`,`type`,`comment`) VALUES
(120270,-120270,2,'Caustic Tar - no second hit while slowed'),
(120473,120270,2,'Drain Barrel - Trigger Slow effect'),
(123039,-123035,0,'Throw Keg - Remove override master aura'),
(123039,-123032,0,'Throw Keg - Remove override aura');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry` IN (120405,122346) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,120405,0,0,31,0,3,61817,0,0,0,0,'','Grab Barrel - Target Mantid Tar Keg'),
(13,1,122346,0,0,31,0,3,62684,0,0,0,0,'','Barrel Assignment - Target Barrel Target');

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID AND @CGUID+44;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID+0,61812,1011,262,1523.5,5301.02,184.732,5.10001,7200,0,0),
(@CGUID+1,62794,1011,262,1530.56,5301.55,184.732,4.30624,7200,0,0),
(@CGUID+2,62795,1011,262,1526.67,5303.6,184.732,4.7629,7200,0,0),
(@CGUID+3,61817,1011,262,1551.32,5285.86,184.848,2.34951,7200,0,0),
(@CGUID+4,61817,1011,262,1551.04,5286.89,184.83,2.63753,7200,0,0),
(@CGUID+5,61817,1011,262,1552.09,5286.59,184.832,2.79816,7200,0,0),
(@CGUID+6,61817,1011,262,1552.31,5285.42,184.84,2.79816,7200,0,0),
(@CGUID+7,61817,1011,262,1550.3,5286.03,184.846,2.18371,7200,0,0),
(@CGUID+8,61817,1011,262,1549.34,5285.65,184.848,1.84059,7200,0,0),
(@CGUID+9,61817,1011,262,1551.35,5284.82,184.855,2.79816,7200,0,0),
(@CGUID+10,61817,1011,262,1548.14,5286.11,184.845,1.63388,7200,0,0),
(@CGUID+11,61817,1011,262,1550.32,5284.96,184.854,2.17949,7200,0,0),
(@CGUID+12,61817,1011,262,1544.52,5287,184.836,0.467429,7200,0,0),
(@CGUID+13,61817,1011,262,1545.39,5286.48,184.841,0.564323,7200,0,0),
(@CGUID+14,61817,1011,262,1547.24,5285.67,184.841,1.41797,7200,0,0),
(@CGUID+15,61817,1011,262,1544.19,5284.96,184.85,0.664894,7200,0,0),
(@CGUID+16,61817,1011,262,1545.94,5284.75,184.853,1.22424,7200,0,0),
(@CGUID+17,61817,1011,262,1547.3,5284.66,184.854,1.33825,7200,0,0),
(@CGUID+18,61817,1011,262,1546.22,5285.85,184.849,0.892832,7200,0,0),
(@CGUID+19,61817,1011,262,1549.3,5284.6,184.856,1.839,7200,0,0),
(@CGUID+20,61817,1011,262,1548.31,5284.96,184.841,1.65436,7200,0,0),
(@CGUID+21,61817,1011,262,1544.25,5285.99,184.843,0.745165,7200,0,0),
(@CGUID+22,61817,1011,262,1545.23,5285.46,184.848,0.90354,7200,0,0),
(@CGUID+23,61817,1011,262,1551.78,5287.65,184.827,2.58619,7200,0,0),
(@CGUID+24,61817,1011,262,1486.07,5296.54,184.732,0.90354,7200,0,0),
(@CGUID+25,61817,1011,262,1491.64,5297.97,184.732,2.89631,7200,0,0),
(@CGUID+26,61817,1011,262,1485.02,5296.04,184.732,0.664894,7200,0,0),
(@CGUID+27,61817,1011,262,1488.97,5297.19,184.732,1.63388,7200,0,0),
(@CGUID+28,61817,1011,262,1488.03,5296.77,184.732,1.41797,7200,0,0),
(@CGUID+29,61817,1011,262,1492.96,5297.71,184.732,2.79816,7200,0,0),
(@CGUID+30,61817,1011,262,1491.13,5297.11,184.732,2.18371,7200,0,0),
(@CGUID+31,61817,1011,262,1490.17,5296.73,184.732,1.84059,7200,0,0),
(@CGUID+32,61817,1011,262,1486.79,5295.69,184.732,1.22424,7200,0,0),
(@CGUID+33,61817,1011,262,1492.15,5296.93,184.732,2.34951,7200,0,0),
(@CGUID+34,61817,1011,262,1489.11,5296.09,184.732,1.65436,7200,0,0),
(@CGUID+35,61817,1011,262,1488.13,5295.75,184.732,1.33825,7200,0,0),
(@CGUID+36,61817,1011,262,1491.16,5296.04,184.732,2.17949,7200,0,0),
(@CGUID+37,61817,1011,262,1493.02,5296.44,184.732,2.79816,7200,0,0),
(@CGUID+38,61817,1011,262,1490.13,5295.68,184.732,1.839,7200,0,0),
(@CGUID+39,61817,1011,262,1492.18,5295.9,184.732,2.79816,7200,0,0),
(@CGUID+40,61817,1011,262,1487.02,5296.9,184.732,1.1074,7200,0,0),
(@CGUID+41,61817,1011,262,1485.35,5298.08,184.732,0.467429,7200,0,0),
(@CGUID+42,61817,1011,262,1486.22,5297.56,184.732,0.564323,7200,0,0),
(@CGUID+43,61817,1011,262,1485.08,5297.07,184.732,0.745165,7200,0,0),
(@CGUID+44,61817,1011,262,1492.4,5298.73,184.732,2.58619,7200,0,0);

-- A player who carries a tar keg can't pick up a second one.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=61817 AND `SourceEntry`=123032;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(18,61817,123032,0,0,1,0,123032,0,0,1,0,0,'','Mantid Tar Keg - Spellclick only without Carrying Caustic Tar');
