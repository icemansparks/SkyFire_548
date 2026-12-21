-- "What We Don't Know..." (9756): Exarch Admetius (17658) renews the blood elf disguise.
-- The disguise (31609) drops when the player leaves Blood Watch, and without it the Captured Sunhawk Agent does
-- not talk. The option, its translations and its two conditions are the 5.4.8 rows of alexkulya/pandaria_5.4.8.
-- That data has no script behind the option, so the SmartAI rows are ours: the player casts 31609 on himself, as
-- the quest accept does through SourceSpellId.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7449 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionType`, `OptionNpcflag`) VALUES
(7449, 0, 0, 'I need the illusion cast upon me again, Admetius.', 1, 1);

DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 7449 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES
(7449, 0, 'deDE', 'Bitte wirkt den Zauber noch einmal auf mich, Admetius.'),
(7449, 0, 'esES', 'Necesito la ilusión proyectada de nuevo sobre mí, Admetius.'),
(7449, 0, 'esMX', 'Necesito la ilusión proyectada de nuevo sobre mí, Admetius.'),
(7449, 0, 'frFR', 'J''ai besoin que vous relanciez cette illusion sur moi, Admetius.'),
(7449, 0, 'koKR', '저를 다시 블러드 엘프로 변하게 해주십시오, 애드미티우스 총독님.'),
(7449, 0, 'ruRU', 'Наведи на меня еще одну иллюзию, Адметиус.'),
(7449, 0, 'zhCN', '我需要你再次帮我施放那个幻像，德门图斯。'),
(7449, 0, 'zhTW', '我需要幻影再次施展在我身上，阿德密特斯。');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 7449 AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 7449, 0, 0, 0, 1, 0, 31609, 0, 0, 1, 0, '', 'Exarch Admetius - Show option without aura 31609'),
(15, 7449, 0, 0, 0, 9, 0, 9756, 0, 0, 0, 0, '', 'Exarch Admetius - Show option while quest 9756 is taken');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 17658 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(17658, 0, 0, 1, 62, 0, 100, 0, 7449, 0, 0, 0, 0, 85, 31609, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Exarch Admetius - On Gossip Option 0 Selected - Invoker Cast ''Exarch''s Enchantment'''),
(17658, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Exarch Admetius - On Gossip Option 0 Selected - Close Gossip');

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 17658;
