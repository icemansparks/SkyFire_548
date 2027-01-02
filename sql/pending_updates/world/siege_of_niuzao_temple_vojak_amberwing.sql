-- Siege of Niuzao Temple (map 1011): the Sik'thik Amberwing of the Commander Vo'jak event.
-- Ported from alexkulya/pandaria_5.4.8 release 2026_08_16.

-- SFDB holds a Shadowy Apparition under this entry; its German name is the Amberwing's, and nothing spawns or summons it.
UPDATE `creature_template` SET `name`='Sik\'thik Amberwing',`modelid1`=43955,`modelid2`=0,`exp`=3,`faction_A`=14,`faction_H`=14,`speed_run`=1.14286,`unit_flags`=0,`unit_flags2`=0,`dynamicflags`=0,`npc_rank`=1,`type`=7,`type_flags`=0,`InhabitType`=4,`Health_mod`=13.5,`movementId`=174,`ScriptName`='npc_sikthik_amberwing' WHERE `entry`=61699;

DELETE FROM `spell_script_names` WHERE `spell_id` IN (120200,121982);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(120200,'spell_amberwing_bombard'),
(121982,'spell_vojak_unstable_blast');
