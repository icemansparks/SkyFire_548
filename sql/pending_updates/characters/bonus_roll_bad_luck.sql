-- Bad-luck bonus of the bonus roll: percentage points added to the character's next roll, on any boss.
-- Name and columns follow alexkulya's 5.4.8 table. A character without a row has no bonus.
CREATE TABLE IF NOT EXISTS `character_bonus_roll` (
  `guid` int unsigned NOT NULL,
  `bonus_chance` float NOT NULL,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
