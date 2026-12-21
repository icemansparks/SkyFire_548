-- 5.4.8 smart scripts for 8 gameobjects whose templates were empty placeholders, from alexkulya/pandaria_5.4.8 release 2026_08_16.
-- Marmot Hole (Rampaging Rodents 29910), Grummle Cage (30608), Ancient Amber Chunk, Sra'thik Idol (31198), Signal Fire
-- (Domination Point 32108), Sunreaver Mana Collector, Sunreaver Perimeter Ward (32634, 32827) and Cave-in.
-- 217758's row pointed at a link row 5.4.8 does not have; that link is dropped.
DELETE FROM `smart_scripts` WHERE `source_type` = 1 AND `entryorguid` IN (209835,211307,212980,213309,216274,216299,217758,220815);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(209835,1,0,0,70,0,100,0,2,0,0,0,33,60967,0,0,0,0,0,7,0,0,0,0,0,0,0,'Marmot Hole - On Activated - Quest Credit ''Plump Marmot'''),
(211307,1,0,1,70,0,100,0,2,0,0,0,33,60012,0,0,0,0,0,7,0,0,0,0,0,0,0,'Grummle Cage - On Activated - Quest Credit ''Imprisoned Grummle'''),(211307,1,1,0,61,0,100,0,0,0,0,0,45,1,0,0,0,0,0,11,60012,5,0,0,0,0,0,'Grummle Cage - On Link - Set Data 1 0 on the Prisoner'),
(212980,1,0,1,70,0,100,0,2,0,0,0,85,121922,2,0,0,0,0,7,0,0,0,0,0,0,0,'Ancient Amber Chunk - On Activated - Invoker Cast ''Break Amber: Initiate'''),(212980,1,1,2,61,0,100,0,0,0,0,0,85,123786,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ancient Amber Chunk - On Link - Invoker Cast ''Break Amber'''),(212980,1,2,0,61,0,100,0,0,0,0,0,28,59073,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ancient Amber Chunk - On Link - Remove Aura ''Phase - Quest Zone-Specific 01'''),
(213309,1,0,0,70,0,100,0,2,0,0,0,33,63701,0,0,0,0,0,7,0,0,0,0,0,0,0,'Sra''thik Idol - On Activated - Quest Credit ''Eastern idol'''),
(216274,1,0,0,20,0,100,0,32108,0,0,0,62,870,0,0,0,0,0,7,0,0,0,-1800.65,2469.62,24.521,0.6738,'Signal Fire - On Quest ''Domination Point'' Rewarded - Teleport Player'),
(216299,1,0,0,64,0,100,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunreaver Mana Collector - On Use - Despawn'),
(217758,1,0,0,64,0,100,0,0,0,0,0,41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunreaver Perimeter Ward - On Use - Despawn In 2 s'),
(220815,1,0,0,64,0,100,0,0,0,0,0,41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cave-in - On Use - Despawn In 3 s');
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` IN (209835,211307,212980,213309,216274,216299,217758,220815) AND `AIName` = '' AND `ScriptName` = '';
