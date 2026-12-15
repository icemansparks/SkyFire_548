-- Chronos (14833, Darkmoon Island): drop the six pre-4.3 ticket turn-ins nothing starts: 7881 Carnival
-- Boots, 7882 Carnival Jerkins, 7883 The World's Largest Gnome!, 7884 Crocolisk Boy and the Bearded
-- Murloc, 7885 Armor Kits, 7941 More Armor Kits. They are repeatable and auto-complete, so every
-- character from level 1 sees a blue quest marker on him and gets an empty quest menu: the marker counts
-- ender quests the character could take, the menu lists ender quests only from the quest log.
-- Source: TDB 434.22011 creature_questender (post-revamp Faire) has Chronos end only 29512, 29514,
-- 29516 and 29519, and no quest relation for the six. His four profession quests stay.
DELETE FROM `creature_questender` WHERE `id` = 14833 AND `quest` IN (7881, 7882, 7883, 7884, 7885, 7941);
