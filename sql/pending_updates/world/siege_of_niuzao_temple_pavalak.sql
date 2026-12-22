-- Siege of Niuzao Temple (map 1011): General Pa'valak and what his fight summons.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

SET @CGUID := 9830317;

-- Pa'valak was level 1, friendly and without damage. Instance bind (1) and the mechanic immunities are the source's.
-- Level and damage are those of Vizier Jin'bak (61567): the source gives both bosses the same level and the same heroic damage.
UPDATE `creature_template` SET `ScriptName`='boss_general_pavalak',`minlevel`=92,`maxlevel`=92,`faction_A`=16,`faction_H`=16,`mindmg`=12684,`maxdmg`=19052,`attackpower`=55538,`dmg_multiplier`=3,`unit_flags`=`unit_flags`|32832,`flags_extra`=`flags_extra`|1,`mechanic_immune_mask`=667893759 WHERE `entry`=61485;
-- Reinforcements Summoner
UPDATE `creature_template` SET `ScriptName`='npc_pavalak_reinforcements_summoner',`minlevel`=93,`maxlevel`=93,`faction_A`=16,`faction_H`=16 WHERE `entry`=61483;
-- Sik'thik Soldier of the reinforcements. Damage stays empty: the core's base damage of level 90 is within 1 percent of the source's.
UPDATE `creature_template` SET `minlevel`=90,`maxlevel`=90,`faction_A`=14,`faction_H`=14,`unit_flags`=`unit_flags`|32768 WHERE `entry`=61448;
-- Sik'thik Amber-Sapper: flies (InhabitType 4) and cannot be selected
UPDATE `creature_template` SET `ScriptName`='npc_pavalak_amber_sapper',`minlevel`=90,`maxlevel`=90,`unit_flags`=`unit_flags`|33554432,`InhabitType`=4 WHERE `entry`=61484;
UPDATE `creature_template` SET `ScriptName`='npc_pavalak_siege_explosive' WHERE `entry`=61452;
-- Blade Rush marker: an invisible trigger (128)
UPDATE `creature_template` SET `minlevel`=92,`maxlevel`=92,`flags_extra`=`flags_extra`|128 WHERE `entry`=63720;

DELETE FROM `creature_template_addon` WHERE `entry` IN (61452,61483,61485,63720);
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(61452,0,0,0,0,0,'119380'),
(61483,0,0,0,1,0,'119781'),
(61485,0,0,0,1,0,''),
(63720,0,0,0,0,0,'124288');

DELETE FROM `creature` WHERE `guid`=@CGUID;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`MovementType`) VALUES
(@CGUID,61485,1011,262,1748.84,5223.26,123.545,5.73376,86400,0,2);

DELETE FROM `creature_addon` WHERE `guid`=@CGUID;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(@CGUID,@CGUID,0,0,1,0,'');

DELETE FROM `waypoint_data` WHERE `id`=@CGUID;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(@CGUID,1,1733.68,5229.56,123.359,0,0,0,0,100,0),
(@CGUID,2,1716.21,5193.92,123.464,0,0,0,0,100,0),
(@CGUID,3,1734.27,5229.72,123.332,0,0,0,0,100,0),
(@CGUID,4,1718.90,5239.53,123.473,0,0,0,0,100,0),
(@CGUID,5,1749.07,5223.44,123.462,0,0,0,0,100,0);

DELETE FROM `spell_script_names` WHERE (`spell_id`,`ScriptName`) IN ((119393,'spell_siege_explosive_detonate'),(119476,'spell_general_pavalak_bulwark'),(119512,'spell_pavalak_bombardment'));
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(119393,'spell_siege_explosive_detonate'),
(119476,'spell_general_pavalak_bulwark'),
(119512,'spell_pavalak_bombardment');

DELETE FROM `spell_linked_spell` WHERE (`spell_trigger`,`spell_effect`) IN ((119393,-119388),(119476,119512),(119476,119798));
INSERT INTO `spell_linked_spell` (`spell_trigger`,`spell_effect`,`type`,`comment`) VALUES
(119393,-119388,0,'Siege Explosive - the throw removes the carried explosive'),
(119476,119512,1,'Bulwark - Bombardment'),
(119476,119798,2,'Bulwark - repeats Bombardment while the shield holds');

-- A click on the explosive puts it into the player's hands (16777216: spellclick)
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216 WHERE `entry`=61452;
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=61452 AND `spell_id`=119388;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(61452,119388,3,0);

-- Blade Rush goes to its marker, its damage and the explosive's Detonate hit players only
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceId`=0 AND ((`SourceGroup`=1 AND `SourceEntry` IN (124283,124290,124291)) OR (`SourceGroup`=3 AND `SourceEntry`=119703));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,124283,0,0,31,0,3,63720,0,0,0,0,'','Blade Rush - Target Stalker'),
(13,1,124290,0,0,31,0,4,0,0,0,0,0,'','Blade Rush Damage - Target players'),
(13,1,124291,0,0,31,0,3,63720,0,0,0,0,'','Blade Rush Dummy - Target Stalker'),
(13,3,119703,0,0,31,0,4,0,0,0,0,0,'','Detonate - Target players only');
