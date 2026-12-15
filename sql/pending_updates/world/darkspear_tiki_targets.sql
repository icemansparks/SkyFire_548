-- Echo Isles training grounds: the Tiki Targets (38038) wake the Novice Darkspear trainees.
-- The novices react to data 0 1 by attacking the closest Tiki Target (their SmartAI comes with the
-- Kalimdor SmartAI rows), but nothing set that data. The novices still fight by aggro, but the targets
-- cast no visual, regenerate health and cast no death spell.
-- Source: alexkulya/pandaria_5.4.8 world release 2026_08_16, smart_scripts 38038 and timed action
-- lists 3803800 to 3803802. On respawn (SmartAI::InitializeAI raises it at first load too) the target
-- runs one list at random: a visual, then data 0 1 on every novice entry within 50 yd.
-- Adapted: the existing quest credit rows 0 to 8 stay, the new rows take ids 9 to 11. The source's
-- actions 117 (linked health regen) and 203 (combat stop every second) are left out: SmartAI here ends
-- at action 115. The linked action 102 (health regen off) stays.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=38038;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=38038 AND `id` IN (9,10,11);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (3803800,3803801,3803802);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38038,0,9,10,11,0,100,0,0,0,0,0,87,3803800,3803801,3803802,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - On Respawn - Run Random Script'),
(38038,0,10,0,61,0,100,0,0,0,0,0,102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - Linked To Id 9 - Set Health Regen 0'),
(38038,0,11,0,6,0,100,0,0,0,0,0,11,71240,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - On Death - Cast Spell ''Tiki Target Death'''),
(3803800,9,0,0,0,0,100,0,1000,1000,0,0,11,71064,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - On Script - Cast Tiki Target Visual 1'),
(3803800,9,1,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38281,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,2,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38268,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,3,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,42619,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,4,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38272,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,5,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38282,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,6,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38278,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,7,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38279,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803800,9,8,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38280,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,0,0,0,0,100,0,1000,1000,0,0,11,71065,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - On Script - Cast Tiki Target Visual 2'),
(3803801,9,1,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38281,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,2,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38268,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,3,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,42619,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,4,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38272,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,5,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38282,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,6,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38278,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,7,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38279,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803801,9,8,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38280,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,0,0,0,0,100,0,1000,1000,0,0,11,71066,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiki Target - On Script - Cast Tiki Target Visual 3'),
(3803802,9,1,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38281,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,2,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38268,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,3,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,42619,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,4,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38272,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,5,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38282,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,6,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38278,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,7,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38279,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1'),
(3803802,9,8,0,0,0,100,0,0,0,0,0,45,0,1,0,0,0,0,11,38280,50,0,0,0,0,0,'Tiki Target - On Script - Set Data 0 1');
