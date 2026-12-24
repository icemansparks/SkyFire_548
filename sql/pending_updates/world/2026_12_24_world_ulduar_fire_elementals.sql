-- The Enslaved Fire Elementals (33838) in Ulduar were friendly in 25-man: their 25-man template 33839 had faction 35 and
-- level 80. It gets the faction, level and damage of the 10-man template and keeps its own health modifier of 60.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16: one faction for both sizes, and its 25-man row has the
-- level and damage of the 10-man one and health modifier 60.
UPDATE `creature_template` SET `minlevel` = 82, `maxlevel` = 82, `faction_A` = 16, `faction_H` = 16, `mindmg` = 463, `maxdmg` = 640, `attackpower` = 726, `minrangedmg` = 360, `maxrangedmg` = 520, `rangedattackpower` = 91 WHERE `entry` = 33839;
