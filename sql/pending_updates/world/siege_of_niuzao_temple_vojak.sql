-- Siege of Niuzao Temple (map 1011): the Commander Vo'jak event with Yang Ironclaw, the siege waves and the two doors it opens.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830316;
SET @OGUID := 1630017;

UPDATE `creature_template` SET `ScriptName`='npc_yang_ironclaw' WHERE `entry`=61620;
-- Vo'jak: boss script, instance bind (1), and the source's mechanic immunities and damage
UPDATE `creature_template` SET `ScriptName`='boss_commander_vojak',`mindmg`=12684,`maxdmg`=19052,`attackpower`=55538,`dmg_multiplier`=3,`flags_extra`=`flags_extra`|1,`mechanic_immune_mask`=667893759 WHERE `entry`=61634;
-- The siege waves, with the source's damage
UPDATE `creature_template` SET `ScriptName`='npc_sikthik_demolisher',`mindmg`=11321,`maxdmg`=16657,`attackpower`=48962,`dmg_multiplier`=3 WHERE `entry`=61670;
UPDATE `creature_template` SET `ScriptName`='npc_sikthik_warrior',`mindmg`=12684,`maxdmg`=19052,`attackpower`=55538,`dmg_multiplier`=3 WHERE `entry`=61701;
UPDATE `creature_template` SET `ScriptName`='npc_sikthik_swarmer',`mindmg`=11839,`maxdmg`=17339,`attackpower`=45299 WHERE `entry`=63106;
UPDATE `creature_template` SET `minlevel`=90,`maxlevel`=90 WHERE `entry`=65168;

-- Vo'jak, the waves and the charges are summoned by Yang Ironclaw and have no spawn row
DELETE FROM `creature` WHERE `guid`=@CGUID;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID+0,61620,1011,262,1527.07,5299.91,184.732,4.62917,7200,0,0);

DELETE FROM `gameobject` WHERE `guid` BETWEEN @OGUID AND @OGUID+1;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`) VALUES
(@OGUID+0,210097,1011,262,1551.64,5360.46,161.166,4.7584,0,0,0,1,7200,255,1),
(@OGUID+1,212921,1011,262,1624.56,5404.09,139.635,3.02975,0,0,0.989016,-0.147809,7200,255,1);

-- Breach Door detonates the charges only; without a row any unit within 40 yards can be the target
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=127418 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,127418,0,0,31,0,3,65168,0,0,0,0,'','Breach Door - Target Makeshift Breaching Charge');
