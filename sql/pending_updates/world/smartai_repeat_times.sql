-- 49 script rows cast their spell again on every update of the fight: without a repeat time SmartScript::RecalcTimer sets a
-- row active at once. They get a repeat time, or run once per fight (event_flags 1). Rerunnable.
-- Sources: the 5.4.8 scripts of the alexkulya project, the 4.3.4 world database for creatures older than Pandaria, and the
-- 5.4.8 Spell*.dbc files.

-- The 4.3.4 script gives this row, or the same spell on the same creature, a repeat time.
UPDATE `smart_scripts` SET `event_param3`=3000,`event_param4`=3000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (314,4,20819));
UPDATE `smart_scripts` SET `event_param3`=4000,`event_param4`=7000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (9043,0,11976));
UPDATE `smart_scripts` SET `event_param3`=7000,`event_param4`=10000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (11353,0,24437),(16977,11,33245),(16977,12,29458),(26073,9,11640));
UPDATE `smart_scripts` SET `event_param3`=16000,`event_param4`=16000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (44980,2,82759));

-- Other creatures repeat the same spell at these times: Shoot, Charge and Explosive Shot in the 4.3.4 scripts, the rest
-- (Shoot 126354, Curse of Weakness, Wrath of the Light, Slam, Snap Kick, Thunderclap) in the 5.4.8 or 4.3.4 scripts.
UPDATE `smart_scripts` SET `event_param3`=2300,`event_param4`=3900 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (6182,22,6660));
UPDATE `smart_scripts` SET `event_param3`=10000,`event_param4`=10000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (63081,0,81574));
UPDATE `smart_scripts` SET `event_param3`=10000,`event_param4`=14000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (65003,0,126354));
UPDATE `smart_scripts` SET `event_param3`=15000,`event_param4`=20000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (65003,1,79721));
UPDATE `smart_scripts` SET `event_param3`=15000,`event_param4`=15000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (66934,2,11980));
UPDATE `smart_scripts` SET `event_param3`=18000,`event_param4`=22000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (68322,2,134768));
UPDATE `smart_scripts` SET `event_param3`=12000,`event_param4`=15000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (67646,2,79881));
UPDATE `smart_scripts` SET `event_param3`=8000,`event_param4`=14000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (73347,2,15618));
UPDATE `smart_scripts` SET `event_param3`=15000,`event_param4`=18000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (67636,2,81140));

-- No source for the spell itself: 12-15 s is what the neighbouring close-range rows of the 5.4.8 scripts use.
UPDATE `smart_scripts` SET `event_param3`=12000,`event_param4`=15000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (63976,2,126376),(65132,2,126913),(65638,2,129577),(68169,2,134260),(68321,2,134788),(72761,2,147309));

-- No source for the spell itself: Searing Totem and Honey Pool last 60 s (SpellDuration.dbc), so one follows the other.
-- Gaohun's Spirit Cage repeats like Rend Soul, his other low-health row.
UPDATE `smart_scripts` SET `event_param3`=60000,`event_param4`=60000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (65616,0,129775),(67283,2,132963));
UPDATE `smart_scripts` SET `event_param3`=20000,`event_param4`=20000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (62881,2,126466));

-- Flying Serpent Kick reaches 10-40 yards (SpellRange.dbc), so within 8 yards it was always refused.
UPDATE `smart_scripts` SET `event_param1`=10,`event_param2`=40,`event_param3`=12000,`event_param4`=15000 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (60546,2,119500));

-- Once per fight in the 5.4.8 or 4.3.4 script of the same creature: a low-health buff, heal or curse, a single charge,
-- Icecrown's Frostblade and Stoneform. A reset re-arms the row.
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (1118,0,3019),(1393,1,3019),(2249,0,8599),(2318,11,4063),(2359,0,3671),(2359,2,3672),(2359,4,3673),
  (2791,0,8599),(3752,2,6925),(3754,2,6925),(3755,2,6925),(16325,0,31379),(16326,0,31379),(28083,9,68909),
  (28902,0,32323),(31260,1,70291),(36896,2,69575),(37670,0,70306));

-- Permanent auras on the creature itself (SpellDuration.dbc: no end), so one cast holds for the fight. Upchuck on Vicejaw
-- has no sourced repeat time; he does it once below half health.
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1 WHERE `source_type`=0 AND `action_type`=11 AND (`entryorguid`,`id`,`action_param1`) IN (
  (58769,0,126077),(58769,2,126126),(63695,1,126031),(63695,2,125987));

-- Wanton Hostess (16459): the transform is the second step of the change at half health, but it was a health row of its own
-- for 0-0%, so it ran on every update below 1% health and the change at half health stopped after its first step.
-- It is a linked step again, as in the 5.4.8 and 4.3.4 scripts, and the change happens once.
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1 WHERE `entryorguid`=16459 AND `source_type`=0 AND `id`=1 AND `link`=2;
UPDATE `smart_scripts` SET `event_type`=61 WHERE `entryorguid`=16459 AND `source_type`=0 AND `id`=2 AND `link`=3;
