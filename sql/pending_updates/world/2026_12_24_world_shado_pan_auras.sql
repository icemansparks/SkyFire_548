-- 12 kinds of creatures in Shado-Pan Monastery and Pandaria get the auras of the 5.4.8 source. They had none: the first import (2014_02_03_01)
-- joined two or three spell ids into one number, and a later cleanup emptied the row.
UPDATE `creature_template_addon` SET `auras` = '64481 124418' WHERE `entry` = 56719; -- Sha of Violence: no critical hits
UPDATE `creature_template_addon` SET `auras` = '8279 124337' WHERE `entry` = 59751; -- Shado-Pan Warden: Stealth Detection, Sha Corruption
UPDATE `creature_template_addon` SET `auras` = '115020 124337' WHERE `entry` = 59808; -- Shado-Pan Stormbringer: Charged Touch, Sha Corruption
UPDATE `creature_template_addon` SET `auras` = '115637 128234' WHERE `entry` = 59811; -- Unstable Energy: its two cosmetics
UPDATE `creature_template_addon` SET `auras` = '115162 35356' WHERE `entry` = 58794; -- Slain Shado-Pan Defender: Feign Death
UPDATE `creature_template_addon` SET `auras` = '123978' WHERE `entry` = 65407; -- Shado-Pan Novice: Mod Scale 95-120%
UPDATE `creature_template_addon` SET `auras` = '115841 116590' WHERE `entry` = 60139; -- Wise Ana Wu: Rafting, Lorewalker Mist
UPDATE `creature_template_addon` SET `auras` = '123948 128293' WHERE `entry` = 65632; -- Ik'thik Terrorclaw: Desaturate, Sha-Empowered Mantid
UPDATE `creature_template_addon` SET `auras` = '144941 144942' WHERE `entry` = 59378; -- Paleblade Flesheater: Sha-Corrupted
-- The seven Klaxxi'va of the council: Klaxxi Mind Meld Periodic, Klaxxi Councilor State. Kek, Vor, Zan and Sra had only the first.
UPDATE `creature_template_addon` SET `auras` = '129238 128155' WHERE `entry` IN (62517, 62518, 62519, 62521, 65396, 65397, 65398);
-- Three auras of the source are left out:
-- 111698 Apparitions (Slain Defender) shields every unit around him, players too, without the source's spell script.
-- 115545 Unbalancing Strikes (Warden) triggers 115630, which adds 5% armor in the client data although its text says it takes it.
-- 106547 Fire Flower (Novice) is a cast of 2 seconds, not an aura he stands with.
-- Animated Axe whirled from its spawn on; in the source the script of Xin the Weaponmaster starts the Whirlwind in the fight.
UPDATE `creature_template_addon` SET `auras` = NULL WHERE `entry` = 61451;
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16.
