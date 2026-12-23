-- Alysrazor can be fought: Majordomo Staghelm plays the scene that summons her, and players can select and attack her.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16 (unit_flags 32832). Ported data.
UPDATE `creature_template` SET `ScriptName` = 'boss_alysrazor' WHERE `entry` = 52530;
UPDATE `creature_template` SET `ScriptName` = 'npc_firelands_majordomo_staghelm_event' WHERE `entry` = 54015;

-- Alysrazor in all modes: without UNIT_FLAG_NOT_SELECTABLE (0x02000000) and UNIT_FLAG_IMMUNE_TO_PC (0x100)
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~(0x02000000 | 0x100) WHERE `entry` IN (52530, 54044, 54045, 54046);
