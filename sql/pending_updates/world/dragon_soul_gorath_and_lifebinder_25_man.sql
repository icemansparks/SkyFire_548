-- Five creatures in Dragon Soul get their own templates for the bigger raid sizes. Without `difficulty_entry_N` the core kept their
-- 10-man health there, and the templates meant for them were level 1 friendly placeholders.
-- Crimson Lifebinder (57632), Eye (57875), Flail (57877) and Claw of Go'rath (57890): 25-man. The Eye of Go'rath of the Warlord
-- Zon'ozz fight (55416): 25-man and both heroic modes.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, the rows of these creatures in its `creature_difficulty`: level,
-- damage and health modifier. Ported data. The other columns are those of the normal template, loot list included. `Health_mod`
-- of the placeholders already has the source's values and stays.
-- 57633 had the model of the Wyrmrest Captain, and 57891 no vehicle; both now have those of the normal template.

UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `exp` = 3, `faction_A` = 2041, `faction_H` = 2041,
    `speed_walk` = 1, `speed_run` = 1.14286, `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 16.9,
    `baseattacktime` = 2000, `rangeattacktime` = 2000, `unit_flags` = 32768, `unit_flags2` = 33556480, `modelid1` = 39773,
    `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` = 57633; -- Crimson Lifebinder
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `exp` = 3, `faction_A` = 16, `faction_H` = 16,
    `speed_walk` = 2.8, `speed_run` = 1.42857, `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 18,
    `baseattacktime` = 1500, `rangeattacktime` = 2000, `unit_flags` = 32768, `lootid` = 57875, `mingold` = 165734, `maxgold` = 165734,
    `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` = 57876; -- Eye of Go'rath
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `exp` = 3, `faction_A` = 16, `faction_H` = 16,
    `speed_walk` = 2.8, `speed_run` = 1.42857, `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 54,
    `baseattacktime` = 3000, `rangeattacktime` = 2000, `unit_flags` = 32768, `lootid` = 57877, `mingold` = 177981, `maxgold` = 177981,
    `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` = 57878; -- Flail of Go'rath
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `exp` = 3, `faction_A` = 16, `faction_H` = 16,
    `speed_walk` = 2.8, `speed_run` = 1.42857, `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 54,
    `baseattacktime` = 3000, `rangeattacktime` = 2000, `unit_flags` = 32768, `VehicleId` = 1962,
    `lootid` = 57890, `mingold` = 176980, `maxgold` = 176980,
    `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` = 57891; -- Claw of Go'rath
UPDATE `creature_template` SET `minlevel` = 85, `maxlevel` = 85, `exp` = 3, `faction_A` = 14, `faction_H` = 14,
    `speed_walk` = 2.8, `speed_run` = 1.42857, `mindmg` = 500, `maxdmg` = 750, `attackpower` = 187, `dmg_multiplier` = 18,
    `baseattacktime` = 1500, `rangeattacktime` = 2000, `unit_flags` = 33587200, `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` IN (55751, 55752, 55753); -- Eye of Go'rath, 25-man, 10-man heroic, 25-man heroic

UPDATE `creature_template` SET `difficulty_entry_1` = 57633 WHERE `entry` = 57632; -- Crimson Lifebinder
UPDATE `creature_template` SET `difficulty_entry_1` = 57876 WHERE `entry` = 57875; -- Eye of Go'rath
UPDATE `creature_template` SET `difficulty_entry_1` = 57878 WHERE `entry` = 57877; -- Flail of Go'rath
UPDATE `creature_template` SET `difficulty_entry_1` = 57891 WHERE `entry` = 57890; -- Claw of Go'rath
UPDATE `creature_template` SET `difficulty_entry_1` = 55751, `difficulty_entry_2` = 55752, `difficulty_entry_3` = 55753 WHERE `entry` = 55416; -- Eye of Go'rath
