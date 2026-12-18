-- NPC sparring (TrinityCore creature_template_sparring): other NPCs cannot damage an entry below this health percent
CREATE TABLE IF NOT EXISTS `creature_template_sparring` (
  `Entry` int unsigned NOT NULL,
  `NoNPCDamageBelowHealthPct` float NOT NULL,
  PRIMARY KEY (`Entry`,`NoNPCDamageBelowHealthPct`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Camp Narache: Fledgling Brave and Bristleback Invader spar instead of killing each other
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (36942,36943);
INSERT INTO `creature_template_sparring` (`Entry`, `NoNPCDamageBelowHealthPct`) VALUES
(36942, 85),
(36943, 85);

-- Combat spells from the 5.4.8 world DB (alexkulya); attack rows unchanged
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (36942,36943) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(36942, 0, 0, 0, 0, 0, 100, 0, 8000, 10000, 9000, 11000, 0, 11, 81502, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Fledgling Brave - In Combat - Cast Cleave'),
(36942, 0, 1, 0, 0, 0, 100, 0, 13000, 15000, 14000, 16000, 0, 11, 81500, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Fledgling Brave - In Combat - Cast War Stomp'),
(36942, 0, 3, 0, 1, 0, 100, 0, 1000, 1000, 5000, 5000, 0, 49, 0, 0, 0, 0, 0, 0, 19, 36943, 10, 0, 0, 0, 0, 0, 'Fledgling Brave - Out of combat - Attack the nearest Bristleback Invader within 10 yards'),
(36943, 0, 0, 0, 0, 0, 100, 0, 8000, 10000, 28000, 30000, 0, 11, 11977, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Bristleback Invader - In Combat - Cast Rend'),
(36943, 0, 2, 0, 1, 0, 100, 0, 1000, 1000, 5000, 5000, 0, 49, 0, 0, 0, 0, 0, 0, 19, 36942, 10, 0, 0, 0, 0, 0, 'Bristleback Invader - Out of combat - Attack the nearest Fledgling Brave within 10 yards');
