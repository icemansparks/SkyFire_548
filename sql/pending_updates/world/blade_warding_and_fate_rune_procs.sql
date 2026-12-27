-- Procs whose trigger spell the client data leaves empty: Blade Warding and two Fate Runes.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (7434, 50781, 64440, 64442);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(7434, 'spell_item_fate_rune_of_unsurpassed_vigor'),
(50781, 'spell_item_fate_rune_of_primal_energy'),
(64440, 'spell_gen_blade_warding'),
(64442, 'spell_gen_blade_warding_damage');

-- A player's table cooldown is handed to the core's proc handlers, a script gets none. At 0 the aura keeps the
-- client's own cooldown of 6 seconds.
UPDATE `spell_proc_event` SET `Cooldown` = 0 WHERE `entry` = 50781;
