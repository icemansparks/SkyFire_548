-- SmartScript::FillScript tests event_flags against 1 << DifficultyID, as 5.4.8 does: 2 is a normal dungeon,
-- 4 heroic, 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes. Most rows already use these numbers; the
-- exceptions below get them here. Only flags change, so no script block is rewritten.

-- Written for the old check (4 normal, 8 heroic): one Deadmines creature
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 2 WHERE `source_type` = 0 AND (`event_flags` & 126) = 4 AND `entryorguid` IN (
    1732);

-- The same for scripts that also hold heroic rows: Deadmines and Utgarde Keep, one value per row.
UPDATE `smart_scripts` SET `event_flags` = 2 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,4), (23956,17),
    (24078,0),
    (24082,4), (24082,17), (24082,19),
    (24849,4), (24849,17), (24849,19),
    (47404,0), (47404,3),
    (48278,3), (48278,4), (48278,5), (48278,6), (48278,7));
UPDATE `smart_scripts` SET `event_flags` = 3 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,2),
    (24082,2),
    (24849,2),
    (48278,0), (48278,1), (48278,2), (48278,8), (48278,9), (48278,10),
    (48522,0));
UPDATE `smart_scripts` SET `event_flags` = 4 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,8), (23956,18),
    (24078,1),
    (24082,8), (24082,18), (24082,20),
    (24849,8), (24849,18), (24849,20),
    (47404,2), (47404,4),
    (48278,15), (48278,16), (48278,17), (48278,18), (48278,19),
    (48521,13));
UPDATE `smart_scripts` SET `event_flags` = 5 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,6),
    (24082,6),
    (24849,6),
    (48278,12), (48278,13), (48278,14), (48278,20), (48278,21), (48278,22),
    (48418,13));
UPDATE `smart_scripts` SET `event_flags` = 6 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,19),
    (24078,4),
    (28410,0), (28410,1), (28410,2));
UPDATE `smart_scripts` SET `event_flags` = 7 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN (
    (23956,0), (23956,10), (23956,12), (23956,15), (23956,20),
    (24078,2),
    (24082,0), (24082,10), (24082,12), (24082,15), (24082,21),
    (24849,0), (24849,10), (24849,12), (24849,15), (24849,21),
    (47404,1));

-- Raid rows with the WotLK numbers (2 10-man, 4 25-man, 6 both, 30 all). The values match the alexkulya 5.4.8
-- rows; where that database kept the old number, the same rule applies. Creatures a boss or a script summons have
-- no spawn row and are listed too.
--
-- 40-man raids (Molten Core, Blackwing Lair, Ahn'Qiraj) have no difficulty bit and only one size: no limit.
-- 9098 also stands in Blackrock Spire, where its rows lose the normal-only limit too.
UPDATE `smart_scripts` SET `event_flags` = `event_flags` & ~126 WHERE `source_type` = 0 AND (`event_flags` & 126) = 2 AND `entryorguid` IN (
    9098,11658,11659,11661,11663,11664,11666,11667,11668,12119,12457,12459,12460,12461,12463,12464,
    12465,12467,12468,12557,13996,14261,14262,14263,14264,14265,15229,15230,15236,15240,15246,15247,
    15249,15250,15262,15538,15630);

-- 10-man raids, and the 10-man rows of raids in two sizes
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 8 WHERE `source_type` = 0 AND (`event_flags` & 126) = 2 AND `entryorguid` IN (
    15324,15333,15385,15386,15387,15388,15389,15390,15391,15392,15547,15548,15551,15974,15975,15976,
    15979,15980,15981,16017,16018,16020,16021,16022,16029,16034,16037,16145,16146,16163,16164,16167,
    16168,16170,16171,16173,16174,16175,16176,16177,16178,16215,16236,16297,16385,16407,16410,16411,
    16415,16425,16427,16429,16459,16471,16472,16473,16488,16489,16491,16492,16504,16525,16526,16529,
    16530,16540,16545,16573,16595,16983,17055,17067,17283,30071,30085);

-- 25-man raids
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 16 WHERE `source_type` = 0 AND (`event_flags` & 126) = 2 AND `entryorguid` IN (
    17919,17920,17922,17928,17932,17933,17935,17936,18829,19389,20031,20032,20033,20034,20035,20036,
    20037,20038,20039,20041,20042,20043,20046,20047,20048,20049,20050,20052,21220,21221,21224,21225,
    21226,21227,21228,21229,21230,21231,21232,21246,21251,21263,21298,21299,21301,21339,21350,21863,
    21920,22091,22104,22119,22120,22238,22250,22486,22845,22846,22853,22855,22869,22873,22874,22875,
    22876,22877,22878,22879,22880,22881,22882,22883,22884,22885,22939,22945,22954,22955,22956,22957,
    22959,22960,22962,22963,22964,23018,23030,23047,23223,23235,23236,23330,23337,23339,23394,23397,
    23400,23402,23403,25363,25367,25368,25369,25370,25371,25373,25483,25485,25486,25506,25508,25509,
    25592,25593,25595,25597,25599,25798,25799,25824,25837,25851,25867);

-- 25-man rows of raids in two sizes
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 16 WHERE `source_type` = 0 AND (`event_flags` & 126) = 4 AND `entryorguid` IN (
    15974,15975,15976,15979,15980,15981,16017,16018,16020,16021,16022,16029,16034,16037,16145,16146,
    16163,16164,16167,16168,16215,16236,16297,16385,16427,16429,16573,16983,17055,30071,30085);

-- 10 and 25-man rows
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 24 WHERE `source_type` = 0 AND (`event_flags` & 126) = 6 AND `entryorguid` IN (
    12129,15975,16017,16021,16024,16025,16029,16036,16067,16142,16145,16146,16154,16156,16163,16164,
    16165,16193,16194,16215,16216,16290,16375,16441,16453,16505,16573,16803,16983,16984,30071,30083,
    30085,36561);

-- Icecrown Citadel: all four modes
UPDATE `smart_scripts` SET `event_flags` = (`event_flags` & ~126) | 120 WHERE `source_type` = 0 AND (`event_flags` & 126) = 30 AND `entryorguid` IN (
    36724,36725,36807,37012);

-- Gameobject 194555 in Ulduar, the same WotLK numbers
UPDATE `smart_scripts` SET `event_flags` = 9 WHERE `source_type` = 1 AND `entryorguid` = 194555 AND `id` = 0 AND `event_flags` = 3;
UPDATE `smart_scripts` SET `event_flags` = 17 WHERE `source_type` = 1 AND `entryorguid` = 194555 AND `id` = 1 AND `event_flags` = 5;

-- Blood Guard Porung stands in the Shattered Halls on heroic only (5.4.8), his script is heroic-only too
UPDATE `creature` SET `spawnMask` = 4 WHERE `id` = 20923 AND `map` = 540;

-- Disturbed Glacial Revenant spawns in the Pit of Saron on both difficulties (5.4.8). His only row is heroic.
UPDATE `creature` SET `spawnMask` = 6 WHERE `id` = 36874 AND `map` = 658;
