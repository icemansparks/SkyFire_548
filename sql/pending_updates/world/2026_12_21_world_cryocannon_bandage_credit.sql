-- Quests 28047 "Freezing the Pipes" and 30892 "Back on Their Feet" gave no credit: their item spells had no script.
-- Script names from the alexkulya 5.4.8 world DB (2026_08_16). The conditions rows are that core's hardcoded target
-- filter for 88452, whose only effect (5.4.8 SpellEffect.dbc) hits TARGET_UNIT_DEST_AREA_ENTRY.
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('spell_thousand_needles_i_scream_cryocannon', 'spell_item_cintron_infused_bandage');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(88452, 'spell_thousand_needles_i_scream_cryocannon'),
(120573, 'spell_item_cintron_infused_bandage');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 88452;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 88452, 0, 0, 31, 0, 3, 47423, 0, 0, 0, 0, '', 'I-Scream Cryocannon - Hits "Freezing the Pipes" Bunny 1'),
(13, 1, 88452, 0, 1, 31, 0, 3, 47424, 0, 0, 0, 0, '', 'I-Scream Cryocannon - Hits "Freezing the Pipes" Bunny 2'),
(13, 1, 88452, 0, 2, 31, 0, 3, 47425, 0, 0, 0, 0, '', 'I-Scream Cryocannon - Hits "Freezing the Pipes" Bunny 3'),
(13, 1, 88452, 0, 3, 31, 0, 3, 47426, 0, 0, 0, 0, '', 'I-Scream Cryocannon - Hits "Freezing the Pipes" Bunny 4');

-- The bunnies hang inside the pipe models, so no caster beside a pipe has line of sight to all of them (64 = ignore it).
DELETE FROM `disables` WHERE `sourceType` = 0 AND `entry` = 88452;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(0, 88452, 64, '', '', 'Ignore LOS for I-Scream Cryocannon - quest 28047 bunnies sit inside the pipes');

-- The Blackguard's CREATURE_TYPEFLAGS_AID_PLAYERS (4096 in the 5.4.8 template, VerifiedBuild 18414) sat in
-- type_flags2, so a player could not assist him and the bandage was refused with "bad targets".
UPDATE `creature_template` SET `type_flags` = `type_flags` | 4096, `type_flags2` = `type_flags2` & ~4096 WHERE `entry` = 61692;
