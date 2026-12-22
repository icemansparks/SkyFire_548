-- Creatures of Blackwing Descent, the Bastion of Twilight and Dragon Soul get their 5.4.8 melee damage, movement type, trigger
-- flag and crowd control immunity. Most had no damage values. At level 86 to 88, the bosses among them, the core's own base damage
-- and attack power for such a template are 0, so their swings landed for nothing; at level 85 they hit for the class base values.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, the boss damage compared in size with the
-- TrinityCore 4.3.4 world DB (TDB 434.22011).
-- The templates the core loads for 25-man and heroic take their damage from the source's `creature_difficulty`, which holds one
-- row per raid size; movement type and immunity are those of the normal template. A creature without such templates keeps one
-- damage value for every size.
-- Different from the source: 57158, 57159, 57160, 57280, 57333, 57382, 57384, 57386, 57387 and 57388 take its 25-man damage in
-- 10-man too. Its 10-man multipliers for these trash creatures are 9 to 13.5 times the 25-man ones.
-- None of the templates changed here has a spawn on another map.

UPDATE `creature_template` SET `mindmg` = 350, `maxdmg` = 450, `attackpower` = 154, `dmg_multiplier` = 105 WHERE `entry` = 41378; -- Maloriak
UPDATE `creature_template` SET `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 125 WHERE `entry` = 41379; -- Lord Victor Nefarius
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 105.1 WHERE `entry` = 41442; -- Atramedes
UPDATE `creature_template` SET `mindmg` = 685, `maxdmg` = 1027, `attackpower` = 257, `dmg_multiplier` = 100 WHERE `entry` = 41570; -- Magmaw
UPDATE `creature_template` SET `mindmg` = 331, `maxdmg` = 497, `attackpower` = 124, `dmg_multiplier` = 125 WHERE `entry` IN (
  42166,42178,42179,42180);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 55, `dmg_multiplier` = 95 WHERE `entry` = 42186; -- Omnotron
UPDATE `creature_template` SET `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 35 WHERE `entry` IN (
  42649,42764,42767,42768,42800,42802,42803,45261,46083,46951,47086,47087,47161,49864);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 36, `dmg_multiplier` = 7 WHERE `entry` IN (
  42844,44202,44418,51551,55544,56176,56259,56307,56519,56642,56681,56699,57260,57261,57265,57328,57377,57378,
  57379,57443,57459,57788,57882,58153);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 37.7 WHERE `entry` IN (
  43119,43122,43125,43126,43127,43128,43129,43130,45264,45266,45267,46952,47081,47150,47151,47152);
UPDATE `creature_template` SET `mindmg` = 1096, `maxdmg` = 1465, `attackpower` = 411, `dmg_multiplier` = 100 WHERE `entry` = 43296; -- Chimaeron
UPDATE `creature_template` SET `mindmg` = 382, `maxdmg` = 574, `attackpower` = 143, `dmg_multiplier` = 125 WHERE `entry` IN (
  43324,43686,43687,43688,43689);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 154, `dmg_multiplier` = 97 WHERE `entry` = 44600; -- Halfus Wyrmbreaker
UPDATE `creature_template` SET `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 18 WHERE `entry` IN (
  44765,55476,55870,55891,57264,57481);
UPDATE `creature_template` SET `mindmg` = 516, `maxdmg` = 774, `attackpower` = 193, `dmg_multiplier` = 125 WHERE `entry` = 45213; -- Sinestra
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 35 WHERE `entry` IN (
  45265,45687);
UPDATE `creature_template` SET `mindmg` = 388, `maxdmg` = 583, `attackpower` = 146, `dmg_multiplier` = 47.9 WHERE `entry` IN (
  45699,45700,50201);
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 125 WHERE `entry` IN (
  45992,45993);
UPDATE `creature_template` SET `mindmg` = 250, `maxdmg` = 375, `attackpower` = 94, `dmg_multiplier` = 70 WHERE `entry` = 47079; -- Lava Scarab
UPDATE `creature_template` SET `mindmg` = 1096, `maxdmg` = 1465, `attackpower` = 205, `dmg_multiplier` = 100 WHERE `entry` IN (
  47774,47775,47776);
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 125 WHERE `entry` IN (
  49047,49048,49049);
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 97.8 WHERE `entry` IN (
  49050,49051,49052,49053,49054,49055,49056,49057,49058);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 78.8 WHERE `entry` = 49583; -- Atramedes (1)
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (
  49584,49585,51101,51102,51103);
UPDATE `creature_template` SET `mindmg` = 399, `maxdmg` = 598, `attackpower` = 150, `dmg_multiplier` = 46.7 WHERE `entry` = 49813; -- Evolved Drakonaar
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 37.6 WHERE `entry` IN (
  49817,49821,49825,49826);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 105 WHERE `entry` = 49974; -- Maloriak (1)
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 135 WHERE `entry` IN (
  49980,49986,55308);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 191, `dmg_multiplier` = 135 WHERE `entry` IN (
  55265,55689,57409,57462);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 137, `dmg_multiplier` = 135 WHERE `entry` = 55312; -- Yor'sahj the Unsleeping
UPDATE `creature_template` SET `mindmg` = 375, `maxdmg` = 562, `attackpower` = 141, `dmg_multiplier` = 24 WHERE `entry` IN (
  55416,57875);
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 56, `dmg_multiplier` = 15 WHERE `entry` IN (
  55971,56102,57877,57890);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 16.4 WHERE `entry` IN (
  56099,56100,56101,57460,57686,57694,57695,57696);
UPDATE `creature_template` SET `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 17.6 WHERE `entry` IN (
  56103,56667);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 16.9 WHERE `entry` IN (
  56249,56250,56251,56252,56305,57231,57281,57295,57334,57348,57380,57398,57468,57469,57471,57472,57632,57682,
  57684);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 19.4 WHERE `entry` IN (
  56630,56664,56665,56666,57287,57288,57289);
UPDATE `creature_template` SET `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 17.7 WHERE `entry` IN (
  56668,57266);
UPDATE `creature_template` SET `mindmg` = 425, `maxdmg` = 637, `attackpower` = 159, `dmg_multiplier` = 21.2 WHERE `entry` = 56694; -- The Dragon Soul
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 21.9 WHERE `entry` = 56844; -- Tail Tentacle
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 58.2 WHERE `entry` IN (
  57158,57160,57292,57294);
UPDATE `creature_template` SET `mindmg` = 415, `maxdmg` = 622, `attackpower` = 156, `dmg_multiplier` = 65.1 WHERE `entry` IN (
  57159,57293);
UPDATE `creature_template` SET `mindmg` = 388, `maxdmg` = 583, `attackpower` = 146, `dmg_multiplier` = 69.3 WHERE `entry` IN (
  57280,57296);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 50.7 WHERE `entry` IN (
  57333,57382,57384,57386,57387,57388,57425,57426,57427,57428,57430);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 191, `dmg_multiplier` = 155 WHERE `entry` IN (
  57771,57772,57955,57956);
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 1 WHERE `entry` IN (
  57852,57920);
UPDATE `creature_template` SET `mindmg` = 260, `maxdmg` = 390, `attackpower` = 97, `dmg_multiplier` = 1 WHERE `entry` = 58036; -- Demestrasz

UPDATE `creature_template` SET `InhabitType` = 4 WHERE `entry` IN (
  27674,42186,51089,56249,56250,56251,56252);
UPDATE `creature_template` SET `InhabitType` = 7 WHERE `entry` IN (
  42764,42767,42768,45993,55971,56099,56100,56101,56102,56103,56630,56664,56665,56666,56667,56668);
UPDATE `creature_template` SET `InhabitType` = 1 WHERE `entry` IN (
  55265,57409,57771,57772);
UPDATE `creature_template` SET `InhabitType` = 5 WHERE `entry` IN (
  55544,57328,57377,57378,57379,57443,57882);

UPDATE `creature_template` SET `flags_extra` = 128 WHERE `entry` IN (
  27674,51089,51551,55544,56126,56176,57281,57852,57920,58287);
UPDATE `creature_template` SET `flags_extra` = 129 WHERE `entry` = 42186; -- Omnotron

UPDATE `creature_template` SET `mechanic_immune_mask` = 617299967 WHERE `entry` IN (
  41378,41379,41442,41570,43324,43686,43687,43688,43689,44600,45213,45687,45699,45700,45992,45993,49583,49584,
  49585,49974,49980,49986,50201,51101,51102,51103,55416,55971,56099,56100,56101,56102,56103,56249,56250,56251,
  56252,56305,56667,56668,56694,56844,57158,57159,57160,57231,57266,57280,57281,57292,57293,57294,57295,57296,
  57333,57334,57348,57380,57382,57384,57386,57387,57388,57398,57425,57426,57427,57428,57430,57468,57469,57471,
  57472,57632,57682,57684,57686,57694,57695,57696,57836,57875,57877,57890);
UPDATE `creature_template` SET `mechanic_immune_mask` = 617316351 WHERE `entry` IN (
  42166,42178,42179,42180,49047,49048,49049,49050,49051,49052,49053,49054,49055,49056,49057,49058);
UPDATE `creature_template` SET `mechanic_immune_mask` = 629882719 WHERE `entry` IN (
  42764,42767,42768,43119,43122,43125,43126,43127,43128,43129,43130);
UPDATE `creature_template` SET `mechanic_immune_mask` = 16384 WHERE `entry` IN (
  42800,44418,57460);
UPDATE `creature_template` SET `mechanic_immune_mask` = 650854399 WHERE `entry` IN (
  43296,47774,47775,47776);
UPDATE `creature_template` SET `mechanic_immune_mask` = 613031388 WHERE `entry` IN (
  45261,45264,45265,45266,45267,46952,47081,47086,47087,47150,47151,47161,49813,49817,49821,49825,49826);
UPDATE `creature_template` SET `mechanic_immune_mask` = 617298815 WHERE `entry` IN (
  55265,55308,55312,55689,57409,57462,57771,57772,57955,57956);
