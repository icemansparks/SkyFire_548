-- Quest Simian Sabotage (30337): the Barrel of Fireworks (59284) goes off and credits the pile it stands at.
-- 5.4.8 data: item 79885 casts 113897, which summons the barrel for 10 s, 3 yd in front of the player. The objectives
-- count 59276 (weapons), 59278 (tools), 59279 (beer) and 59280 (grain). Level 90: alexkulya/pandaria_5.4.8 world DB,
-- release 2026_08_16; at level 1 one hit of a hozen next to the pile kills the barrel before it goes off.
-- No 5.4.8 source has the script. Guesses: the 5 s fuse, the 15 yd reach, the firework visual (126169) and the
-- passive barrel. Player reports only say that it goes off after a delay and counts from a few yards away.
-- Rerunnable: every INSERT follows a DELETE of the same keys.
UPDATE `creature_template` SET `minlevel` = 90, `maxlevel` = 90, `AIName` = 'SmartAI' WHERE `entry` = 59284;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 59284 AND `source_type` = 0;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 5928400 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_param1`,`event_param2`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(59284,0,0,0,54,0,0,8,0,0,1,'Barrel of Fireworks - Just Summoned - Set React State Passive'),
(59284,0,1,0,54,0,0,80,5928400,2,1,'Barrel of Fireworks - Just Summoned - Run Explosion Script'),
(5928400,9,0,0,0,5000,5000,11,126169,2,1,'Barrel of Fireworks - Explosion Script - Cast Firework Cosmetic 1'),
(5928400,9,1,0,0,0,0,33,59276,0,23,'Barrel of Fireworks - Explosion Script - Credit Weapons (near the pile)'),
(5928400,9,2,0,0,0,0,33,59278,0,23,'Barrel of Fireworks - Explosion Script - Credit Tools (near the pile)'),
(5928400,9,3,0,0,0,0,33,59279,0,23,'Barrel of Fireworks - Explosion Script - Credit Beer (near the pile)'),
(5928400,9,4,0,0,0,0,33,59280,0,23,'Barrel of Fireworks - Explosion Script - Credit Grain (near the pile)'),
(5928400,9,5,0,0,2000,2000,41,0,0,1,'Barrel of Fireworks - Explosion Script - Despawn');

-- One object from the middle of each pile stands for the pile.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` = 5928400 AND `SourceId` = 9;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`Comment`) VALUES
(22,2,5928400,9,30,1,211060,15,'Barrel of Fireworks - Credit Weapons only within 15 yd of a Stolen Weapon'),
(22,3,5928400,9,30,1,211041,15,'Barrel of Fireworks - Credit Tools only within 15 yd of the Stolen Tools'),
(22,4,5928400,9,30,1,211061,15,'Barrel of Fireworks - Credit Beer only within 15 yd of the Stolen Beer'),
(22,5,5928400,9,30,1,211086,15,'Barrel of Fireworks - Credit Grain only within 15 yd of the Stolen Grain');
