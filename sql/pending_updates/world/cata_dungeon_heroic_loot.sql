-- Heroic loot of Grim Batol and the Stonecore.
-- The core gives a creature the loot of its mode's own template and never falls back to the normal one.
-- The heroic templates (`difficulty_entry_1`) had no loot and no gold.
-- Bosses: their heroic items from the alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, which marks each row with its mode.
-- The 4.3.4 TDB has the same equipment for every one of them.
-- Trash: no 5.4.8 or 4.3.4 source has a separate heroic list, so the heroic template uses the normal template's list.
-- Gold, pickpocketing and skinning loot are the normal template's as well.
-- Left out: Strange Bloated Stomach (67495), a quest item the source has inside General Umbriss's equipment group, where it would
-- take the place of an item in one kill of six. The TDB does not have it there.

-- Trash
UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` = n.`difficulty_entry_1`
SET d.`lootid` = n.`lootid`, d.`mingold` = n.`mingold`, d.`maxgold` = n.`maxgold`,
    d.`pickpocketloot` = n.`pickpocketloot`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (
    39381, 39392, 39405, 39414, 39415, 39450, 39626, 39854, 39855, 39870, 39873, 39890, 39909, 39956,
    39962, 40166, 40167, 40268, 40270, 40272, 40273, 40290, 40291, 40306, 40448, 41073, 41095, 42428,
    42691, 42692, 42695, 42696, 42789, 42808, 42810, 43430, 43537
);

-- Bosses
UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` = n.`difficulty_entry_1`
SET d.`lootid` = d.`entry`, d.`mingold` = n.`mingold`, d.`maxgold` = n.`maxgold`,
    d.`pickpocketloot` = n.`pickpocketloot`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (
    39625, 40177, 40319, 40484, 42188, 42333, 43214, 43438
);

DELETE FROM `creature_loot_template` WHERE `entry` IN (
    48337, 48702, 48784, 48822, 49654, 49624, 49538, 49642);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(48784, 66927, -100, 1, 0, 1, 1), -- Drahga Shadowburner: Missive to Cho'gall
(49642, 52506, -100, 1, 0, 1, 1), -- Corborus: Elemental Goo
(48337, 56440, 0, 1, 1, 1, 1), -- General Umbriss: Skardyn's Grace
(48337, 56441, 0, 1, 1, 1, 1), -- General Umbriss: Modgud's Blade
(48337, 56442, 0, 1, 1, 1, 1), -- General Umbriss: Cursed Skardyn Vest
(48337, 56443, 0, 1, 1, 1, 1), -- General Umbriss: Wildhammer Riding Helm
(48337, 56444, 0, 1, 1, 1, 1), -- General Umbriss: Umbriss Band
(48702, 56445, 0, 1, 1, 1, 1), -- Forgemaster Throngus: Ring of Dun Algaz
(48702, 56446, 0, 1, 1, 1, 1), -- Forgemaster Throngus: Wand of Untainted Power
(48702, 56447, 0, 1, 1, 1, 1), -- Forgemaster Throngus: Belt of the Forgemaster
(48702, 56448, 0, 1, 1, 1, 1), -- Forgemaster Throngus: Dark Iron Chain Boots
(48702, 56449, 0, 1, 1, 1, 1), -- Forgemaster Throngus: Throngus's Finger
(48784, 56450, 0, 1, 1, 1, 1), -- Drahga Shadowburner: Azureborne Cloak
(48784, 56451, 0, 1, 1, 1, 1), -- Drahga Shadowburner: Red Scale Boots
(48784, 56452, 0, 1, 1, 1, 1), -- Drahga Shadowburner: Earthshape Pauldrons
(48784, 56453, 0, 1, 1, 1, 1), -- Drahga Shadowburner: Crimsonborne Bracers
(48784, 56454, 0, 1, 1, 1, 1), -- Drahga Shadowburner: Windwalker Blade
(48822, 52078, 100, 1, 0, 1, 1), -- Erudax: Chaos Orb
(48822, 56456, 0, 1, 1, 1, 1), -- Erudax: Wild Hammer
(48822, 56458, 0, 1, 1, 1, 1), -- Erudax: Mark of Khardros
(48822, 56459, 0, 1, 1, 1, 1), -- Erudax: Mace of Transformed Bone
(48822, 56461, 0, 1, 1, 1, 1), -- Erudax: Staff of Siphoned Essences
(48822, 56462, 0, 1, 1, 1, 1), -- Erudax: Gale of Shadows
(48822, 56463, 0, 1, 1, 1, 1), -- Erudax: Corrupted Egg Shell
(48822, 56455, 0, 1, 2, 1, 1), -- Erudax: Vest of Misshapen Hides
(48822, 56457, 0, 1, 2, 1, 1), -- Erudax: Circle of Bone
(48822, 56460, 0, 1, 2, 1, 1), -- Erudax: Crown of Enfeebled Bodies
(48822, 56464, 0, 1, 2, 1, 1), -- Erudax: Bracers of Umbral Mending
(49654, 56338, 0, 1, 1, 1, 1), -- Ozruk: Pendant of the Lightless Grotto
(49654, 56339, 0, 1, 1, 1, 1), -- Ozruk: Tendrils of Burrowing Dark
(49654, 56340, 0, 1, 1, 1, 1), -- Ozruk: Elementium Scale Bracers
(49654, 56341, 0, 1, 1, 1, 1), -- Ozruk: Belt of the Ringworm
(49654, 56342, 0, 1, 1, 1, 1), -- Ozruk: Sword of the Bottomless Pit
(49624, 52078, 100, 1, 0, 1, 1), -- High Priestess Azil: Chaos Orb
(49624, 56345, 0, 1, 1, 1, 1), -- High Priestess Azil: Magnetite Mirror
(49624, 56347, 0, 1, 1, 1, 1), -- High Priestess Azil: Leaden Despair
(49624, 56350, 0, 1, 1, 1, 1), -- High Priestess Azil: Book of Dark Prophecies
(49624, 56351, 0, 1, 1, 1, 1), -- High Priestess Azil: Tear of Blood
(49624, 56343, 0, 1, 2, 1, 1), -- High Priestess Azil: Darkling Staff
(49624, 56344, 0, 1, 2, 1, 1), -- High Priestess Azil: Helm of Numberless Shadows
(49624, 56346, 0, 1, 2, 1, 1), -- High Priestess Azil: Elementium Fang
(49624, 56348, 0, 1, 2, 1, 1), -- High Priestess Azil: Slippers of the Twilight Prophet
(49624, 56349, 0, 1, 2, 1, 1), -- High Priestess Azil: Prophet's Scepter
(49624, 56352, 0, 1, 2, 1, 1), -- High Priestess Azil: Cowl of the Unseen World
(49538, 63043, 0.7, 1, 0, 1, 1), -- Slabhide: Reins of the Vitreous Stone Drake
(49538, 56333, 0, 1, 1, 1, 1), -- Slabhide: Rose Quartz Band
(49538, 56334, 0, 1, 1, 1, 1), -- Slabhide: Deep Delving Gloves
(49538, 56335, 0, 1, 1, 1, 1), -- Slabhide: Quicksilver Blade
(49538, 56336, 0, 1, 1, 1, 1), -- Slabhide: Hematite Plate Gloves
(49538, 56337, 0, 1, 1, 1, 1), -- Slabhide: Stalagmite Dragon
(49642, 56328, 0, 1, 1, 1, 1), -- Corborus: Key to the Endless Chamber
(49642, 56329, 0, 1, 1, 1, 1), -- Corborus: Fist of Pained Senses
(49642, 56330, 0, 1, 1, 1, 1), -- Corborus: Cinnabar Shoulders
(49642, 56331, 0, 1, 1, 1, 1), -- Corborus: Dolomite Adorned Gloves
(49642, 56332, 0, 1, 1, 1, 1); -- Corborus: Phosphorescent Ring
