-- Quest 13961 "Drag it Out of Them" (Northern Barrens): netting a Razormane Pillager (34503)
-- with the Grol'dom Net makes it friendly for 8 s; its gossip option (menu 10519, already
-- present) knocks it out and summons a Hogtied Razormane (34514) that ropes itself to the
-- player and follows. Entering area trigger 5465 at Grol'dom Farm with Dragging a Razormane
-- (65601) gives the credit, as in the MoP data; near Togrik (34513) the Hogtied despawns,
-- else after 5 minutes. As an ally summon the Hogtied takes the player's faction, so it is made
-- immune to NPCs, or nearby pillagers fight it and the rope drops. Combat stop is action 27 on
-- this core. The credit action needs SpecialFlags 2 on the quest, or the SmartAI loader skips
-- the row.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (34503,34514);
DELETE FROM `smart_scripts` WHERE `source_type` = 2 AND `entryorguid` = 5465;
DELETE FROM `areatrigger_scripts` WHERE `entry` = 5465;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` = 5465 AND `SourceId` = 2;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES (5465,'SmartTrigger');
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` IN (34503,34514);
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 2 WHERE `Id` = 13961;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34503,0,0,1,8,0,100,0,65580,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - On SpellHit Grol''dom Net - Say Line 0'),
(34503,0,1,2,61,0,100,0,0,0,0,0,0,11,65581,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 0 - Cast Snared in Net'),
(34503,0,2,3,61,0,100,0,0,0,0,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 1 - Set Faction 35'),
(34503,0,3,4,61,0,100,0,0,0,0,0,0,27,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 2 - Combat Stop'),
(34503,0,4,0,61,0,100,0,0,0,0,0,0,67,34503,8000,8000,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 3 - Create Timed Event'),
(34503,0,5,6,59,0,100,0,34503,0,0,0,0,28,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - On Timed Event Triggered - Remove All Auras'),
(34503,0,6,7,61,0,100,0,0,0,0,0,0,2,109,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 5 - Set Faction 109'),
(34503,0,7,8,61,0,100,0,0,0,0,0,0,5,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 6 - Play Emote 35'),
(34503,0,8,0,61,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 7 - Say Line 1'),
(34503,0,9,10,62,0,100,0,10519,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Razormane Pillager - On Gossip Select - Close Gossip'),
(34503,0,10,11,61,0,100,0,0,0,0,0,0,86,65595,0,7,0,0,0,7,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 9 - Cross Cast Summon Hogtied Razormane'),
(34503,0,11,12,61,0,100,0,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 10 - Die'),
(34503,0,12,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pillager - Linked To Id 11 - Despawn'),
(34514,0,0,0,1,0,100,0,1000,1000,1000,1000,0,11,65610,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - OOC - Cast Razormane Dragging Trigger'),
(34514,0,1,2,54,0,100,0,0,0,0,0,0,64,1,0,0,0,0,0,21,5,0,0,0,0,0,0,'Hogtied Razormane - On Summoned - Store Target List'),
(34514,0,2,0,61,0,100,0,0,0,0,0,0,67,34514,500,500,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 1 - Create Timed Event'),
(34514,0,3,4,59,0,100,0,34514,0,0,0,0,86,65596,0,12,1,0,0,19,34514,5,0,0,0,0,0,'Hogtied Razormane - On Timed Event Triggered - Cross Cast Hogtied Razormane Rope'),
(34514,0,4,5,61,0,100,0,0,0,0,0,0,29,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 3 - Follow Target'),
(34514,0,5,0,61,0,100,0,0,0,0,0,0,11,65601,0,0,0,0,0,12,1,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 4 - Cast Dragging a Razormane'),
(34514,0,6,7,75,0,100,1,0,34513,10,1000,0,29,0,0,0,0,0,0,19,34513,20,0,0,0,0,0,'Hogtied Razormane - On Distance Creature - Follow Target'),
(34514,0,7,8,61,0,100,0,0,0,0,0,0,28,65601,0,0,0,0,0,12,1,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 6 - Remove Aura Dragging a Razormane'),
(34514,0,8,9,61,0,100,0,0,0,0,0,0,15,13961,0,0,0,0,0,12,1,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 7 - Quest Credit'),
(34514,0,9,10,61,0,100,0,0,0,0,0,0,28,65596,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 8 - Remove Aura Hogtied Razormane Rope'),
(34514,0,10,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - Linked To Id 9 - Despawn'),
(34514,0,11,0,54,0,100,0,0,0,0,0,0,18,131584,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - On Summoned - Set Unit Flags Immune To NPC, Pacified'),
(34514,0,12,0,54,0,100,0,0,0,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - On Summoned - Set Run On'),
(34514,0,13,0,54,0,100,0,0,0,0,0,0,41,300000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hogtied Razormane - On Summoned - Despawn In 300 s'),
(5465,2,0,1,46,0,100,0,5465,0,0,0,0,15,13961,0,0,0,0,0,7,0,0,0,0,0,0,0,'Areatrigger Grol''dom Farm - On Trigger - Quest Credit'),
(5465,2,1,0,61,0,100,0,0,0,0,0,0,28,65601,0,0,0,0,0,7,0,0,0,0,0,0,0,'Areatrigger Grol''dom Farm - Linked To Id 0 - Remove Aura Dragging a Razormane');
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,5465,2,0,1,0,65601,0,0,0,0,0,'','SAI areatrigger 5465 triggers only if player has aura Dragging a Razormane'),
(22,1,5465,2,0,9,0,13961,0,0,0,0,0,'','SAI areatrigger 5465 triggers only while Drag it Out of Them is taken');
