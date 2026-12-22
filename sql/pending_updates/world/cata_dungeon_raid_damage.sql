-- The creatures of Firelands, Throne of the Four Winds, Baradin Hold, Halls of Origination, Grim Batol, the Stonecore, Lost City
-- of the Tol'vir and Zul'Gurub that hit for nothing get their 5.4.8 melee damage.
-- Without damage values a template takes the core's base damage and attack power of its class and level. Those are 0 at level 86
-- to 88 and a few hundred at 85.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, compared in size with the TrinityCore 4.3.4 world
-- DB (TDB 434.22011). The lists were written by a script from the source's `creature_template` and `creature_difficulty`.
-- 1. The templates the core loads for heroic and 25-man were level 1, friendly and without flags, so those bosses could not be
--    fought. They get level, faction, flags, gossip, speeds, attack times, vehicle, ground/air/water movement (`InhabitType`),
--    immunities and detection range from the normal template.
-- 2. Damage for every creature with an empty template in any mode. Heroic and 25-man take the source's `creature_difficulty` row
--    of their mode; a creature without such templates keeps one value for every mode.
-- Different from the source, where one mode is out of line with the others and with the TDB:
--    Beth'tilac, Lord Rhyolith and Majordomo Staghelm take the 25-man damage in 10-man too, which has 13 to 28% of it there.
--    Lost City of the Tol'vir: heroic is weaker than normal there and takes the normal damage. General Husam has twice the damage
--    of the other two bosses in normal and takes theirs; the TDB gives all three the same modifier.
-- None of the templates changed here has a spawn on another map.

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = n.`exp`, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_flags` = n.`unit_flags`,
    d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`, d.`InhabitType` = n.`InhabitType`,
    d.`HoverHeight` = n.`HoverHeight`, d.`mechanic_immune_mask` = n.`mechanic_immune_mask`, d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (
  39378,39381,39392,39414,39415,39425,39428,39440,39450,39625,39626,39732,39788,39854,39855,39870,39873,39890,
  39909,39954,39956,39962,39984,40033,40106,40166,40167,40177,40251,40252,40268,40270,40272,40273,40290,40291,
  40306,40310,40311,40319,40320,40448,40484,40668,40715,40787,40808,41073,41095,41364,41371,41374,42188,42333,
  42428,42556,42691,42692,42695,42696,42789,42808,42810,42845,43214,43391,43430,43438,43537,43612,43614,43662,
  44577,45122,45467,48139,48140,48141,48143,49219,52363,52558,52571,53094,53095,53096,53115,53116,53119,53120,
  53121,53127,53128,53134,53140,53141,53167,53185,53187,53188,53206,53222,53223,53224,53231,53244,53545,53575,
  53616,53617,53619,53639,53694,53695,53732,53901,54015,54073,54143,54161,55869,56350,56369,56372);

UPDATE `creature_template` SET `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 35 WHERE `entry` IN (
  39294,39381,39392,39414,39440,39626,39854,39873,39909,39956,40033,40166,40251,40252,40272,40306,40310,40448,
  40668,40787,40808,41055,41073,41364,41371,42571,42696,42808,43430,48139,48141,48523,48610,48611,48654,48661,
  48666,48667,48676,48680,48682,48693,48751,48754,48755,48818,48897,48899,49286,49291,49294,49299,49301,49302,
  49303,49304,49307,49309,49660,49663,49667,52054,53094,53095,53096,53134,53206,54150,54151,54152,54538,54992);
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 121.3 WHERE `entry` = 39378; -- Rajh
UPDATE `creature_template` SET `mindmg` = 365, `maxdmg` = 547, `attackpower` = 137, `dmg_multiplier` = 48 WHERE `entry` IN (
  39405,39855,39870,39890,39954,39962,40167,40270,40290,44897,48595,48597,48652,48653,48669,48695,48745,48746,
  48748,48750,49662);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 37.7 WHERE `entry` IN (
  39415,40106,40268,40273,40311,40715,42691,48140,48143,48677,48744,48753,49292,49295,49300,49308,49310,49664,
  49665);
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 102.1 WHERE `entry` IN (
  39425,39587,39732,40319);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 95 WHERE `entry` IN (
  39428,42188,43214,43438);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 36, `dmg_multiplier` = 7 WHERE `entry` IN (
  39443,39450,39984,40538,40566,41374,42428,42556,42695,42845,43662,44261,45467,48348,48350,48509,49219,49220,
  49305,49306,49648,49655,49666,49669,50416,52055,52062,53237,53395,53433,53492,53619,53803,56369,56370,56372,
  56373);
UPDATE `creature_template` SET `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 18 WHERE `entry` IN (
  39612,45342,52331,52332,53115,53116,53119,53120,53127,53128,53141,53167,53185,53209,53222,53223,53224,53244,
  53648,53732,54073,54149,54153,54154,54160,54164,54165,54166,54526,54535,54536,54537,54562,54963,54964,54966,
  54967,56350,57989);
UPDATE `creature_template` SET `mindmg` = 399, `maxdmg` = 598, `attackpower` = 150, `dmg_multiplier` = 121.2 WHERE `entry` IN (
  39625,39788,40177,40484);
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 114.4 WHERE `entry` = 39731; -- Ammunae
UPDATE `creature_template` SET `mindmg` = 415, `maxdmg` = 622, `attackpower` = 156, `dmg_multiplier` = 42.2 WHERE `entry` = 40170; -- Spatial Anomaly
UPDATE `creature_template` SET `mindmg` = 243, `maxdmg` = 365, `attackpower` = 91, `dmg_multiplier` = 72.1 WHERE `entry` = 40291; -- Azureborne Seer
UPDATE `creature_template` SET `mindmg` = 399, `maxdmg` = 598, `attackpower` = 150, `dmg_multiplier` = 46.6 WHERE `entry` = 40320; -- Valiona
UPDATE `creature_template` SET `mindmg` = 375, `maxdmg` = 562, `attackpower` = 141, `dmg_multiplier` = 46.7 WHERE `entry` = 41095; -- Twilight Drake
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 105 WHERE `entry` = 42333; -- High Priestess Azil
UPDATE `creature_template` SET `mindmg` = 516, `maxdmg` = 774, `attackpower` = 193, `dmg_multiplier` = 35 WHERE `entry` IN (
  42692,42810,49647,49661);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 37.6 WHERE `entry` = 42789; -- Stonecore Magmalord
UPDATE `creature_template` SET `mindmg` = 377, `maxdmg` = 565, `attackpower` = 141, `dmg_multiplier` = 47.9 WHERE `entry` IN (
  43391,49653);
UPDATE `creature_template` SET `mindmg` = 365, `maxdmg` = 547, `attackpower` = 137, `dmg_multiplier` = 47.9 WHERE `entry` = 43537; -- Stonecore Earthshaper
UPDATE `creature_template` SET `mindmg` = 643.2, `maxdmg` = 838.8, `attackpower` = 992, `dmg_multiplier` = 102.1 WHERE `entry` IN (
  43612,43614,44577,48932,48951,49043);
UPDATE `creature_template` SET `mindmg` = 435.6, `maxdmg` = 606.1, `attackpower` = 411, `dmg_multiplier` = 48 WHERE `entry` = 44896; -- Pygmy Brute
UPDATE `creature_template` SET `mindmg` = 1007, `maxdmg` = 1354.7, `attackpower` = 1571, `dmg_multiplier` = 35 WHERE `entry` IN (
  45122,49334);
UPDATE `creature_template` SET `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 125 WHERE `entry` IN (
  45870,45871,45872,52498);
UPDATE `creature_template` SET `mindmg` = 986.1, `maxdmg` = 1316.7, `attackpower` = 1549, `dmg_multiplier` = 35 WHERE `entry` = 48092; -- Wind Tunnel
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 125 WHERE `entry` IN (
  48337,48702,48714,48822,48902,49538,49624,49642,49654);
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 125 WHERE `entry` IN (
  48710,48776,48784,49262);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 35 WHERE `entry` = 48801; -- Valiona (1)
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 125 WHERE `entry` = 48815; -- Rajh (1)
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 70 WHERE `entry` IN (
  52148,53980,53981);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 750, `attackpower` = 35, `dmg_multiplier` = 85 WHERE `entry` = 52150; -- Jin'do the Godbreaker
UPDATE `creature_template` SET `mindmg` = 399, `maxdmg` = 598, `attackpower` = 150, `dmg_multiplier` = 70 WHERE `entry` = 52151; -- Bloodlord Mandokir
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 125 WHERE `entry` = 52363; -- Occu'thar
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (
  52558,52559,52560,52561,54229,55869,57270);
UPDATE `creature_template` SET `mindmg` = 455, `maxdmg` = 682, `attackpower` = 171, `dmg_multiplier` = 125 WHERE `entry` IN (
  52571,53856,53857,53858,54015,54016,54017,54018);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 45, `dmg_multiplier` = 75 WHERE `entry` = 52650; -- Shadow of Hakkar
UPDATE `creature_template` SET `mindmg` = 365, `maxdmg` = 547, `attackpower` = 137, `dmg_multiplier` = 24.7 WHERE `entry` IN (
  53121,53639,53777,54965);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 16.9 WHERE `entry` IN (
  53140,53545,53617,53786,53791,53795,53800,53801,53802,53816,53817,53818,53902,53906,53907,53914,54056,54057,
  54059,54143,54196);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 19.4 WHERE `entry` IN (
  53187,54525);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 56, `dmg_multiplier` = 15 WHERE `entry` = 53188; -- Flamewaker Subjugator
UPDATE `creature_template` SET `mindmg` = 399, `maxdmg` = 598, `attackpower` = 150, `dmg_multiplier` = 22.5 WHERE `entry` IN (
  53231,53575);
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 21.9 WHERE `entry` = 53616; -- Kar the Everburning
UPDATE `creature_template` SET `mindmg` = 349, `maxdmg` = 523, `attackpower` = 131, `dmg_multiplier` = 50.2 WHERE `entry` = 53635; -- Cinderweb Drone
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 150, `dmg_multiplier` = 70 WHERE `entry` = 53694; -- Riplimb
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 100, `dmg_multiplier` = 70 WHERE `entry` = 53695; -- Rageface
UPDATE `creature_template` SET `mindmg` = 377, `maxdmg` = 565, `attackpower` = 141, `dmg_multiplier` = 23.9 WHERE `entry` = 53793; -- Harbinger of Flame
UPDATE `creature_template` SET `mindmg` = 415, `maxdmg` = 622, `attackpower` = 156, `dmg_multiplier` = 21.7 WHERE `entry` IN (
  53901,54527);
UPDATE `creature_template` SET `mindmg` = 377, `maxdmg` = 565, `attackpower` = 141, `dmg_multiplier` = 23.8 WHERE `entry` = 53973; -- Harbinger of Flame (1)
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 80 WHERE `entry` IN (
  54075,54076,54077,54078);
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 18.2 WHERE `entry` IN (
  54161,54162);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 16.4 WHERE `entry` = 54461; -- Kar the Everburning (1)
