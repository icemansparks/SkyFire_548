-- Naj'tess (39072, Consort of the Sea Witch 24625, Echo Isles): no melee damage and a 30.7% orb.
-- mindmg, maxdmg and attackpower are 0, so every swing hits for 0, and Naj'tess' Orb of
-- Corruption (50018), the quest's only objective, drops on 30.7% of kills.
-- Source: MoP 5.4.8 world DB (alexkulya/pandaria_5.4.8, release 2026_08_16): damage 3-4,
-- attack power 1, ranged 2-3 and 1, orb as a 100% quest drop. Cata TDB 434.22011 also has 100%.
UPDATE `creature_template` SET `mindmg`=3, `maxdmg`=4, `attackpower`=1, `minrangedmg`=2, `maxrangedmg`=3, `rangedattackpower`=1 WHERE `entry`=39072;
UPDATE `creature_loot_template` SET `ChanceOrQuestChance`=-100 WHERE `entry`=39072 AND `item`=50018;
