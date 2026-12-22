-- 604 creature_text rows had type 13 (CHAT_MSG_MONSTER_PARTY), so the line went out as party chat.
-- 5.4.8 (alexkulya/pandaria_5.4.8, release 2026_08_16) has no row of that type. Each row gets the type of the
-- 5.4.8 row with the same text or the same entry, group and id. 5.4.8 has no text for 23 rows (253, 2391, 3584,
-- 3692, 3693, 6176, 7207, 9117, 28914); they take the type of the same key in TrinityCore's TDB 434.22011.
-- No line depends on being party chat, so whatever is left after the exceptions is said.

-- Yells
UPDATE `creature_text` SET `type` = 14 WHERE `type` = 13 AND (`entry`,`groupid`,`id`) IN (
(18210,3,0), (18471,1,0), (18471,2,0), (18471,3,0), (18471,4,0), (18471,5,0), (18471,6,0), (18471,7,0), (18471,8,0), (18471,9,0), (18471,10,0),
(26687,0,0), (26687,1,0), (26687,1,1), (37119,0,0), (37119,1,0), (37119,2,0), (37119,3,0), (38472,0,0), (38485,0,0));

-- Whisper (Olga, the Scalawag Wench 24639)
UPDATE `creature_text` SET `type` = 15 WHERE `type` = 13 AND (`entry`,`groupid`,`id`) IN (
(24639,0,0));

-- Emotes
UPDATE `creature_text` SET `type` = 16 WHERE `type` = 13 AND (`entry`,`groupid`,`id`) IN (
(2768,3,0), (2768,8,0), (11350,0,0), (21291,5,0), (21295,3,0), (23678,0,0), (23975,2,0), (27577,0,0), (27577,1,0), (30377,4,0), (37188,0,0));

-- Boss emote (Bath'rah the Windwatcher 6176)
UPDATE `creature_text` SET `type` = 41 WHERE `type` = 13 AND (`entry`,`groupid`,`id`) IN (
(6176,1,0));

-- The rest are said
UPDATE `creature_text` SET `type` = 12 WHERE `type` = 13;
