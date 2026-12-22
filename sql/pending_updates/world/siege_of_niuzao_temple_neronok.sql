-- Siege of Niuzao Temple (map 1011): Wing Leader Ner'onok and Shado-Master Chum Kiu, who comes after his death.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830318;

-- Ner'onok was level 1, friendly and without damage. Level and damage are the source's heroic values.
-- He flies between the ends of the bridge (InhabitType 4). Instance bind (1) and the mechanic immunities are the source's.
UPDATE `creature_template` SET `ScriptName`='boss_wing_leader_neronok',`minlevel`=92,`maxlevel`=92,`faction_A`=16,`faction_H`=16,`mindmg`=11839,`maxdmg`=13339,`attackpower`=45299,`dmg_multiplier`=3,`unit_flags`=`unit_flags`|32832,`flags_extra`=`flags_extra`|1,`InhabitType`=4,`mechanic_immune_mask`=634339327 WHERE `entry`=62205;
UPDATE `creature_template` SET `ScriptName`='npc_chum_kiu' WHERE `entry`=64517;

DELETE FROM `creature_template_addon` WHERE `entry`=62205;
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(62205,0,0,0,1,0,'126303');

DELETE FROM `creature` WHERE `guid`=@CGUID;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID,62205,1011,262,1889,5177.15,131.317,2.377,86400,0,0);

DELETE FROM `spell_script_names` WHERE (`spell_id`,`ScriptName`) IN ((121282,'spell_neronok_gusting_winds'),(121447,'spell_quick_dry_resin'));
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(121282,'spell_neronok_gusting_winds'),
(121447,'spell_quick_dry_resin');

DELETE FROM `spell_areatrigger_template` WHERE `Entry`=343;
INSERT INTO `spell_areatrigger_template` (`Entry`,`Flags`,`CollisionType`,`Radius`,`ScaleX`,`ScaleY`,`ScriptName`) VALUES
(343,0,1,80,0,0,'sat_neronok_gusting_winds');
