-- 70 more script rows cast a spell for an enemy on the creature itself, so the core refused the cast: every effect of
-- these spells takes an enemy target only (SpellEffect.dbc, implicit target 6). Same fault as in
-- smartai_self_casts.sql, in other events. Below them: three area spells cast at evade, and rows that name the wrong spell. Rerunnable.

-- 52 rows in a fight already (in combat, at range, at low health, on aggro, victim casting): only the target changes.
UPDATE `smart_scripts` SET `target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`,`action_param1`) IN (
  (1674,0,3237),(2039,0,15793),(2464,0,6253),(3921,2,25712),(4302,0,17143),(4961,0,12555),(7318,1,12161),
  (8438,1,12471),(8534,0,16573),(9056,3,13953),(9817,4,7068),(10464,0,17105),(11445,1,22574),(14502,0,16636),
  (15126,0,22911),(15127,0,22911),(17716,0,22120),(18088,1,34787),(18632,2,7160),(18635,0,33480),(18635,1,38226),
  (19209,0,33480),(19209,1,38226),(19529,0,9080),(20095,1,15496),(20765,2,15496),(23163,1,40542),(23237,0,41230),
  (25730,19,16044),(27680,11,51897),(27716,3,15501),(27734,0,52496),(28214,6,6713),(28580,16,61507),
  (29350,1,53437),(30287,0,56715),(30287,1,59114),(30471,3,23262),(30921,0,46202),(30922,1,13446),(31098,1,15496),
  (31754,1,51878),(48505,3,90960),(49852,3,90960),(59180,3,34828),(59181,3,32011),(60434,1,80015),
  (60673,1,131553),(60846,1,11972),(60995,3,79881),(66281,0,131488),(66693,1,9613));

-- Drain Life below 30% health. Without a repeat time the row runs on every update and would cut off its own channel;
-- the 4.3.4 row of 11340 repeats after 7-10 s.
UPDATE `smart_scripts` SET `event_param3`=7000,`event_param4`=10000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (11340,2,24618),(59715,2,84533),(59797,2,84533));

-- Captain Tuubid (15392) gives the Attack Order on a random enemy, not on the one he fights.
UPDATE `smart_scripts` SET `target_type`=5 WHERE `source_type`=0 AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`,`action_param1`) IN (
  (15392,1,25471));

-- Warlord Tartek (28105): 5000-8000 are the milliseconds of an in-combat row, not yards.
UPDATE `smart_scripts` SET `event_type`=0,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (28105,7,29426));

-- At evade there is no enemy left. These rows now run in the fight, whenever the victim is within the spell's range
-- (SpellRange.dbc, at most 40 yards), every 12-15 s or after the spell's own cooldown where that is longer.
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=5,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (59378,1,126269),(60200,1,119594),(67281,1,33661),(67334,1,120436));
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=5,`event_param3`=45000,`event_param4`=45000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (58116,1,6016));
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=10,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (67284,1,10966));
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=30,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (67296,1,79961),(67354,1,22120));
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=30,`event_param3`=300000,`event_param4`=300000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (67399,1,79883),(67646,1,79883));
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=40,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (59156,1,127236),(67283,1,34345),(67636,1,133396));

-- Trample, Thunderclap and Undermined hit enemies around the caster: the target stays, the moment moves into the fight.
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=5,`event_param3`=12000,`event_param4`=15000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (59295,1,5568),(67373,1,135873),(67435,1,130437));

-- Rows that name the wrong spell. The right one is in the creature's spell list in the 5.4.8 creature_template (alexkulya
-- world database), except for
-- 3271 (his out-of-combat row casts 324 already), 4967 (the 4.3.4 script of this row casts 7120), 58221 and 68321.
-- 58221: 129579 is Mogu Prison Rune; Pounce is 119579, next to his Ravage 119580.
-- 68321: 134811 is the damage on landing, 134787 the leap that triggers it.
UPDATE `smart_scripts` SET `action_param1`=324,`comment`='Frostmane Seer - Out of Combat - Cast Lightning Shield' WHERE `entryorguid`=1397 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=26364;
UPDATE `smart_scripts` SET `action_param1`=324,`comment`='Razormane Mystic - In Combat - Cast Lightning Shield' WHERE `entryorguid`=3271 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=26364;
UPDATE `smart_scripts` SET `action_param1`=8599,`comment`='Dragonmaw Battlemaster - In Combat - Cast Enrage' WHERE `entryorguid`=1037 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=11839;
UPDATE `smart_scripts` SET `action_param1`=7120,`comment`='Archmage Tervosh - In Combat - Cast Proudmoore\'s Defense' WHERE `entryorguid`=4967 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=11971;
UPDATE `smart_scripts` SET `action_param1`=12040,`comment`='Hate\'rel - In Combat - Cast Shadow Shield (Normal Dungeon)' WHERE `entryorguid`=9034 AND `source_type`=0 AND `id`=2 AND `link`=0 AND `action_type`=11 AND `action_param1`=15232;
UPDATE `smart_scripts` SET `action_param1`=14033,`comment`='Hate\'rel - In Combat - Cast Mana Burn (Normal Dungeon)' WHERE `entryorguid`=9034 AND `source_type`=0 AND `id`=3 AND `link`=0 AND `action_type`=11 AND `action_param1`=15232;
UPDATE `smart_scripts` SET `action_param1`=22418,`comment`='Wildspawn Felsworn - Out of Combat - Cast Chaotic Focus' WHERE `entryorguid`=11455 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=12542;
UPDATE `smart_scripts` SET `action_param1`=16727,`comment`='Warpwood Stomper - In Combat - Cast War Stomp' WHERE `entryorguid`=11465 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=22414;
UPDATE `smart_scripts` SET `action_param1`=8281,`comment`='Duskwing - In Combat - Cast Sonic Burst' WHERE `entryorguid`=11897 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=14516;
UPDATE `smart_scripts` SET `action_param1`=54761,`comment`='Sapphire Hive Queen - In Combat - Cast Poison Stinger' WHERE `entryorguid`=28087 AND `source_type`=0 AND `id`=0 AND `link`=0 AND `action_type`=11 AND `action_param1`=48193;
UPDATE `smart_scripts` SET `action_param1`=48193,`comment`='Sapphire Hive Queen - At 30% HP - Cast Enrage' WHERE `entryorguid`=28087 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=54761;
UPDATE `smart_scripts` SET `action_param1`=10966,`comment`='Umbral Brute - In Combat - Cast Uppercut' WHERE `entryorguid`=30922 AND `source_type`=0 AND `id`=2 AND `link`=0 AND `action_type`=11 AND `action_param1`=34439;
UPDATE `smart_scripts` SET `action_param1`=12471,`comment`='Fixxul Lonelyheart - In Combat - Cast Shadow Bolt' WHERE `entryorguid`=66281 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=131488;
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=10,`event_param2`=30,`event_param3`=12000,`event_param4`=15000,`action_param1`=119579,`target_type`=2 WHERE `entryorguid`=58221 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=129579;
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=15,`event_param2`=40,`event_param3`=12000,`event_param4`=15000,`action_param1`=134787,`target_type`=2 WHERE `entryorguid`=68321 AND `source_type`=0 AND `id`=1 AND `link`=0 AND `action_type`=11 AND `action_param1`=134811;
