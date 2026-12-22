-- 136 gameobject templates showed a stand-in or another object's model. They get their 5.4.8 display and size.
-- Values: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. 123 rows there come from client data of build
-- 14545 or later (four holiday objects by their identical siblings), the other 13 are the same in the TrinityCore 4.3.4 world DB.
-- 210213, 210214 and 210348 keep names from older objects: in 5.4.8 they are two Krasarang Wilds gravestones and a fishing pole.
-- Every display is in the 5.4.8 client's GameObjectDisplayInfo.dbc.
-- Rerunnable: an UPDATE only touches a row that still has the old display.

-- from 5.4.8 client data
UPDATE `gameobject_template` SET `displayId` = 10530, `size` = 1.5 WHERE `entry` = 180208 AND `displayId` = 4152; -- Grom's Forsaken Tribute: candleblack01_nocol
UPDATE `gameobject_template` SET `displayId` = 10531, `size` = 0.08 WHERE `entry` = 180209 AND `displayId` = 6312; -- Grom's Tauren Tribute: taurentotem09_nocol
UPDATE `gameobject_template` SET `displayId` = 8532, `size` = 1 WHERE `entry` = 180212 AND `displayId` = 8517; -- Grom's Blood Elf Tribute: be_bottle04_nocollision
UPDATE `gameobject_template` SET `displayId` = 9790, `size` = 1 WHERE `entry` = 180859 AND `displayId` = 6543; -- Cluster Launcher: g_fireworklauncher02_nocollision
UPDATE `gameobject_template` SET `displayId` = 10479, `size` = 1 WHERE `entry` = 194277 AND `displayId` = 8620; -- Ironforge Banner: tournament_banner_dwarf02_nocol
UPDATE `gameobject_template` SET `displayId` = 10477, `size` = 1 WHERE `entry` = 194280 AND `displayId` = 8617; -- Exodar Banner: tournament_banner_draenei02_nocol
UPDATE `gameobject_template` SET `displayId` = 10476, `size` = 1 WHERE `entry` = 194282 AND `displayId` = 8616; -- Darnassus Banner: tournament_banner_nelf02_nocol
UPDATE `gameobject_template` SET `displayId` = 10484, `size` = 1 WHERE `entry` = 194283 AND `displayId` = 8624; -- Thunder Bluff Banner: tournament_banner_tauren02_nocol
UPDATE `gameobject_template` SET `displayId` = 11026, `size` = 1 WHERE `entry` = 209989 AND `displayId` = 11025; -- Wu-Song Ale: pa_keg_04u
UPDATE `gameobject_template` SET `displayId` = 11113, `size` = 3 WHERE `entry` = 210213 AND `displayId` = 6548; -- New Year Horde Hanging Banner 02: pa_gravestone_03
UPDATE `gameobject_template` SET `displayId` = 11114, `size` = 3 WHERE `entry` = 210214 AND `displayId` = 6549; -- New Year Alliance Standing Banner: pa_gravestone_05
UPDATE `gameobject_template` SET `displayId` = 11174, `size` = 1 WHERE `entry` = 210348 AND `displayId` = 1667; -- Floating Purple Crystal Broken 01: misc_2h_twigfishingpole_a_01
UPDATE `gameobject_template` SET `displayId` = 327, `size` = 1 WHERE `entry` IN (210527,210533,210535) AND `displayId` = 474; -- Northeast Oubliette Shackle and others: g_jewelred
UPDATE `gameobject_template` SET `displayId` = 328, `size` = 1 WHERE `entry` = 210931 AND `displayId` = 474; -- Dak Dak's Altar: warlockshrine
UPDATE `gameobject_template` SET `displayId` = 11356, `size` = 1 WHERE `entry` = 211026 AND `displayId` = 10; -- Stolen Tools: pa_tools_pickaxe
UPDATE `gameobject_template` SET `displayId` = 7871, `size` = 1 WHERE `entry` IN (211275,211276) AND `displayId` = 474; -- Ko Ko's Altar and others: kitchenknife
UPDATE `gameobject_template` SET `displayId` = 11449, `size` = 0.5 WHERE `entry` = 211399 AND `displayId` = 11496; -- Broken Bamboo Stalk: tu_bamboobroken02b
UPDATE `gameobject_template` SET `displayId` = 11377, `size` = 1 WHERE `entry` = 212003 AND `displayId` = 474; -- Yaungol Oil Barrel: yakmen_barrel_01
UPDATE `gameobject_template` SET `displayId` = 11756, `size` = 0.188 WHERE `entry` = 212388 AND `displayId` = 2350; -- Scroll of Auspice: pa_easttemple_room_scrolls_07
UPDATE `gameobject_template` SET `displayId` = 11775, `size` = 0.35 WHERE `entry` IN (212527,214159) AND `displayId` = 2350; -- Hozen in the Mist and others: pa_book_unbound_04
UPDATE `gameobject_template` SET `displayId` = 11587, `size` = 0.35 WHERE `entry` IN (212528,214154,214155,214156,214157) AND `displayId` = 2350; -- Fish Tales and others: pa_book_07
UPDATE `gameobject_template` SET `displayId` = 11212, `size` = 0.5 WHERE `entry` = 212529 AND `displayId` = 2350; -- The Dark Heart of the Mogu: pa_scroll_05
UPDATE `gameobject_template` SET `displayId` = 11777, `size` = 0.5 WHERE `entry` = 212531 AND `displayId` = 2350; -- What Is Worth Fighting For: pa_book_wooden_02
UPDATE `gameobject_template` SET `displayId` = 11015, `size` = 0.5 WHERE `entry` = 212534 AND `displayId` = 2350; -- The Song of the Yaungol: pa_scroll_07
UPDATE `gameobject_template` SET `displayId` = 20, `size` = 0.8 WHERE `entry` = 212742 AND `displayId` = 2350; -- Fresh Dirt: dirtmound01
UPDATE `gameobject_template` SET `displayId` = 10817, `size` = 1.25 WHERE `entry` = 212744 AND `displayId` = 2350; -- Whitepetal Reeds: pa_bamboocluster
UPDATE `gameobject_template` SET `displayId` = 12014, `size` = 1 WHERE `entry` = 213319 AND `displayId` = 2350; -- Amber Pot: mantid_pollencollector_basket_01
UPDATE `gameobject_template` SET `displayId` = 11072, `size` = 0.5 WHERE `entry` = 213365 AND `displayId` = 2350; -- Stolen Mistfall Keg: pa_keg_16u
UPDATE `gameobject_template` SET `displayId` = 12816, `size` = 1 WHERE `entry` = 213411 AND `displayId` = 2350; -- Amber: pa_scroll_wooden_huge_03
UPDATE `gameobject_template` SET `displayId` = 5743, `size` = 1 WHERE `entry` = 213454 AND `displayId` = 2350; -- Soggy's Footlocker: chest01b
UPDATE `gameobject_template` SET `displayId` = 5, `size` = 0.25 WHERE `entry` = 213765 AND `displayId` = 474; -- Tablet of Ren Yun: trolltablet
UPDATE `gameobject_template` SET `displayId` = 12164, `size` = 1 WHERE `entry` = 213768 AND `displayId` = 474; -- Hozen Warrior Spear: misc_1h_pygmy_a_01
UPDATE `gameobject_template` SET `displayId` = 10313, `size` = 1 WHERE `entry` = 213769 AND `displayId` = 474; -- Hozen Treasure Cache: treasurechest02
UPDATE `gameobject_template` SET `displayId` = 12772, `size` = 1 WHERE `entry` = 213960 AND `displayId` = 474; -- Yaungol Fire Carrier: club1htorcha_doodad
UPDATE `gameobject_template` SET `displayId` = 12276, `size` = 1 WHERE `entry` = 213964 AND `displayId` = 2350; -- Malik's Stalwart Spear: mantid_polearm_2h_01
UPDATE `gameobject_template` SET `displayId` = 11646, `size` = 0.5 WHERE `entry` = 213966 AND `displayId` = 2350; -- Amber Encased Necklace: mz_amberpiece01
UPDATE `gameobject_template` SET `displayId` = 12277, `size` = 1 WHERE `entry` = 213967 AND `displayId` = 474; -- Blade of the Prime: mantid_sword_1h_01
UPDATE `gameobject_template` SET `displayId` = 12679, `size` = 1 WHERE `entry` = 213968 AND `displayId` = 2350; -- Swarming Cleaver of Ka'roz: mantid_sword_2h_01
UPDATE `gameobject_template` SET `displayId` = 12278, `size` = 1 WHERE `entry` = 213969 AND `displayId` = 474; -- Dissector's Staff of Mutation: mantid_staff_2h_01
UPDATE `gameobject_template` SET `displayId` = 12688, `size` = 0.4 WHERE `entry` = 213970 AND `displayId` = 2350; -- Bloodsoaked Chitin Fragment: mantid_bodyparts_pincer
UPDATE `gameobject_template` SET `displayId` = 11779, `size` = 0.4 WHERE `entry` IN (214120,214121,214122,214123) AND `displayId` = 2350; -- Trapped in a Strange Land and others: pa_book_unbound_07
UPDATE `gameobject_template` SET `displayId` = 11777, `size` = 0.3 WHERE `entry` IN (214124,214125,214126,214127,214128) AND `displayId` = 2350; -- Pandaren Fighting Tactics and others: pa_book_wooden_02
UPDATE `gameobject_template` SET `displayId` = 11212, `size` = 0.75 WHERE `entry` IN (214133,214134,214135,214136) AND `displayId` = 2350; -- Valley of the Emperors and others: pa_scroll_05
UPDATE `gameobject_template` SET `displayId` = 11775, `size` = 0.3 WHERE `entry` = 214158 AND `displayId` = 2350; -- The Hozen Ravage: pa_book_unbound_04
UPDATE `gameobject_template` SET `displayId` = 11775, `size` = 0.4 WHERE `entry` = 214160 AND `displayId` = 2350; -- Hozen Speech: pa_book_unbound_04
UPDATE `gameobject_template` SET `displayId` = 11775, `size` = 0.375 WHERE `entry` = 214161 AND `displayId` = 2350; -- Embracing the Passions: pa_book_unbound_04
UPDATE `gameobject_template` SET `displayId` = 11354, `size` = 1 WHERE `entry` = 214175 AND `displayId` = 474; -- Bag of Wu Kao Supplies: pa_sack_05
UPDATE `gameobject_template` SET `displayId` = 11843, `size` = 1 WHERE `entry` = 214186 AND `displayId` = 474; -- Edicts of the Thunder King: mogu_standard_01
UPDATE `gameobject_template` SET `displayId` = 12763, `size` = 1 WHERE `entry` = 214193 AND `displayId` = 474; -- Pandaren Tea Set: pa_food_tea_01
UPDATE `gameobject_template` SET `displayId` = 11297, `size` = 1 WHERE `entry` = 214194 AND `displayId` = 474; -- Pandaren Game Board: pa_game_tiles02
UPDATE `gameobject_template` SET `displayId` = 10764, `size` = 1 WHERE `entry` = 214199 AND `displayId` = 474; -- Gold-Inlaid Porcelain Funerary Figurine: pa_crate_01
UPDATE `gameobject_template` SET `displayId` = 11563, `size` = 1 WHERE `entry` = 214200 AND `displayId` = 474; -- Apothecary Tins of Yao Firmpaw: pa_crate_02
UPDATE `gameobject_template` SET `displayId` = 12417, `size` = 1 WHERE `entry` = 214341 AND `displayId` = 474; -- Pheromone Mine: mantid_bomb_purple
UPDATE `gameobject_template` SET `displayId` = 288, `size` = 1.5 WHERE `entry` = 214439 AND `displayId` = 474; -- Barrel of Banana Infused Rum: barrel02
UPDATE `gameobject_template` SET `displayId` = 9572, `size` = 0.5 WHERE `entry` = 214862 AND `displayId` = 2350; -- Hatchling Poop: worgen_poodad_horse
UPDATE `gameobject_template` SET `displayId` = 2614, `size` = 0.5 WHERE `entry` = 214985 AND `displayId` = 474; -- Gold Coins: goldpilesmall01
UPDATE `gameobject_template` SET `displayId` = 6404, `size` = 1 WHERE `entry` IN (215873,215874,215875,215876,215877,215879,215880,215881,215884,215886,215889,215891,215892,215894,215895,215897,215898,215899,215900,215902,215903,215904,215905,215906,215907,215908,215914,215915) AND `displayId` = 474; -- Candy Bucket and others: g_candybucket_01
UPDATE `gameobject_template` SET `displayId` = 9510, `size` = 1 WHERE `entry` IN (215917,215939,215940) AND `displayId` = 474; -- Twin Steins of Brewfather Quan Tou Kuo and others: invisible
UPDATE `gameobject_template` SET `displayId` = 7146, `size` = 1 WHERE `entry` IN (216057,216058) AND `displayId` = 12658; -- Portal to Vale of Eternal Blossoms: mageportal_shattrath
UPDATE `gameobject_template` SET `displayId` = 472, `size` = 1 WHERE `entry` = 216231 AND `displayId` = 474; -- Powder Magazine: g_barrelexplode
UPDATE `gameobject_template` SET `displayId` = 11644, `size` = 1 WHERE `entry` = 216360 AND `displayId` = 474; -- Untamed Amber: mz_amberpiece02
UPDATE `gameobject_template` SET `displayId` = 11364, `size` = 1 WHERE `entry` = 216362 AND `displayId` = 474; -- A Keg of Metal Brew: pa_keg_14
UPDATE `gameobject_template` SET `displayId` = 12789, `size` = 0.3 WHERE `entry` = 216664 AND `displayId` = 474; -- Weathered Journal: pa_book_open_01
UPDATE `gameobject_template` SET `displayId` = 10315, `size` = 0.5 WHERE `entry` = 216837 AND `displayId` = 474; -- Wrathion's Jewel Chest: treasurechest04
UPDATE `gameobject_template` SET `displayId` = 7734, `size` = 0.5 WHERE `entry` IN (217845,217846,217847,217848,217849,217850) AND `displayId` = 474; -- Midsummer Bonfire: summerfest_bonfire_base_01
UPDATE `gameobject_template` SET `displayId` = 7734, `size` = 1 WHERE `entry` IN (217851,217852) AND `displayId` = 474; -- Alliance Bonfire and others: summerfest_bonfire_base_01
UPDATE `gameobject_template` SET `displayId` = 9233, `size` = 0.75 WHERE `entry` = 220819 AND `displayId` = 474; -- Spirit Chest: ic_citadel_chest
UPDATE `gameobject_template` SET `displayId` = 12430, `size` = 0.5 WHERE `entry` = 221545 AND `displayId` = 474; -- Golden Lotus: bush_goldenlotus
UPDATE `gameobject_template` SET `displayId` = 4451, `size` = 1.25 WHERE `entry` = 222768 AND `displayId` = 474; -- Zarhym's Body: lightskeletonlaying01

-- the 4.3.4 world DB has the same values
UPDATE `gameobject_template` SET `displayId` = 212, `size` = 0.1 WHERE `entry` = 148500 AND `displayId` = 3711; -- Suzi Test Object 1: serpentstatue02
UPDATE `gameobject_template` SET `displayId` = 3614, `size` = 1 WHERE `entry` = 175339 AND `displayId` = 3613; -- Doodad_SmallPortcullis04: smallportcullis
UPDATE `gameobject_template` SET `displayId` = 3614, `size` = 1 WHERE `entry` = 175340 AND `displayId` = 3613; -- Doodad_SmallPortcullis03: smallportcullis
UPDATE `gameobject_template` SET `displayId` = 3614, `size` = 1 WHERE `entry` = 175341 AND `displayId` = 3613; -- Doodad_SmallPortcullis02: smallportcullis
UPDATE `gameobject_template` SET `displayId` = 477, `size` = 1 WHERE `entry` = 175622 AND `displayId` = 0; -- Rookery Egg Spawner: g_dragoneggblack
UPDATE `gameobject_template` SET `displayId` = 327, `size` = 4 WHERE `entry` = 179675 AND `displayId` = 299; -- Warlock Mount Quest Portal Spell Focus: g_jewelred
UPDATE `gameobject_template` SET `displayId` = 6035, `size` = 1 WHERE `entry` = 179971 AND `displayId` = 1727; -- Elf Crate 01: elfcrate01
UPDATE `gameobject_template` SET `displayId` = 2091, `size` = 1 WHERE `entry` = 181751 AND `displayId` = 2190; -- Remote Mail Terminal: g_gnometerminal
UPDATE `gameobject_template` SET `displayId` = 7253, `size` = 1 WHERE `entry` = 185001 AND `displayId` = 5212; -- Shadow Council Tent 01: shadowcouncil_tent01
UPDATE `gameobject_template` SET `displayId` = 7254, `size` = 1 WHERE `entry` = 185002 AND `displayId` = 5212; -- Shadow Council Tent 02: shadowcouncil_tent02
UPDATE `gameobject_template` SET `displayId` = 7255, `size` = 1 WHERE `entry` = 185003 AND `displayId` = 5212; -- Shadow Council Torch: shadowcouncil_torch
UPDATE `gameobject_template` SET `displayId` = 5811, `size` = 1 WHERE `entry` = 194110 AND `displayId` = 0; -- Auberdine Moonwell: g_jewelblack
UPDATE `gameobject_template` SET `displayId` = 10588, `size` = 4 WHERE `entry` = 208045 AND `displayId` = 10314; -- Cache of the Broodmother: twilightshammer_chest
