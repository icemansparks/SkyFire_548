-- Shared world drop lists for the Cataclysm raid trash, and the loot of the Golem Sentry in Blackwing Descent.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The source repeats the same world drops in every trash list, each with the chance seen on that creature. They follow the creature's
-- level: three item levels of uncommon items at 85, one at 87. Here each kind is one list with one group, so a roll gives one item.
-- An item's weight is its share of the chances over the Blackwing Descent and Bastion of Twilight lists that have it: the 27 level 85 lists, all 36 for epics and recipes.

UPDATE `creature_template` SET `lootid` = 42800, `mingold` = 174511, `maxgold` = 174511 WHERE `entry` = 42800; -- Golem Sentry

DELETE FROM `creature_loot_template` WHERE `entry` IN (42800);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(42800, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42800, 68601, 3.709, 1, 0, 1, 1), -- Scaleslicer
(42800, 59466, 3.12, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42800, 68729, 2.083, 1, 0, 1, 1), -- Elementium Lockbox
(42800, 850001, 34.27, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42800, 850002, 20.47, 1, 0, -850002, 1), -- poor world drops, level 85
(42800, 850003, 1.159, 1, 0, -850003, 1), -- rare world drops, level 85
(42800, 870005, 0.3151, 1, 0, -870005, 1), -- epic world drops
(42800, 870006, 0.376, 1, 0, -870006, 1); -- recipes

DELETE FROM `reference_loot_template` WHERE `entry` IN (850001, 850002, 850003, 870005, 870006, 59461);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(850001, 55286, 0.238, 1, 1, 1, 1), -- Mardenholde Axe
(850001, 55287, 0.281, 1, 1, 1, 1), -- Bladefist Axe
(850001, 55288, 0.394, 1, 1, 1, 1), -- Irontree Axe
(850001, 55295, 0.322, 1, 1, 1, 1), -- Mardenholde Broadaxe
(850001, 55296, 0.365, 1, 1, 1, 1), -- Bladefist Broadaxe
(850001, 55297, 0.247, 1, 1, 1, 1), -- Irontree Broadaxe
(850001, 55304, 0.067, 1, 1, 1, 1), -- Mardenholde Bow
(850001, 55305, 0.077, 1, 1, 1, 1), -- Bladefist Bow
(850001, 55306, 0.081, 1, 1, 1, 1), -- Irontree Bow
(850001, 55313, 0.395, 1, 1, 1, 1), -- Mereldar Cloak
(850001, 55314, 0.489, 1, 1, 1, 1), -- Thondroril Cloak
(850001, 55315, 0.391, 1, 1, 1, 1), -- Blackwolf Cloak
(850001, 55322, 0.057, 1, 1, 1, 1), -- Mardenholde Crossbow
(850001, 55323, 0.091, 1, 1, 1, 1), -- Bladefist Crossbow
(850001, 55324, 0.095, 1, 1, 1, 1), -- Irontree Crossbow
(850001, 55331, 0.417, 1, 1, 1, 1), -- Mardenholde Dagger
(850001, 55332, 0.383, 1, 1, 1, 1), -- Bladefist Dagger
(850001, 55333, 0.374, 1, 1, 1, 1), -- Irontree Dagger
(850001, 55340, 0.246, 1, 1, 1, 1), -- Mardenholde Staff
(850001, 55341, 0.298, 1, 1, 1, 1), -- Bladefist Staff
(850001, 55342, 0.205, 1, 1, 1, 1), -- Irontree Staff
(850001, 55349, 0.442, 1, 1, 1, 1), -- Mardenholde Knuckles
(850001, 55350, 0.407, 1, 1, 1, 1), -- Bladefist Knuckles
(850001, 55351, 0.311, 1, 1, 1, 1), -- Irontree Knuckles
(850001, 55358, 0.068, 1, 1, 1, 1), -- Mardenholde Gun
(850001, 55359, 0.092, 1, 1, 1, 1), -- Bladefist Gun
(850001, 55360, 0.059, 1, 1, 1, 1), -- Irontree Gun
(850001, 55367, 0.747, 1, 1, 1, 1), -- Mereldar Scepter
(850001, 55368, 0.622, 1, 1, 1, 1), -- Thondroril Scepter
(850001, 55369, 0.638, 1, 1, 1, 1), -- Blackwolf Scepter
(850001, 55376, 0.461, 1, 1, 1, 1), -- Mereldar Crystal
(850001, 55377, 0.477, 1, 1, 1, 1), -- Thondroril Crystal
(850001, 55378, 0.438, 1, 1, 1, 1), -- Blackwolf Crystal
(850001, 55385, 0.351, 1, 1, 1, 1), -- Mardenholde Mace
(850001, 55386, 0.31, 1, 1, 1, 1), -- Bladefist Mace
(850001, 55387, 0.409, 1, 1, 1, 1), -- Irontree Mace
(850001, 55394, 0.264, 1, 1, 1, 1), -- Mardenholde Hammer
(850001, 55395, 0.305, 1, 1, 1, 1), -- Bladefist Hammer
(850001, 55396, 0.201, 1, 1, 1, 1), -- Irontree Hammer
(850001, 55403, 0.802, 1, 1, 1, 1), -- Mereldar Amulet
(850001, 55404, 0.994, 1, 1, 1, 1), -- Thondroril Amulet
(850001, 55405, 0.934, 1, 1, 1, 1), -- Blackwolf Amulet
(850001, 55412, 0.242, 1, 1, 1, 1), -- Mardenholde Spear
(850001, 55413, 0.334, 1, 1, 1, 1), -- Bladefist Spear
(850001, 55414, 0.254, 1, 1, 1, 1), -- Irontree Spear
(850001, 55421, 1.734, 1, 1, 1, 1), -- Mereldar Ring
(850001, 55422, 1.767, 1, 1, 1, 1), -- Thondroril Ring
(850001, 55423, 1.721, 1, 1, 1, 1), -- Blackwolf Ring
(850001, 55430, 0.416, 1, 1, 1, 1), -- Ravencrest Shield
(850001, 55431, 0.452, 1, 1, 1, 1), -- Stonewrought Shield
(850001, 55432, 0.428, 1, 1, 1, 1), -- Crystalvein Shield
(850001, 55439, 1.337, 1, 1, 1, 1), -- Mereldar Spellblade
(850001, 55440, 1.659, 1, 1, 1, 1), -- Thondroril Spellblade
(850001, 55441, 1.4, 1, 1, 1, 1), -- Blackwolf Spellblade
(850001, 55448, 0.297, 1, 1, 1, 1), -- Mardenholde Staff
(850001, 55449, 0.271, 1, 1, 1, 1), -- Bladefist Staff
(850001, 55450, 0.173, 1, 1, 1, 1), -- Irontree Staff
(850001, 55457, 0.577, 1, 1, 1, 1), -- Mardenholde Sword
(850001, 55458, 0.404, 1, 1, 1, 1), -- Bladefist Sword
(850001, 55459, 0.318, 1, 1, 1, 1), -- Irontree Sword
(850001, 55466, 0.281, 1, 1, 1, 1), -- Mardenholde Greatsword
(850001, 55467, 0.254, 1, 1, 1, 1), -- Bladefist Greatsword
(850001, 55468, 0.224, 1, 1, 1, 1), -- Irontree Greatsword
(850001, 55484, 0.93, 1, 1, 1, 1), -- Mereldar Wand
(850001, 55485, 1.046, 1, 1, 1, 1), -- Thondroril Wand
(850001, 55486, 0.996, 1, 1, 1, 1), -- Blackwolf Wand
(850001, 55493, 0.607, 1, 1, 1, 1), -- Ravencrest Vambraces
(850001, 55494, 0.63, 1, 1, 1, 1), -- Stonewrought Vambraces
(850001, 55495, 0.63, 1, 1, 1, 1), -- Crystalvein Vambraces
(850001, 55502, 0.574, 1, 1, 1, 1), -- Ravencrest Breastplate
(850001, 55503, 0.561, 1, 1, 1, 1), -- Stonewrought Breastplate
(850001, 55504, 0.612, 1, 1, 1, 1), -- Crystalvein Breastplate
(850001, 55511, 0.589, 1, 1, 1, 1), -- Ravencrest Sabatons
(850001, 55512, 0.709, 1, 1, 1, 1), -- Stonewrought Sabatons
(850001, 55513, 0.663, 1, 1, 1, 1), -- Crystalvein Sabatons
(850001, 55520, 0.713, 1, 1, 1, 1), -- Ravencrest Gauntlets
(850001, 55521, 0.776, 1, 1, 1, 1), -- Stonewrought Gauntlets
(850001, 55522, 0.762, 1, 1, 1, 1), -- Crystalvein Gauntlets
(850001, 55529, 0.726, 1, 1, 1, 1), -- Ravencrest Helm
(850001, 55530, 0.751, 1, 1, 1, 1), -- Stonewrought Helm
(850001, 55531, 0.648, 1, 1, 1, 1), -- Crystalvein Helm
(850001, 55538, 0.647, 1, 1, 1, 1), -- Ravencrest Legplates
(850001, 55539, 0.673, 1, 1, 1, 1), -- Stonewrought Legplates
(850001, 55540, 0.647, 1, 1, 1, 1), -- Crystalvein Legplates
(850001, 55547, 0.531, 1, 1, 1, 1), -- Ravencrest Pauldrons
(850001, 55548, 0.725, 1, 1, 1, 1), -- Stonewrought Pauldrons
(850001, 55549, 0.623, 1, 1, 1, 1), -- Crystalvein Pauldrons
(850001, 55556, 0.597, 1, 1, 1, 1), -- Ravencrest Girdle
(850001, 55557, 0.732, 1, 1, 1, 1), -- Stonewrought Girdle
(850001, 55558, 0.548, 1, 1, 1, 1), -- Crystalvein Girdle
(850001, 55565, 0.69, 1, 1, 1, 1), -- Highperch Bracers
(850001, 55566, 0.558, 1, 1, 1, 1), -- Thornsnarl Bracers
(850001, 55567, 0.614, 1, 1, 1, 1), -- Talondeep Bracers
(850001, 55574, 0.61, 1, 1, 1, 1), -- Highperch Vest
(850001, 55575, 0.574, 1, 1, 1, 1), -- Thornsnarl Vest
(850001, 55576, 0.55, 1, 1, 1, 1), -- Talondeep Vest
(850001, 55583, 0.58, 1, 1, 1, 1), -- Highperch Greaves
(850001, 55584, 0.705, 1, 1, 1, 1), -- Thornsnarl Greaves
(850001, 55585, 0.644, 1, 1, 1, 1), -- Talondeep Greaves
(850001, 55592, 0.75, 1, 1, 1, 1), -- Highperch Gauntlets
(850001, 55593, 0.579, 1, 1, 1, 1), -- Thornsnarl Gauntlets
(850001, 55594, 0.706, 1, 1, 1, 1), -- Talondeep Gauntlets
(850001, 55601, 0.677, 1, 1, 1, 1), -- Highperch Helm
(850001, 55602, 0.732, 1, 1, 1, 1), -- Thornsnarl Helm
(850001, 55603, 0.704, 1, 1, 1, 1), -- Talondeep Helm
(850001, 55610, 0.815, 1, 1, 1, 1), -- Highperch Legguards
(850001, 55611, 0.611, 1, 1, 1, 1), -- Thornsnarl Legguards
(850001, 55612, 0.725, 1, 1, 1, 1), -- Talondeep Legguards
(850001, 55619, 0.674, 1, 1, 1, 1), -- Highperch Spaulders
(850001, 55620, 0.683, 1, 1, 1, 1), -- Thornsnarl Spaulders
(850001, 55621, 0.682, 1, 1, 1, 1), -- Talondeep Spaulders
(850001, 55628, 0.636, 1, 1, 1, 1), -- Highperch Belt
(850001, 55629, 0.729, 1, 1, 1, 1), -- Thornsnarl Belt
(850001, 55630, 0.677, 1, 1, 1, 1), -- Talondeep Belt
(850001, 55637, 0.6, 1, 1, 1, 1), -- Dandred Bindings
(850001, 55638, 0.621, 1, 1, 1, 1), -- Haldarr Bindings
(850001, 55639, 0.562, 1, 1, 1, 1), -- Ravenholdt Bindings
(850001, 55646, 0.542, 1, 1, 1, 1), -- Dandred Jerkin
(850001, 55647, 0.492, 1, 1, 1, 1), -- Haldarr Jerkin
(850001, 55648, 0.585, 1, 1, 1, 1), -- Ravenholdt Jerkin
(850001, 55655, 0.559, 1, 1, 1, 1), -- Dandred Boots
(850001, 55656, 0.677, 1, 1, 1, 1), -- Haldarr Boots
(850001, 55657, 0.653, 1, 1, 1, 1), -- Ravenholdt Boots
(850001, 55664, 0.578, 1, 1, 1, 1), -- Dandred Gloves
(850001, 55665, 0.67, 1, 1, 1, 1), -- Haldarr Gloves
(850001, 55666, 0.678, 1, 1, 1, 1), -- Ravenholdt Gloves
(850001, 55673, 0.626, 1, 1, 1, 1), -- Dandred Hood
(850001, 55674, 0.683, 1, 1, 1, 1), -- Haldarr Hood
(850001, 55675, 0.534, 1, 1, 1, 1), -- Ravenholdt Hood
(850001, 55682, 0.596, 1, 1, 1, 1), -- Dandred Britches
(850001, 55683, 0.617, 1, 1, 1, 1), -- Haldarr Britches
(850001, 55684, 0.628, 1, 1, 1, 1), -- Ravenholdt Britches
(850001, 55691, 0.54, 1, 1, 1, 1), -- Dandred Shoulders
(850001, 55692, 0.655, 1, 1, 1, 1), -- Haldarr Shoulders
(850001, 55693, 0.741, 1, 1, 1, 1), -- Ravenholdt Shoulders
(850001, 55700, 0.663, 1, 1, 1, 1), -- Dandred Waistband
(850001, 55701, 0.638, 1, 1, 1, 1), -- Haldarr Waistband
(850001, 55702, 0.574, 1, 1, 1, 1), -- Ravenholdt Waistband
(850001, 55709, 0.788, 1, 1, 1, 1), -- Everstill Wristwraps
(850001, 55710, 0.89, 1, 1, 1, 1), -- Mystral Wristwraps
(850001, 55711, 0.825, 1, 1, 1, 1), -- Bluefen Wristwraps
(850001, 55718, 0.784, 1, 1, 1, 1), -- Everstill Robe
(850001, 55719, 0.813, 1, 1, 1, 1), -- Mystral Robe
(850001, 55720, 0.846, 1, 1, 1, 1), -- Bluefen Robe
(850001, 55727, 0.908, 1, 1, 1, 1), -- Everstill Sandals
(850001, 55728, 0.973, 1, 1, 1, 1), -- Mystral Sandals
(850001, 55729, 0.719, 1, 1, 1, 1), -- Bluefen Sandals
(850001, 55736, 0.903, 1, 1, 1, 1), -- Everstill Handwraps
(850001, 55737, 0.967, 1, 1, 1, 1), -- Mystral Handwraps
(850001, 55738, 0.919, 1, 1, 1, 1), -- Bluefen Handwraps
(850001, 55745, 0.895, 1, 1, 1, 1), -- Everstill Cowl
(850001, 55746, 0.941, 1, 1, 1, 1), -- Mystral Cowl
(850001, 55747, 1.109, 1, 1, 1, 1), -- Bluefen Cowl
(850001, 55754, 0.941, 1, 1, 1, 1), -- Everstill Leggings
(850001, 55755, 0.873, 1, 1, 1, 1), -- Mystral Leggings
(850001, 55756, 1.029, 1, 1, 1, 1), -- Bluefen Leggings
(850001, 55763, 1.041, 1, 1, 1, 1), -- Everstill Shoulderpads
(850001, 55764, 0.73, 1, 1, 1, 1), -- Mystral Shoulderpads
(850001, 55765, 0.863, 1, 1, 1, 1), -- Bluefen Shoulderpads
(850001, 55772, 0.882, 1, 1, 1, 1), -- Everstill Cord
(850001, 55773, 0.94, 1, 1, 1, 1), -- Mystral Cord
(850001, 55774, 0.77, 1, 1, 1, 1), -- Bluefen Cord
(850002, 55475, 0.078, 1, 1, 1, 1), -- Mardenholde Knives
(850002, 55476, 0.073, 1, 1, 1, 1), -- Bladefist Knives
(850002, 55477, 0.114, 1, 1, 1, 1), -- Irontree Knives
(850002, 62063, 3.519, 1, 1, 1, 1), -- Shattered War Mace
(850002, 62064, 2.916, 1, 1, 1, 1), -- Warped Greatsword
(850002, 62065, 2.482, 1, 1, 1, 1), -- Melted Cleaver
(850002, 62066, 3.268, 1, 1, 1, 1), -- Wolk's Blunted Shiv
(850002, 62067, 2.54, 1, 1, 1, 1), -- Flamewashed Mace
(850002, 62068, 2.844, 1, 1, 1, 1), -- Knog's Bow of Ineptitude
(850002, 62069, 2.75, 1, 1, 1, 1), -- Plugged Rifle
(850002, 62070, 3.153, 1, 1, 1, 1), -- Rusted Timber Axe
(850002, 62071, 1.131, 1, 1, 1, 1), -- Corroded Blade
(850002, 62072, 3.274, 1, 1, 1, 1), -- Robble's Wobbly Staff
(850002, 62073, 1.092, 1, 1, 1, 1), -- Clammy Mail Gloves
(850002, 62074, 1.424, 1, 1, 1, 1), -- Clammy Mail Bracers
(850002, 62075, 1.628, 1, 1, 1, 1), -- Perforated Plate Shoulderpads
(850002, 62076, 0.758, 1, 1, 1, 1), -- Perforated Plate Pants
(850002, 62077, 1.483, 1, 1, 1, 1), -- Perforated Plate Gloves
(850002, 62078, 1.637, 1, 1, 1, 1), -- Perforated Plate Chestpiece
(850002, 62079, 0.974, 1, 1, 1, 1), -- Dirt-Caked Shoulderpads
(850002, 62080, 1.299, 1, 1, 1, 1), -- Perforated Plate Boots
(850002, 62081, 1.054, 1, 1, 1, 1), -- Dirt-Caked Armor
(850002, 62082, 1.506, 1, 1, 1, 1), -- Dirt-Caked Pants
(850002, 62083, 1.87, 1, 1, 1, 1), -- Clammy Mail Boots
(850002, 62084, 0.851, 1, 1, 1, 1), -- Pockmarked Cloth Bracers
(850002, 62085, 0.684, 1, 1, 1, 1), -- Pockmarked Cloth Boots
(850002, 62086, 1.373, 1, 1, 1, 1), -- Dirt-Caked Gloves
(850002, 62087, 1.015, 1, 1, 1, 1), -- Dirt-Caked Bracers
(850002, 62088, 1.283, 1, 1, 1, 1), -- Dirt-Caked Boots
(850002, 62089, 1.018, 1, 1, 1, 1), -- Dirt-Caked Belt
(850002, 62090, 1.375, 1, 1, 1, 1), -- Perforated Plate Belt
(850002, 62091, 1.03, 1, 1, 1, 1), -- Pockmarked Cloth Vest
(850002, 62092, 1.816, 1, 1, 1, 1), -- Pockmarked Cloth Shoulderpads
(850002, 62093, 1.251, 1, 1, 1, 1), -- Pockmarked Cloth Pants
(850002, 62094, 1.173, 1, 1, 1, 1), -- Pockmarked Cloth Gloves
(850002, 62095, 0.931, 1, 1, 1, 1), -- Perforated Plate Bracers
(850002, 62096, 1.026, 1, 1, 1, 1), -- Clammy Mail Belt
(850002, 62097, 0.86, 1, 1, 1, 1), -- Clammy Mail Armor
(850002, 62098, 0.787, 1, 1, 1, 1), -- Clammy Mail Shoulderpads
(850002, 62099, 0.863, 1, 1, 1, 1), -- Clammy Mail Pants
(850002, 62100, 0.921, 1, 1, 1, 1), -- Pockmarked Cloth Belt
(850002, 62101, 0.991, 1, 1, 1, 1), -- Clammy Mail Circlet
(850002, 62102, 1.236, 1, 1, 1, 1), -- Dirt-Caked Leather Helmet
(850002, 62103, 1.276, 1, 1, 1, 1), -- Pockmarked Hat
(850002, 62104, 1.266, 1, 1, 1, 1), -- Perforated Plate Helmet
(850002, 62105, 0.624, 1, 1, 1, 1), -- Bleached Plate Pants
(850002, 62106, 1.182, 1, 1, 1, 1), -- Bleached Plate Gloves
(850002, 62107, 1.281, 1, 1, 1, 1), -- Singed Belt
(850002, 62108, 1.273, 1, 1, 1, 1), -- Singed Armor
(850002, 62109, 1.064, 1, 1, 1, 1), -- Sodden Cloth Vest
(850002, 62110, 0.724, 1, 1, 1, 1), -- Sodden Cloth Shoulderpads
(850002, 62111, 0.994, 1, 1, 1, 1), -- Singed Shoulderpads
(850002, 62112, 1.088, 1, 1, 1, 1), -- Singed Pants
(850002, 62113, 1.008, 1, 1, 1, 1), -- Singed Gloves
(850002, 62114, 0.972, 1, 1, 1, 1), -- Singed Bracers
(850002, 62115, 1.012, 1, 1, 1, 1), -- Singed Boots
(850002, 62116, 1.435, 1, 1, 1, 1), -- Sodden Cloth Pants
(850002, 62117, 1.384, 1, 1, 1, 1), -- Sodden Cloth Gloves
(850002, 62118, 0.801, 1, 1, 1, 1), -- Sodden Cloth Bracers
(850002, 62119, 1.023, 1, 1, 1, 1), -- Sodden Cloth Boots
(850002, 62120, 0.953, 1, 1, 1, 1), -- Sodden Cloth Belt
(850002, 62121, 0.774, 1, 1, 1, 1), -- Sooty Mail Shoulderpads
(850002, 62122, 0.784, 1, 1, 1, 1), -- Sooty Mail Pants
(850002, 62123, 1.193, 1, 1, 1, 1), -- Sooty Mail Gloves
(850002, 62124, 0.988, 1, 1, 1, 1), -- Sooty Mail Bracers
(850002, 62125, 1.592, 1, 1, 1, 1), -- Sooty Mail Boots
(850002, 62126, 1.037, 1, 1, 1, 1), -- Bleached Plate Chestpiece
(850002, 62127, 1.117, 1, 1, 1, 1), -- Bleached Plate Shoulderpads
(850002, 62128, 1.141, 1, 1, 1, 1), -- Bleached Plate Bracers
(850002, 62129, 0.926, 1, 1, 1, 1), -- Bleached Plate Boots
(850002, 62130, 1.052, 1, 1, 1, 1), -- Bleached Plate Belt
(850002, 62131, 1.365, 1, 1, 1, 1), -- Sooty Mail Belt
(850002, 62132, 0.999, 1, 1, 1, 1), -- Sooty Mail Armor
(850002, 62133, 1.063, 1, 1, 1, 1), -- Sodden Cloth Hat
(850002, 62134, 1.098, 1, 1, 1, 1), -- Bleached Plate Helmet
(850002, 62135, 1.055, 1, 1, 1, 1), -- Singed Leather Helmet
(850002, 62136, 0.805, 1, 1, 1, 1), -- Sooty Mail Circlet
(850002, 67059, 0.3, 1, 1, 1, 1), -- Halted Clock
(850003, 66931, 2.847, 1, 1, 1, 1), -- Mercury-Coated Hood
(850003, 66932, 2.805, 1, 1, 1, 1), -- Kuang's Locket of Secrets
(850003, 66940, 3.124, 1, 1, 1, 1), -- Staff of Solemn Secrecy
(850003, 66941, 3.868, 1, 1, 1, 1), -- Triple-Loop Belt
(850003, 66942, 2.947, 1, 1, 1, 1), -- Immaculate Br'etc Signet
(850003, 66968, 3.103, 1, 1, 1, 1), -- Lhakaz's Swiftblade
(850003, 66969, 3.02, 1, 1, 1, 1), -- Heart of the Vile
(850003, 66970, 3.143, 1, 1, 1, 1), -- Safecracker's Gloves
(850003, 66971, 4.057, 1, 1, 1, 1), -- Highland Padded Leggings
(850003, 66972, 3.002, 1, 1, 1, 1), -- Crystalline Geoknife
(850003, 66973, 2.441, 1, 1, 1, 1), -- Ravenheart Longbow
(850003, 66974, 2.767, 1, 1, 1, 1), -- Nightrend Choker
(850003, 66975, 3.267, 1, 1, 1, 1), -- Hood of the Crying Rogue
(850003, 66976, 2.639, 1, 1, 1, 1), -- Spaulders of the Savage Beast
(850003, 66989, 2.358, 1, 1, 1, 1), -- Endwyn's Flickering Gauntlets
(850003, 66990, 2.843, 1, 1, 1, 1), -- Downfall Hammer
(850003, 66991, 3.02, 1, 1, 1, 1), -- Cloak of Rich Anger
(850003, 66992, 2.891, 1, 1, 1, 1), -- Harbinger's Breastplate
(850003, 66993, 3.036, 1, 1, 1, 1), -- Sorrow's End
(850003, 66994, 2.985, 1, 1, 1, 1), -- Soul's Anguish
(850003, 67057, 3.468, 1, 1, 1, 1), -- Oath-Bound Gauntlets
(850003, 67061, 2.045, 1, 1, 1, 1), -- Bulwark of the Scorned Man
(850003, 67067, 2.649, 1, 1, 1, 1), -- Belt of Guardianship
(850003, 67069, 2.488, 1, 1, 1, 1), -- Shade of Death
(850003, 67071, 2.694, 1, 1, 1, 1), -- Staff of Old Woes
(850003, 67119, 3.524, 1, 1, 1, 1), -- Thousand Bandage Drape
(850003, 67120, 2.741, 1, 1, 1, 1), -- Mace of Apotheosis
(850003, 67121, 3.45, 1, 1, 1, 1), -- Chestguard of the Caring Ursine
(850003, 67122, 2.17, 1, 1, 1, 1), -- Helm of Holy Visions
(850003, 67123, 2.39, 1, 1, 1, 1), -- Sinman's Helm of Succor
(850003, 67124, 2.568, 1, 1, 1, 1), -- Zulian Swirling Shield
(850003, 67125, 2.486, 1, 1, 1, 1), -- Bone-Inlaid Sarcophagus Key
(850003, 67126, 3.593, 1, 1, 1, 1), -- Roffle's Ruffly Gloves
(850003, 67127, 3.571, 1, 1, 1, 1), -- Bracers of Caustic Purification
(870005, 67129, 5.032, 1, 1, 1, 1), -- Signet of High Arcanist Savor
(870005, 67130, 4.924, 1, 1, 1, 1), -- Dorian's Lost Necklace
(870005, 67131, 4.033, 1, 1, 1, 1), -- Ritssyn's Ruminous Drape
(870005, 67132, 5.038, 1, 1, 1, 1), -- Grips of the Failed Immortal
(870005, 67133, 4.013, 1, 1, 1, 1), -- Dizze's Whirling Robe
(870005, 67134, 6.322, 1, 1, 1, 1), -- Dory's Finery
(870005, 67135, 3.069, 1, 1, 1, 1), -- Morrie's Waywalker Wrap
(870005, 67136, 4.568, 1, 1, 1, 1), -- Gilnean Ring of Ruination
(870005, 67137, 5.423, 1, 1, 1, 1), -- Don Rodrigo's Fabulous Necklace
(870005, 67138, 1.868, 1, 1, 1, 1), -- Buc-Zakai Choker
(870005, 67139, 4.914, 1, 1, 1, 1), -- Blauvelt's Family Crest
(870005, 67140, 4.476, 1, 1, 1, 1), -- Drape of Inimitable Fate
(870005, 67141, 4.238, 1, 1, 1, 1), -- Corefire Legplates
(870005, 67142, 6.121, 1, 1, 1, 1), -- Zom's Electrostatic Cloak
(870005, 67143, 2.772, 1, 1, 1, 1), -- Icebone Hauberk
(870005, 67144, 4.834, 1, 1, 1, 1), -- Pauldrons of Edward the Odd
(870005, 67145, 5.184, 1, 1, 1, 1), -- Blockade's Lost Shield
(870005, 67146, 3.705, 1, 1, 1, 1), -- Woundsplicer Handwraps
(870005, 67147, 3.977, 1, 1, 1, 1), -- Je'Tze's Sparkling Tiara
(870005, 67148, 4.992, 1, 1, 1, 1), -- Kilt of Trollish Dreams
(870005, 67149, 5.565, 1, 1, 1, 1), -- Heartbound Tome
(870005, 67150, 4.932, 1, 1, 1, 1), -- Arrowsinger Legguards
(870006, 52363, 5.633, 1, 1, 1, 1), -- Design: Flashing Carnelian
(870006, 52364, 2.654, 1, 1, 1, 1), -- Design: Stormy Zephyrite
(870006, 52365, 2.629, 1, 1, 1, 1), -- Design: Subtle Alicite
(870006, 52366, 2.586, 1, 1, 1, 1), -- Design: Defender's Nightstone
(870006, 52367, 5.324, 1, 1, 1, 1), -- Design: Guardian's Nightstone
(870006, 52368, 4.314, 1, 1, 1, 1), -- Design: Purified Nightstone
(870006, 52369, 4.86, 1, 1, 1, 1), -- Design: Retaliating Nightstone
(870006, 52370, 4.373, 1, 1, 1, 1), -- Design: Polished Hessonite
(870006, 52371, 4.789, 1, 1, 1, 1), -- Design: Inscribed Hessonite
(870006, 52372, 2.311, 1, 1, 1, 1), -- Design: Deadly Hessonite
(870006, 52373, 4.057, 1, 1, 1, 1), -- Design: Potent Hessonite
(870006, 52374, 2.255, 1, 1, 1, 1), -- Design: Fierce Hessonite
(870006, 52375, 1.65, 1, 1, 1, 1), -- Design: Deft Hessonite
(870006, 52376, 2.954, 1, 1, 1, 1), -- Design: Fine Hessonite
(870006, 52377, 4.213, 1, 1, 1, 1), -- Design: Keen Hessonite
(870006, 52378, 3.975, 1, 1, 1, 1), -- Design: Regal Jasper
(870006, 52379, 2.859, 1, 1, 1, 1), -- Design: Nimble Jasper
(870006, 52382, 3.207, 1, 1, 1, 1), -- Design: Piercing Jasper
(870006, 52383, 2.198, 1, 1, 1, 1), -- Design: Steady Jasper
(870006, 52385, 2.986, 1, 1, 1, 1), -- Design: Forceful Jasper
(870006, 52386, 2.981, 1, 1, 1, 1), -- Design: Lightning Jasper
(870006, 52388, 2.295, 1, 1, 1, 1), -- Design: Zen Jasper
(870006, 52494, 0.813, 1, 1, 1, 1), -- Design: Jeweler's Ruby Monocle
(870006, 52495, 0.821, 1, 1, 1, 1), -- Design: Jeweler's Sapphire Monocle
(870006, 52496, 0.56, 1, 1, 1, 1), -- Design: Jeweler's Amber Monocle
(870006, 68781, 1.979, 1, 1, 1, 1), -- Design: Agile Shadowspirit Diamond
(870006, 68782, 6.513, 1, 1, 1, 1), -- Design: Reverberating Shadowspirit Diamond
(870006, 68783, 3.038, 1, 1, 1, 1), -- Design: Burning Shadowspirit Diamond
(870006, 68787, 3.593, 1, 1, 1, 1), -- Formula: Enchant Bracer - Agility
(870006, 68788, 3.353, 1, 1, 1, 1), -- Formula: Enchant Bracer - Major Strength
(870006, 68789, 3.737, 1, 1, 1, 1), -- Formula: Enchant Bracer - Mighty Intellect
(870006, 69820, 0.49, 1, 1, 1, 1), -- Design: Reckless Hessonite
(59461, 59460, 0, 1, 1, 1, 1), -- Theresa's Booklight
(59461, 59461, 0, 1, 1, 1, 1), -- Fury of Angerforge
(59461, 59462, 0, 1, 1, 1, 1), -- Maimgor's Bite
(59461, 59463, 0, 1, 1, 1, 1), -- Maldo's Sword Cane
(59461, 59464, 0, 1, 1, 1, 1), -- Treads of Savage Beatings
(59461, 59465, 0, 1, 1, 1, 1), -- Corehammer's Riveted Girdle
(59461, 59467, 0, 1, 1, 1, 1), -- Hide of Chromaggus
(59461, 59468, 0, 1, 1, 1, 1), -- Shadowforge's Lightbound Smock
(59461, 63537, 0, 1, 1, 1, 1), -- Claws of Torment
(59461, 63538, 0, 1, 1, 1, 1); -- Claws of Agony
