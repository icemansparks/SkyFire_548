-- Shado-Pan Monastery: the hatred spirits (58803, 58807, 58810) cannot be defeated until a player performs the Purification
-- Ritual (111690) on the Slain Shado-Pan Defender (58794) beside them. A click on him cast Ride Vehicle (46598), and nothing
-- shielded the spirits.
UPDATE `creature_template_addon` SET `auras` = '111698 115162 35356' WHERE `entry` = 58794; -- plus Apparitions
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` = 58794;
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES
(58794, 111690, 1, 0);
DELETE FROM `spell_script_names` WHERE `spell_id` IN (111690, 112060);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(111690, 'spell_purification_ritual'),
(112060, 'spell_shadopan_apparitions');
-- The shield reaches the three spirits only, no player.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 112060;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,112060,0,0,31,0,3,58803,0,0,0,0,'','Apparitions - Target Residual Hatred'),
(13,1,112060,0,1,31,0,3,58807,0,0,0,0,'','Apparitions - Target Vestige of Hatred'),
(13,1,112060,0,2,31,0,3,58810,0,0,0,0,'','Apparitions - Target Fragment of Hatred');
-- Shado-Pan Warden: Unbalancing Strikes, his melee hits reduce the armor of the target (115630, corrected in SpellMgr).
UPDATE `creature_template_addon` SET `auras` = '8279 115545 124337' WHERE `entry` = 59751;
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. It has Apparitions on the spirits too, the client text only on the body.
