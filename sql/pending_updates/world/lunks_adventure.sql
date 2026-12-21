-- Lunk's Adventure (27959 Glassweb Spiders, 27983 Dark Iron Steamsmiths) in Searing Gorge.
-- SmartAI rows from the 5.4.8 world DB (alexkulya/pandaria_5.4.8 release 2026_08_16). The rows of 5840 and 5856 that
-- catch the prey at half health are left out: npc_lunk_follower does that for the player who owns the Lunk.

-- 5.4.8 levels for the four Lunks. A summon takes the player's faction, so the beasts and dwarves around him would
-- attack and kill him; UNIT_FLAG_IMMUNE_TO_NPC (512) is not in 5.4.8's rows and keeps them off him.
UPDATE `creature_template` SET `minlevel`=47,`maxlevel`=47,`unit_flags`=`unit_flags`|512 WHERE `entry` IN (47280,47281,47333);
UPDATE `creature_template` SET `minlevel`=85,`maxlevel`=85,`exp`=3,`unit_flags`=`unit_flags`|512 WHERE `entry`=47332;

-- Lunk who offers the quest: 47332 takes off 88291, the spell that summons him (5.4.8 names 88152, 47280's, on both)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (5840,5856,47280,47332);

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (5840,5856,47280,47332) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5840,0,0,0,0,0,100,0,7000,7000,12000,15000,0,11,11983,1,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Steamsmith - In Combat - Cast Steam Jet'),
(5840,0,1,0,6,0,50,0,0,0,0,0,0,86,88291,2,7,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Steamsmith - On Death - Cross Cast Summon Lunk'),
(5840,0,2,0,36,0,100,0,0,0,0,0,0,19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Steamsmith - Corpse Removed - Remove Immune Flags'),
(5856,0,0,0,6,0,50,0,0,0,0,0,0,86,88152,2,7,0,0,0,1,0,0,0,0,0,0,0,'Glassweb Spider - On Death - Cross Cast Summon Lunk'),
(5856,0,1,0,36,0,100,0,0,0,0,0,0,19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Glassweb Spider - Corpse Removed - Remove Immune Flags'),
(47280,0,0,1,19,0,100,1,27959,0,0,0,0,28,88152,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lunk - On Quest Accepted - Remove Summon Lunk Aura'),
(47280,0,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lunk - On Quest Accepted - Despawn'),
(47332,0,0,1,19,0,100,1,27983,0,0,0,0,28,88291,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lunk - On Quest Accepted - Remove Summon Lunk Aura'),
(47332,0,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lunk - On Quest Accepted - Despawn');

-- Lunk turns up for a killer who never had that quest, has its level (46) and no such Lunk waiting (the summon aura)
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (5840,5856) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,2,5840,0,0,14,0,27983,0,0,0,0,0,'','Dark Iron Steamsmith - Summon Lunk only without Lunk''s Adventure'),
(22,2,5840,0,0,27,0,46,3,0,0,0,0,'','Dark Iron Steamsmith - Summon Lunk only from level 46'),
(22,2,5840,0,0,1,0,88291,1,0,1,0,0,'','Dark Iron Steamsmith - Summon Lunk only without a Lunk waiting'),
(22,1,5856,0,0,14,0,27959,0,0,0,0,0,'','Glassweb Spider - Summon Lunk only without Lunk''s Adventure'),
(22,1,5856,0,0,27,0,46,3,0,0,0,0,'','Glassweb Spider - Summon Lunk only from level 46'),
(22,1,5856,0,0,1,0,88152,1,0,1,0,0,'','Glassweb Spider - Summon Lunk only without a Lunk waiting');

-- Lunk who follows the player (summoned by the spell_area rows of 88166 and 88292) and takes the quest back
UPDATE `creature_template` SET `npcflag`=`npcflag`|2,`ScriptName`='npc_lunk_follower' WHERE `entry` IN (47281,47333);

DELETE FROM `creature_questender` WHERE (`id`=47281 AND `quest`=27959) OR (`id`=47333 AND `quest`=27983);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(47281,27959),
(47333,27983);

-- The spells that summon him, in Searing Gorge while the quest is incomplete or complete
DELETE FROM `spell_area` WHERE `spell` IN (88166,88292) AND `area`=51;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_end`,`aura_spell`,`racemask`,`gender`,`autocast`,`quest_start_status`,`quest_end_status`) VALUES
(88166,51,27959,27959,0,0,2,1,74,11),
(88292,51,27983,27983,0,0,2,1,74,11);
