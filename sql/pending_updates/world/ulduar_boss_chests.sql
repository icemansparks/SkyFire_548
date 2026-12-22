-- The boss chests of Ulduar tell the instance when they are opened, so a reloaded instance
-- shows an unopened chest again and never an opened one.
UPDATE `gameobject_template` SET `ScriptName` = 'go_ulduar_boss_chest' WHERE `entry` IN (
195046, 195047, -- Cache of Living Stone (Kologarn)
194307, 194308, -- Cache of Winter (Hodir)
194200, 194201, -- Rare Cache of Winter (Hodir)
194312, 194314, -- Cache of Storms (Thorim)
194821, 194822  -- Gift of the Observer (Algalon)
);
