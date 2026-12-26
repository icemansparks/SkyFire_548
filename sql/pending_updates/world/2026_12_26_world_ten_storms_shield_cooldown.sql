-- Lightning Shield 23552 (The Ten Storms, 8 pieces): a script casts its damage, and a script never reads the
-- Cooldown of spell_proc_event for a player. The row holds nothing else. Without it the aura keeps the cooldown
-- of SpellAuraOptions.dbc, 3.5 seconds.
DELETE FROM `spell_proc_event` WHERE `entry` = 23552;
