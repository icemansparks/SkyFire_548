-- The bosses of Firelands, Throne of the Four Winds and Baradin Hold are immune to crowd control in every raid size and mode,
-- and Argaloth, Al'Akir, Ragnaros and Baleroc hit for their 5.4.8 melee damage in 10-man.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data. The source has one mask per boss for all modes.
-- Shannox, Alysrazor and the harder modes not listed here have it already.
-- Beth'tilac, Lord Rhyolith and Majordomo Staghelm keep their 10-man damage, which is on purpose not the source's
-- (reason in the update that set it).

UPDATE `creature_template` SET `mechanic_immune_mask` = 617299967 WHERE `entry` IN (
  45870, -- Anshal
  45871, -- Nezir
  45872, -- Rohash
  46753, -- Al'Akir
  47120, -- Argaloth
  52363, 54229, -- Occu'thar, 10 and 25-man
  55869, 57270, -- Alizabal, 10 and 25-man
  52498, -- Beth'tilac
  52558, 52559, 52560, 52561, -- Lord Rhyolith, all modes
  53494, -- Baleroc
  52571, 53856, 53857, 53858, -- Majordomo Staghelm, all modes
  52409); -- Ragnaros

-- Al'Akir can fly, as in his other modes.
UPDATE `creature_template` SET `InhabitType` = 7 WHERE `entry` = 46753;

-- They had damage values from before the 5.4.8 ones, about a quarter of what they should hit for.
UPDATE `creature_template` SET `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 125 WHERE `entry` IN (
  46753,47120,52409);
UPDATE `creature_template` SET `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 97 WHERE `entry` = 53494;
