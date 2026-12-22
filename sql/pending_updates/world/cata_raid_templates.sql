-- Creatures of Blackwing Descent, the Bastion of Twilight and Dragon Soul get their 5.4.8 expansion, and twelve helpers among
-- them the level, faction and flags where those differed: most were level 1 placeholders anyone could click.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, compared by position with the TrinityCore 4.3.4
-- world DB (TDB 434.22011).
-- `exp` sets the level cap the core uses for the experience of a kill and the aggro range of a boss, and picks the base melee
-- damage of a template without damage values, as most of these are. Health does not depend on it.
-- 26 of them point to templates for 25-man and heroic mode, which the core loads there. Those were level 1, friendly and without
-- flags: they get the level, expansion, faction, flags, speeds, attack times, gossip, vehicle and detection range of the normal
-- template. The source has no such templates, so their health modifiers and other values stay as they are. None of the templates changed here has a spawn on another map.

UPDATE `creature_template` SET `exp` = 2 WHERE `exp` = 0 AND `entry` IN (
  58036);
UPDATE `creature_template` SET `exp` = 3 WHERE `exp` = 0 AND `entry` IN (
  41378,41379,41442,41570,42166,42178,42179,42180,42186,42649,42764,42767,42768,42800,42802,42803,42844,42856,
  43119,43122,43125,43126,43127,43128,43129,43130,43210,43296,43324,43686,43687,43688,43689,44202,44418,44600,
  44765,45687,45699,45700,45992,45993,46083,46951,46952,47079,47081,47086,47087,47150,47151,47152,47161,47330,
  49813,49817,49821,49825,49826,51089,51506,51551,55265,55308,55312,55416,55476,55544,55689,55870,55891,55971,
  56099,56100,56101,56102,56103,56176,56259,56305,56307,56332,56359,56519,56581,56630,56642,56664,56665,56666,
  56667,56668,56681,56694,56699,56844,57158,57159,57160,57206,57231,57260,57261,57264,57265,57266,57280,57281,
  57287,57288,57289,57328,57333,57334,57348,57377,57378,57379,57380,57382,57384,57386,57387,57388,57398,57443,
  57459,57460,57629,57630,57632,57682,57684,57686,57694,57695,57696,57788,57836,57875,57877,57882,57890,58153);

UPDATE `creature_template` SET `minlevel` = 80, `maxlevel` = 80, `faction_A` = 14, `faction_H` = 14, `unit_flags` = 33554432, `flags_extra` = 2 WHERE `entry` = 43037; -- Flame Breath
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `unit_flags` = 33587264 WHERE `entry` = 43210; -- Execution Sentence
UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `unit_flags` = 33554432 WHERE `entry` = 56332; -- Time Zone Target
UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `unit_flags` = 33554432, `flags_extra` = 128 WHERE `entry` = 56359; -- Hemorrhage Target
UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `unit_flags` = 33554432, `flags_extra` = 128 WHERE `entry` = 56581; -- Crush Target
UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `unit_flags` = 33554432 WHERE `entry` = 57206; -- Pure Waters
UPDATE `creature_template` SET `minlevel` = 80, `maxlevel` = 80, `unit_flags` = 33554688, `flags_extra` = 128 WHERE `entry` = 57238; -- Onslaught Target
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `unit_flags` = 33554432 WHERE `entry` = 57629; -- Halo Jump Parachute
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `unit_flags` = 33554432 WHERE `entry` = 57630; -- Halo Jump Parachute
UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `unit_flags` = 32768 WHERE `entry` = 57684; -- Image of Tyrygosa
UPDATE `creature_template` SET `minlevel` = 88, `maxlevel` = 88, `faction_A` = 16, `faction_H` = 16, `unit_flags` = 33554432, `flags_extra` = 128 WHERE `entry` = 57836; -- Tentacle Toss Stalker
UPDATE `creature_template` SET `faction_A` = 14, `faction_H` = 14, `unit_flags` = 33554944, `flags_extra` = 128 WHERE `entry` = 58115; -- Twilight Assaulter Smoke Screen

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = n.`exp`, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_flags` = n.`unit_flags`,
    d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`, d.`flags_extra` = n.`flags_extra`,
    d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (
  41378,41442,41570,42166,42178,42179,42180,43296,45700,55265,55476,55689,57158,57159,57160,57231,57280,57333,
  57334,57348,57380,57382,57384,57386,57388,57398);
