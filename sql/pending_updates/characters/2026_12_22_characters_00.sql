-- When a seasonal quest was rewarded, so an event start only clears rewards from before the running season.
ALTER TABLE `character_queststatus_seasonal` ADD COLUMN `completedTime` bigint NOT NULL DEFAULT '0' COMMENT 'Unix time of the reward' AFTER `event`;
-- Rewards already on record keep their lock for the running season.
UPDATE `character_queststatus_seasonal` SET `completedTime` = UNIX_TIMESTAMP() WHERE `completedTime` = 0;
