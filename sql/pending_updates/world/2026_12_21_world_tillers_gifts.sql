-- Dark Soil (gameobject 210565) drops the five Tillers gifts, and the 45 gift quests ask for them.
-- Source: 5.4.8 world DB (alexkulya): gameobject_loot_template 41367, reference_loot_template 79264, quest_objective
-- and quest_template.SpecialFlags. The world DB had neither the drop nor the objectives, so a gift quest was rewarded
-- without a gift, and only once.
-- The gifts: 79264 Ruby Shard, 79265 Blue Feather, 79266 Jade Cat, 79267 Lovely Apple, 79268 Marsh Lily.
DELETE FROM `reference_loot_template` WHERE `entry` = 79264;
INSERT INTO `reference_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(79264,79264,0,1,1,1,1),
(79264,79265,0,1,1,1,1),
(79264,79266,0,1,1,1,1),
(79264,79267,0,1,1,1,1),
(79264,79268,0,1,1,1,1);
DELETE FROM `gameobject_loot_template` WHERE `entry` = 41367 AND `item` = 79264;
INSERT INTO `gameobject_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(41367,79264,100,1,0,-79264,1);
-- One gift per hand-in.
DELETE FROM `quest_objective` WHERE `id` IN (
    251711, 251712, 251713, 251714, 251716, 252029, 252030, 252031, 252051, 252428, 252429, 252448,
    252478, 252516, 252532, 252546, 252554, 252571, 252578, 252585, 252586, 252587, 252593, 252599,
    252601, 252603, 252611, 252617, 252627, 252642, 252643, 252648, 252675, 252682, 252691, 252692,
    252702, 252703, 252704, 252709, 252735, 252740, 252752, 263785, 269438);
INSERT INTO `quest_objective` (`questId`,`id`,`index`,`type`,`objectId`,`amount`,`flags`,`description`) VALUES
(30160,263785,0,1,79264,1,0,'') /* A Ruby Shard for Ella */,
(30189,251716,0,1,79267,1,0,'') /* A Lovely Apple for Ella */,
(30379,252029,0,1,79264,1,0,'') /* A Ruby Shard for Gina */,
(30380,252030,0,1,79267,1,0,'') /* A Lovely Apple for Gina */,
(30381,252031,0,1,79266,1,0,'') /* A Jade Cat for Ella */,
(30382,269438,0,1,79265,1,0,'') /* A Blue Feather for Ella */,
(30383,252051,0,1,79268,1,0,'') /* A Marsh Lily for Ella */,
(30387,251712,0,1,79266,1,0,'') /* A Jade Cat for Gina */,
(30388,251713,0,1,79265,1,0,'') /* A Blue Feather for Gina */,
(30389,251714,0,1,79268,1,0,'') /* A Marsh Lily for Gina */,
(30391,251711,0,1,79264,1,0,'') /* A Ruby Shard for Old Hillpaw */,
(30392,252448,0,1,79267,1,0,'') /* A Lovely Apple for Old Hillpaw */,
(30393,252428,0,1,79266,1,0,'') /* A Jade Cat for Old Hillpaw */,
(30394,252429,0,1,79265,1,0,'') /* A Blue Feather for Old Hillpaw */,
(30395,252478,0,1,79268,1,0,'') /* A Marsh Lily for Old Hillpaw */,
(30397,252532,0,1,79264,1,0,'') /* A Ruby Shard for Chee Chee */,
(30398,252516,0,1,79267,1,0,'') /* A Lovely Apple for Chee Chee */,
(30399,252571,0,1,79266,1,0,'') /* A Jade Cat for Chee Chee */,
(30400,252554,0,1,79265,1,0,'') /* A Blue Feather for Chee Chee */,
(30401,252578,0,1,79268,1,0,'') /* A Marsh Lily for Chee Chee */,
(30403,252546,0,1,79264,1,0,'') /* A Ruby Shard for Sho */,
(30404,252599,0,1,79267,1,0,'') /* A Lovely Apple for Sho */,
(30405,252603,0,1,79266,1,0,'') /* A Jade Cat for Sho */,
(30406,252627,0,1,79265,1,0,'') /* A Blue Feather for Sho */,
(30407,252585,0,1,79268,1,0,'') /* A Marsh Lily for Sho */,
(30409,252617,0,1,79264,1,0,'') /* A Ruby Shard for Haohan */,
(30410,252586,0,1,79267,1,0,'') /* A Lovely Apple for Haohan */,
(30411,252587,0,1,79266,1,0,'') /* A Jade Cat for Haohan */,
(30412,252593,0,1,79265,1,0,'') /* A Blue Feather for Haohan */,
(30413,252601,0,1,79268,1,0,'') /* A Marsh Lily for Haohan */,
(30416,252611,0,1,79264,1,0,'') /* A Ruby Shard for Farmer Fung */,
(30417,252648,0,1,79267,1,0,'') /* A Lovely Apple for Farmer Fung */,
(30418,252642,0,1,79266,1,0,'') /* A Jade Cat for Farmer Fung */,
(30419,252643,0,1,79265,1,0,'') /* A Blue Feather for Farmer Fung */,
(30420,252709,0,1,79268,1,0,'') /* A Marsh Lily for Farmer Fung */,
(30422,252682,0,1,79264,1,0,'') /* A Ruby Shard for Fish */,
(30423,252691,0,1,79267,1,0,'') /* A Lovely Apple for Fish */,
(30424,252692,0,1,79266,1,0,'') /* A Jade Cat for Fish */,
(30425,252702,0,1,79265,1,0,'') /* A Blue Feather for Fish */,
(30426,252675,0,1,79268,1,0,'') /* A Marsh Lily for Fish */,
(30428,252703,0,1,79264,1,0,'') /* A Ruby Shard for Tina */,
(30429,252704,0,1,79267,1,0,'') /* A Lovely Apple for Tina */,
(30430,252735,0,1,79266,1,0,'') /* A Jade Cat for Tina */,
(30431,252740,0,1,79265,1,0,'') /* A Blue Feather for Tina */,
(30432,252752,0,1,79268,1,0,'') /* A Marsh Lily for Tina */;
-- Repeatable (1), as in 5.4.8.
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 1 WHERE `Id` IN (
    30160, 30189, 30379, 30380, 30381, 30382, 30383, 30387, 30388, 30389, 30391, 30392,
    30393, 30394, 30395, 30397, 30398, 30399, 30400, 30401, 30403, 30404, 30405, 30406,
    30407, 30409, 30410, 30411, 30412, 30413, 30416, 30417, 30418, 30419, 30420, 30422,
    30423, 30424, 30425, 30426, 30428, 30429, 30430, 30431, 30432);
