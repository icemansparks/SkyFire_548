-- Naj'tess (39072), quest Consort of the Sea Witch (24625): he never fights back.
-- His SmartAI casts Red Beam (Drops) (30944) on a Lost Bloodtalon Hatchling at respawn. The beam is
-- an endless channel whose interrupt flags leave out damage taken, so melee hits do not break it,
-- and a creature that is casting does not melee. He stands beaming the hatchling until he dies.
-- Fix: break the beam on aggro and start it again once he is back home after an evade.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=39072 AND `id` IN (2,3);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(39072,0,2,0,4,0,100,0,0,0,0,0,92,0,30944,0,0,0,0,1,0,0,0,0,0,0,0,'Naj''tess - On Aggro - Interrupt Red Beam (Drops)'),
(39072,0,3,0,21,0,100,0,0,0,0,0,11,30944,0,0,0,0,0,19,39157,20,0,0,0,0,0,'Naj''tess - On Reached Home - Cast Red Beam (Drops)');
