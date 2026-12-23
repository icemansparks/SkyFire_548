-- The Glowing Globules before Yor'sahj in Dragon Soul (57387) get their own 25-man template, like the other five globules there.
-- Without `difficulty_entry_1` the core kept their 10-man health in 25-man. The template meant for it, 57429, was a level 1
-- friendly placeholder.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, the 25-man row of 57387 in its `creature_difficulty`: level 87,
-- health modifier 110 and the same damage as in 10-man. Ported data. The other columns are those of the normal template there,
-- loot list included.
-- `Health_mod` of 57429 is already 110 and stays; the normal template has 36.

UPDATE `creature_template` SET `minlevel` = 87, `maxlevel` = 87, `exp` = 3, `faction_A` = 16, `faction_H` = 16,
    `speed_walk` = 2.4, `speed_run` = 1.71429, `mindmg` = 532, `maxdmg` = 798, `attackpower` = 199, `dmg_multiplier` = 50.7,
    `baseattacktime` = 2000, `rangeattacktime` = 2000, `unit_flags` = 32768, `lootid` = 57387, `mingold` = 175007, `maxgold` = 175007,
    `mechanic_immune_mask` = 617299967, `detection_range` = 20
WHERE `entry` = 57429; -- Glowing Globule
UPDATE `creature_template` SET `difficulty_entry_1` = 57429 WHERE `entry` = 57387; -- Glowing Globule
