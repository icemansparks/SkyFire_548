-- Siege of Niuzao Temple (map 1011): Vizier Jin'bak, his sap puddle and the resin door his death unlocks.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830269;
SET @OGUID := 1630016;

-- Jin'bak: boss script, instance bind (1), the source's mechanic immunities, and selectable (clears UNIT_FLAG_NOT_SELECTABLE)
UPDATE `creature_template` SET `ScriptName`='boss_vizier_jinbak',`flags_extra`=`flags_extra`|1,`mechanic_immune_mask`=667893759,`unit_flags`=`unit_flags`&~33554432 WHERE `entry`=61567;
-- Sap Puddle: an invisible trigger (128) in the source
UPDATE `creature_template` SET `ScriptName`='npc_sap_puddle',`flags_extra`=`flags_extra`|128 WHERE `entry`=61613;
UPDATE `creature_template` SET `ScriptName`='npc_sap_globule' WHERE `entry`=61623;
UPDATE `creature_template_addon` SET `auras`='119939 131628' WHERE `entry`=61613;

-- Hardened Resin: not selectable until Jin'bak dies, opened by hand (lock 99)
UPDATE `gameobject_template` SET `flags`=48,`data1`=99 WHERE `entry`=213174 AND `type`=0;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID AND @CGUID+1;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID+0,61567,1011,262,1527.77,5178.05,158.76,4.763,86400,0,0),
(@CGUID+1,61613,1011,262,1529.52,5163.24,159.57,0.148,7200,0,0);

DELETE FROM `gameobject` WHERE `guid`=@OGUID;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`) VALUES
(@OGUID,213174,1011,262,1528.80,5246.29,188.22,1.540,0,0,0.989016,-0.147809,7200,255,1);

-- Detonate (120001) lands on the Sap Puddle, Sap Residue (120070) on the Sap Globules; without a row any unit can be the target
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry` IN (120001,120070) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,120001,0,0,31,0,3,61613,0,0,0,0,'','Detonate - Target Sap Puddle'),
(13,1,120070,0,0,31,0,3,61623,0,0,0,0,'','Sap Residue - Target Sap Globule');

-- 120070 has no script row: its first effect has another target type than the script's filter; the globule checks the distance itself.
DELETE FROM `spell_script_names` WHERE (`spell_id`,`ScriptName`) IN ((119941,'spell_sap_residue'),(120001,'spell_jinbak_detonate'));
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(119941,'spell_sap_residue'),
(120001,'spell_jinbak_detonate');
