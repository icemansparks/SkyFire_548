-- The creatures of Deadmines, End Time, Icecrown Citadel and the Pit of Saron that hit for nothing get their 5.4.8 melee damage.
-- Without damage values a template takes the core's base damage and attack power of its class and level. Those are 0 at level 86
-- to 88 and a few hundred at 80 to 85.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data; the lists were written by a script from the
-- source's `creature_template` and `creature_difficulty`.
-- 1. The harder-mode templates of nine creatures were level 1 and friendly. They get level, faction, flags, gossip, speeds,
--    attack times, vehicle, ground/air/water movement (`InhabitType`), immunities and detection range from the normal template.
-- 2. Damage for every creature with an empty template in any mode, and for those the scripts summon in these fights. Heroic and
--    25-man take the source's `creature_difficulty` row of their mode. Where only one mode was empty, both take the source's.
-- Different from the source: Ymirjar Deathbringer keeps his normal damage, and his 25-man template takes it with the multiplier
--    of 50 it already has. That is what the other Ymirjar have here and in the TrinityCore 4.3.4 world DB (TDB 434.22011).
-- Not changed: triggers and stage props without harder-mode templates, and the level 9 to 30 creatures of normal Deadmines.
-- None of the templates changed here has a spawn on another map.

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = n.`exp`, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_flags` = n.`unit_flags`,
    d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`, d.`InhabitType` = n.`InhabitType`,
    d.`HoverHeight` = n.`HoverHeight`, d.`mechanic_immune_mask` = n.`mechanic_immune_mask`, d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (
  36913,37028,37222,37228,37229,38471,38491,38551,39010);

UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 22.2 WHERE `entry` = 10404; -- Pustulating Horror
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 7.2 WHERE `entry` IN (
  36913,37611);
UPDATE `creature_template` SET `mindmg` = 375, `maxdmg` = 563, `attackpower` = 141, `dmg_multiplier` = 2.4 WHERE `entry` IN (
  37028,38094);
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 10 WHERE `entry` IN (
  37228,38491,38495);
UPDATE `creature_template` SET `mindmg` = 307, `maxdmg` = 459, `attackpower` = 115, `dmg_multiplier` = 13.7 WHERE `entry` = 37229; -- Frostwarden Sorceress
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 2 WHERE `entry` IN (
  37799,39190,39284,39285,39286,39287,39288,39289);
UPDATE `creature_template` SET `mindmg` = 468, `maxdmg` = 702, `attackpower` = 175, `dmg_multiplier` = 38.5 WHERE `entry` IN (
  38008,38641,38773,38774,39010,39011,39012,39013);
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 36 WHERE `entry` = 38110; -- Pustulating Horror (1)
UPDATE `creature_template` SET `mindmg` = 417, `maxdmg` = 582, `attackpower` = 608, `dmg_multiplier` = 50 WHERE `entry` = 38130; -- Ymirjar Deathbringer (1)
UPDATE `creature_template` SET `mindmg` = 420, `maxdmg` = 630, `attackpower` = 157, `dmg_multiplier` = 15 WHERE `entry` = 38134; -- Frostwarden Warrior (1)
UPDATE `creature_template` SET `mindmg` = 307, `maxdmg` = 459, `attackpower` = 115, `dmg_multiplier` = 20.6 WHERE `entry` = 38137; -- Frostwarden Sorceress (1)
UPDATE `creature_template` SET `mindmg` = 349, `maxdmg` = 522, `attackpower` = 131, `dmg_multiplier` = 12.1 WHERE `entry` IN (
  38471,38486,38551,38552);
UPDATE `creature_template` SET `mindmg` = 307, `maxdmg` = 459, `attackpower` = 115, `dmg_multiplier` = 1.4 WHERE `entry` IN (
  38501,38717);
UPDATE `creature_template` SET `mindmg` = 435, `maxdmg` = 653, `attackpower` = 163, `dmg_multiplier` = 50.8 WHERE `entry` = 38995; -- Highlord Tirion Fordring
UPDATE `creature_template` SET `mindmg` = 116, `maxdmg` = 175, `attackpower` = 44, `dmg_multiplier` = 125 WHERE `entry` IN (
  49136,49137,49138,49139);
UPDATE `creature_template` SET `mindmg` = 415, `maxdmg` = 622, `attackpower` = 156, `dmg_multiplier` = 42.2 WHERE `entry` = 49208; -- Prototype Reaper
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 37.6 WHERE `entry` IN (
  49229,49670);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 35 WHERE `entry` IN (
  49429,49682);
UPDATE `creature_template` SET `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 60 WHERE `entry` = 49541; -- Vanessa VanCleef
UPDATE `creature_template` SET `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 35 WHERE `entry` = 49671; -- Vanessa VanCleef
UPDATE `creature_template` SET `mindmg` = 133, `maxdmg` = 199, `attackpower` = 50, `dmg_multiplier` = 125 WHERE `entry` = 49674; -- Helix Gearbreaker
UPDATE `creature_template` SET `mindmg` = 442, `maxdmg` = 662, `attackpower` = 166, `dmg_multiplier` = 42.2 WHERE `entry` = 49681; -- Foe Reaper 5000
UPDATE `creature_template` SET `mindmg` = 550, `maxdmg` = 950, `attackpower` = 36, `dmg_multiplier` = 7 WHERE `entry` IN (
  49850,49852,49854,900167,900168,900169);
UPDATE `creature_template` SET `mindmg` = 495, `maxdmg` = 742, `attackpower` = 186, `dmg_multiplier` = 91 WHERE `entry` IN (
  54432,54544);
UPDATE `creature_template` SET `mindmg` = 465, `maxdmg` = 697, `attackpower` = 174, `dmg_multiplier` = 19.4 WHERE `entry` = 54507; -- Time-Twisted Scourge Beast
