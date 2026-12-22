-- 49 creatures cast a spell for an enemy on themselves at respawn (event 11) or evade (event 7). Every effect of these
-- spells takes an enemy target only (SpellEffect.dbc, implicit target 6), so the cast was refused and the creature
-- never used the spell. They now cast it at their victim whenever the victim is within the spell's range
-- (SpellRange.dbc, at most 40 yards), every 12-15 s like the other 5.4.8 rows of this kind. Rerunnable.
-- Where 5.4.8 has a spell list for the creature in creature_template, the spell is in it.

-- 0-5 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=5,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58215,0),(58215,1),(58221,0),(58455,0),(58457,0),(58457,1),(58634,0),(58784,0),(58858,0),(58884,0),(58885,0),
  (58887,0),(59251,0),(59251,1),(60196,0),(60546,0),(63044,0),(63044,1),(64615,0),(65872,1),(66860,0),(66860,1),
  (66861,0),(66861,1),(67344,0),(67344,1),(67435,0),(67563,0),(67689,0),(68321,0),(68583,0),(72761,0),(73347,0));

-- 0-8 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=8,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58067,0));

-- 0-10 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=10,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58411,0),(58611,0),(65819,0),(65821,0));

-- 0-15 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=15,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (67362,1));

-- 0-20 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=20,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (60299,0),(67563,1),(73347,1));

-- 0-30 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=30,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (57257,0),(58931,0),(59295,0),(60299,1),(65638,1),(65802,0),(66934,0),(67373,0),(67425,0));

-- 0-40 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=0,`event_param2`=40,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58274,0),(62440,0),(62457,0),(65638,0),(65872,0),(66934,1),(67317,0),(67362,0),(67425,1),(68322,0),(68322,1),
  (72279,0));

-- 5-30 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=5,`event_param2`=30,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58858,1),(61311,0));

-- 8-25 yards
UPDATE `smart_scripts` SET `event_type`=9,`event_param1`=8,`event_param2`=25,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (58884,1),(58887,1),(62552,0));

-- Gai-Cho Yaungol (62552) opens with his other Charge, so this one comes 8-10 s into the fight.
UPDATE `smart_scripts` SET `event_type`=0,`event_param1`=8000,`event_param2`=10000,`event_param3`=12000,`event_param4`=15000,`target_type`=2 WHERE `source_type`=0 AND `event_type` IN (7,11) AND `action_type`=11 AND `target_type`=1 AND (`entryorguid`,`id`) IN (
  (62552,1));

-- Scripts of other creatures, not in the spell list of these two. Nothing is left, so SmartAI goes too:
-- 59105 Wandering Greenback, a turtle: Bloodletting and Savage Strikes are the rows of Wildscale Saurok (58215).
-- 63696 Ravenous Kunchong: Guard is a row of Lao-Chin the Iron Belly (62595).
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=59105 AND `action_type`=11 AND `action_param1` IN (119561,119569)) OR (`entryorguid`=63696 AND `action_type`=11 AND `action_param1`=128849));
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (59105,63696) AND `AIName`='SmartAI';
