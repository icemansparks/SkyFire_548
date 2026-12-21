-- Duskhaven (Gilneas): Duskhaven Watchman, Forsaken Invader and Forsaken Footsoldier fight without killing each other.
-- Source: 5.4.8 scripts npc_duskhaven_watchman and npc_forsaken_invader (alexkulya, zone_gilneas.cpp): each attacks the
-- nearest of the other within 15.5 yd (15 here, SmartAI takes whole yards) and takes no damage from it.
-- creature_template_sparring at 100 percent is the second half: only players and their pets hurt them.
-- The footsoldier gets the sparring row only: it aggroes the watchmen on sight, and 5.4.8 does not set its script on the
-- template. Without the row the watchmen, now safe from it, would kill every footsoldier next to them.
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (34511,36211,36236);
INSERT INTO `creature_template_sparring` (`Entry`, `NoNPCDamageBelowHealthPct`) VALUES
(34511, 100),
(36211, 100),
(36236, 100);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (34511,36211);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (34511,36211) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(34511, 0, 0, 0, 1, 0, 100, 0, 2000, 2000, 2000, 5000, 0, 49, 0, 0, 0, 0, 0, 0, 19, 36211, 15, 0, 0, 0, 0, 0, 'Forsaken Invader - Out of Combat - Attack the nearest Duskhaven Watchman within 15 yards'),
(36211, 0, 0, 0, 1, 0, 100, 0, 2000, 2000, 2000, 5000, 0, 49, 0, 0, 0, 0, 0, 0, 19, 34511, 15, 0, 0, 0, 0, 0, 'Duskhaven Watchman - Out of Combat - Attack the nearest Forsaken Invader within 15 yards');
