-- Creatures of the open world held SmartAI rows limited to a dungeon difficulty (event_flags 2 normal, 4 heroic).
-- SmartScript::FillScript drops such a row outside an instance, so the spell was never cast. Rerunnable.
-- The spells were checked against the spell list of the same creature in the 5.4.8 creature_template.

-- The spell fits and nothing else changes: clear the two dungeon bits.
UPDATE `smart_scripts` SET `event_flags` = `event_flags` & ~6 WHERE `source_type`=0 AND (`entryorguid`,`id`) IN ((18870,1),(26681,11),(59715,0),(59715,1),(59797,0),(59797,1),(62440,1),(62448,1),(62457,1),(62520,1),(63693,1),(66315,0));

-- Scripts that need more than the bits:
-- 9043 Scarshield Grunt: the limited row was a second copy of the row that runs.
-- 62293 Shan'ze Serpentbinder, 66476 Reef Pincher, 66514 Fluttering Moth: the range event reached further than the
--   spell (5, 5 and 20 yards), so the cast at the pull failed and the event waited 12-15 s for the next one.
-- 62515 Shan'ze Beastmaster: 125980 is Water Blossom; its spell list holds 124980 Summon Quilen.
-- 62759 Kor'thik Scorpid: 127811 Master of Puppets targets the caster's master, and it has none. Row removed.
-- 63673 Farraki Sand-Stormer: Burning Winds takes an enemy target, the row cast it on the creature itself.
-- 63694 Sra'thik Hivelord: 131260 Summon Adds is a script effect that no script handles. Row removed.
-- 63696 Ravenous Kunchong: Breath of Fire, Clash and Keg Smash are the rows of Lao-Chin the Iron Belly (62595) and are
--   not in its spell list. Rows removed.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (9043,62293,62515,62759,63673,63694,63696,66476,66514);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9043,0,0,0,9,0,100,0,0,0,0,0,11,11976,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarshield Grunt - Within 0-0 Range - Cast \'Strike\''),
(62293,0,0,0,11,0,100,0,0,0,0,0,11,122086,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Corruption'),
(62293,0,1,0,9,0,100,0,0,5,12000,15000,11,126218,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Stone Strike'),
(62515,0,0,0,11,0,100,0,0,0,0,0,11,125971,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Ground Pummel'),
(62515,0,1,0,9,0,100,0,0,30,12000,15000,11,124980,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Summon Quilen'),
(62759,0,0,0,0,0,100,0,8000,10000,12000,15000,11,127938,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Envenom'),
(63673,0,0,0,4,0,100,1,0,0,0,0,11,131524,0,0,0,0,0,2,0,0,0,0,0,0,0,'Farraki Sand-Stormer - On Aggro - Cast Burning Winds'),
(63673,0,1,0,0,0,100,0,15000,15000,25000,40000,11,131553,0,0,0,0,0,2,0,0,0,0,0,0,0,'Farraki Sand-Stormer - In Combat - Cast Heat Lightning'),
(63694,0,0,0,11,0,100,0,0,0,0,0,11,131287,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Sonic Eruption'),
(63696,0,0,0,11,0,100,0,0,0,0,0,11,128849,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Guard on Spawn'),
(66476,0,0,0,11,0,100,0,0,0,0,0,11,79174,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Sand Spray'),
(66476,0,1,0,9,0,100,0,0,5,12000,15000,11,79175,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Slap & Chop'),
(66514,0,0,0,11,0,100,0,0,0,0,0,11,130928,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Flutter Flies'),
(66514,0,1,0,9,0,100,0,0,20,12000,15000,11,130934,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Flutter Flies');
