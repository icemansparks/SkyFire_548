-- Northwatch Lug (39245, 39249; Breaking the Chain, 25167, Tiragarde Keep): cast Fisticuffs
-- in combat. Both entries have no AIName and no smart_scripts, so they only auto-attack.
-- Source: Cata TDB 434.22011 (sniff data): SmartAI, cast Fisticuffs (75356) on the victim
-- 5 s into combat, then every 14-17 s. The alexkulya/pandaria_5.4.8 world database gives
-- both entries spell 75356 as well. Rerunnable.

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (39245, 39249);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (39245, 39249) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(39245,0,0,0,0,0,100,0,5000,5000,14000,17000,0,11,75356,0,0,0,0,0,2,0,0,0,0,0,0,0,'Northwatch Lug - In Combat - Cast Fisticuffs'),
(39249,0,0,0,0,0,100,0,5000,5000,14000,17000,0,11,75356,0,0,0,0,0,2,0,0,0,0,0,0,0,'Northwatch Lug - In Combat - Cast Fisticuffs');
