-- Halls of Lightning: the Titanium statues in the hall before Loken wake up and fight.
-- The area triggers 5082, 5083 and 5084 wake three or four of them each, once per instance.
DELETE FROM `areatrigger_scripts` WHERE `entry` IN (5082, 5083, 5084);
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES
(5082, 'at_hall_of_watchers'),
(5083, 'at_hall_of_watchers'),
(5084, 'at_hall_of_watchers');

-- The core casts the addon auras again on every evade, so a woken statue would freeze. The pose 16245 moves to the
-- SmartAI, which casts it at the spawn and at a respawn: a respawned statue is a statue again.
UPDATE `creature_template_addon` SET `auras` = '52898' WHERE `entry` IN (28961, 30980); -- Spell Damping
UPDATE `creature_template_addon` SET `auras` = '52881' WHERE `entry` IN (28965, 30982); -- Counterattack

-- Spells and timers of the fight. The Frightening Shout is a triggered cast, the only kind a dead caster has.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (28961, 28965) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(28961, 0, 0, 1, 11, 0, 100, 0, 0, 0, 0, 0, 11, 16245, 2, 1, 'Titanium Siegebreaker - On Respawn - Cast Freeze Anim'),
(28961, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 18, 33555200, 0, 1, 'Titanium Siegebreaker - Linked - Set Flags Immune to Players and NPCs, Not Selectable'),
(28961, 0, 2, 0, 0, 0, 100, 4, 12000, 12000, 15000, 15000, 11, 52891, 0, 1, 'Titanium Siegebreaker - In Combat - Cast Blade Turning (Normal)'),
(28961, 0, 3, 0, 0, 0, 100, 8, 12000, 12000, 15000, 15000, 11, 59173, 0, 1, 'Titanium Siegebreaker - In Combat - Cast Blade Turning (Heroic)'),
(28961, 0, 4, 0, 0, 0, 100, 0, 8000, 10000, 10000, 12000, 11, 52890, 0, 2, 'Titanium Siegebreaker - In Combat - Cast Penetrating Strike'),
(28961, 0, 5, 0, 0, 0, 100, 0, 20000, 25000, 23000, 27000, 11, 23600, 0, 1, 'Titanium Siegebreaker - In Combat - Cast Piercing Howl'),
(28961, 0, 6, 0, 6, 0, 100, 4, 0, 0, 0, 0, 11, 19134, 2, 7, 'Titanium Siegebreaker - On Death - Cast Frightening Shout (Normal)'),
(28961, 0, 7, 0, 6, 0, 100, 8, 0, 0, 0, 0, 11, 29544, 2, 7, 'Titanium Siegebreaker - On Death - Cast Frightening Shout (Heroic)'),
(28965, 0, 0, 1, 11, 0, 100, 0, 0, 0, 0, 0, 11, 16245, 2, 1, 'Titanium Thunderer - On Respawn - Cast Freeze Anim'),
(28965, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 18, 33555200, 0, 1, 'Titanium Thunderer - Linked - Set Flags Immune to Players and NPCs, Not Selectable'),
(28965, 0, 2, 0, 0, 0, 100, 4, 15000, 15000, 15000, 15000, 11, 52879, 0, 1, 'Titanium Thunderer - In Combat - Cast Deflection (Normal)'),
(28965, 0, 3, 0, 0, 0, 100, 8, 15000, 15000, 15000, 15000, 11, 59181, 0, 1, 'Titanium Thunderer - In Combat - Cast Deflection (Heroic)'),
(28965, 0, 4, 0, 0, 0, 100, 4, 9000, 12000, 9000, 12000, 11, 52885, 0, 5, 'Titanium Thunderer - In Combat - Cast Deadly Throw (Normal)'),
(28965, 0, 5, 0, 0, 0, 100, 8, 9000, 12000, 9000, 12000, 11, 59180, 0, 5, 'Titanium Thunderer - In Combat - Cast Deadly Throw (Heroic)'),
(28965, 0, 6, 0, 0, 0, 100, 4, 20000, 25000, 20000, 25000, 11, 52904, 0, 5, 'Titanium Thunderer - In Combat - Cast Throw (Normal)'),
(28965, 0, 7, 0, 0, 0, 100, 8, 20000, 25000, 20000, 25000, 11, 59179, 0, 5, 'Titanium Thunderer - In Combat - Cast Throw (Heroic)');

-- Counterattack follows a parry (spell text); without a row every hit taken triggers it. The 12 seconds are those of the 5.4.8
-- SpellAuraOptions, but the core reads the cooldown of a proc for players only.
DELETE FROM `spell_proc_event` WHERE `entry` = 52881;
INSERT INTO `spell_proc_event` (`entry`, `procEx`, `Cooldown`) VALUES
(52881, 32, 12);
-- Sources: the Halls of Lightning script of alexkulya/pandaria_5.4.8 (triggers, groups, spells, timers);
-- AzerothCore for the pose in the SmartAI and the proc auras.
