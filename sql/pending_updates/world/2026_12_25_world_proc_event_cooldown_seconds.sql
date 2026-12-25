-- spell_proc_event.Cooldown is in seconds; these five rows held milliseconds.
UPDATE `spell_proc_event` SET `Cooldown` = 30 WHERE `entry` = 37173 AND `Cooldown` = 30000;
UPDATE `spell_proc_event` SET `Cooldown` = 60 WHERE `entry` = 37189 AND `Cooldown` = 60000;
UPDATE `spell_proc_event` SET `Cooldown` = 6 WHERE `entry` = 46832 AND `Cooldown` = 6000;
UPDATE `spell_proc_event` SET `Cooldown` = 10 WHERE `entry` = 56343 AND `Cooldown` = 10000;
UPDATE `spell_proc_event` SET `Cooldown` = 45 WHERE `entry` = 67115 AND `Cooldown` = 45000;
