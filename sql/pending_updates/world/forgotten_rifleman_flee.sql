-- Forgotten Rifleman (27225) flees at 15% health. Action 23 adds to the current phase: row 17 added 2 to phase 1 and
-- ended in phase 3, which no row uses, so the flee rows 18 to 20 (phase 2) never ran and he stopped shooting.
-- Row 17 now adds 1, once per fight (event flag 1, as the health row of the Stonesplinter Scout, 1162, has it), and
-- row 20 takes 1 off again, so he shoots on after the flee. Without the flag row 17 would fire again on every
-- update and repeat the flee and its emote.
-- The world DB of alexkulya/pandaria_5.4.8, release 2026_08_16, has the same fault, so these two rows are a
-- correction, not 5.4.8 data. The other 22 rows are 5.4.8's, unchanged.
DELETE FROM `smart_scripts` WHERE `entryorguid`=27225 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27225,0,0,1,62,0,100,0,9543,0,0,0,85,48830,3,0,0,0,0,7,0,0,0,0,0,0,0,'Forgotten Rifleman - On Gossip Option 0 Selected - Invoker Cast \'Forgotten Rifleman Credit\''),
(27225,0,1,0,61,0,100,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Forgotten Rifleman - On Gossip Option 0 Selected - Close Gossip'),
(27225,0,2,3,11,0,100,0,0,0,0,0,21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - On Respawn - Disable Combat Movement'),
(27225,0,3,0,61,0,100,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - On Respawn - Stop Attacking'),
(27225,0,4,0,23,0,100,0,48143,0,0,0,11,48143,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - On Has Aura \'Forgotten Aura\' - Cast \'Forgotten Aura\''),
(27225,0,5,6,4,0,100,0,0,0,0,0,11,15547,1,0,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - On Aggro - Cast \'Shoot\''),
(27225,0,6,0,61,0,100,0,0,0,0,0,23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - On Aggro - Increment Phase By 1'),
(27225,0,7,8,0,1,100,0,5,30,2300,3900,11,15547,1,0,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - In Combat - Cast \'Shoot\' (Phase 1)'),
(27225,0,8,0,61,1,100,0,0,0,0,0,40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - In Combat - Set Sheath Ranged (Phase 1)'),
(27225,0,9,0,0,1,100,0,9000,12000,9000,14000,11,17174,1,1,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - In Combat - Cast \'Concussive Shot\' (Phase 1)'),
(27225,0,10,11,9,1,100,0,25,80,0,0,21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 25-80 Range - Enable Combat Movement (Phase 1)'),
(27225,0,11,0,61,1,100,0,0,0,0,0,20,1,0,0,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 25-80 Range - Start Attacking (Phase 1)'),
(27225,0,12,13,9,1,100,0,0,5,0,0,21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 0-5 Range - Enable Combat Movement (Phase 1)'),
(27225,0,13,14,61,1,100,0,0,0,0,0,40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 0-5 Range - Set Sheath Melee (Phase 1)'),
(27225,0,14,0,61,1,100,0,0,0,0,0,20,1,0,0,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 0-5 Range - Start Attacking (Phase 1)'),
(27225,0,15,16,9,1,100,0,5,15,0,0,21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 5-15 Range - Disable Combat Movement (Phase 1)'),
(27225,0,16,0,61,1,100,0,0,0,0,0,20,0,0,0,0,0,0,2,0,0,0,0,0,0,0,'Forgotten Rifleman - Within 5-15 Range - Stop Attacking (Phase 1)'),
(27225,0,17,0,2,1,100,1,0,15,0,0,23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Between 0-15% Health - Increment Phase By 1 (Phase 1)'),
(27225,0,18,19,2,2,100,0,0,15,0,0,21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Between 0-15% Health - Enable Combat Movement (Phase 2)'),
(27225,0,19,20,61,2,100,1,0,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Between 0-15% Health - Flee For Assist (Phase 2)'),
(27225,0,20,0,61,2,100,0,0,0,0,0,23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Between 0-15% Health - Decrement Phase By 1 (Phase 2)'),
(27225,0,21,0,7,0,100,0,0,0,0,0,40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - On Evade - Set Sheath Melee (Phase 2)'),
(27225,0,22,23,8,0,100,0,48882,0,0,0,3,27465,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman  - Morph to Forgotten Soul'),
(27225,0,23,0,61,0,100,0,0,0,0,0,51,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forgotten Rifleman - Link - Die');
