-- Cook Torka (3191, Razor Hill, Durotar): idle cooking animation. The entry has no
-- AIName and no smart_scripts, so he stands still.
-- Source: Cata TDB 434.22011 (sniff data): SmartAI, every 20 s out of combat run action
-- list 319100, which sets emote state 69 and back to 0 after 10 s. event_flags 0x200 on
-- the out-of-combat row becomes 0: SmartScriptMgr.h defines no flag above 0x100.
-- MoP: the NPC is unchanged in 5.4.8 (level 6, display 3751); emotes 69 and 0 are in
-- the 5.4.8 Emotes.dbc. Rerunnable.

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 3191;
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 3191 AND `source_type` = 0) OR (`entryorguid` = 319100 AND `source_type` = 9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3191,0,0,0,1,0,100,0,1000,1000,20000,20000,0,80,319100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cook Torka - Out of Combat - Run Script'),
(319100,9,0,0,0,0,100,0,0,0,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cook Torka - On Script - Set Emote State 69'),
(319100,9,1,0,0,0,100,0,10000,10000,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cook Torka - On Script - Set Emote State 0');
