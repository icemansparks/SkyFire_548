-- Vendors whose only "browse goods" option never shows, such as Urtharo,
-- Weapon Merchant in Orgrimmar (3314, menu 1624): the world DB carries the
-- option with OptionIcon 1 but OptionType 0 and OptionNpcflag 0, as in TDB
-- 434.22011 ((1624,0,1,'I want to browse your goods.',3370,0,0,15595)).
-- Player::PrepareGossipMenu skips an option whose OptionNpcflag does not match
-- the creature's npcflag, so the menu shows its text and no way to the vendor
-- list. The working vendor options carry OptionType 3 (GOSSIP_OPTION_VENDOR)
-- and OptionNpcflag 128 (UNIT_NPC_FLAG_VENDOR).
-- Only menus of a vendor template that have no type-3 option yet, so no
-- vendor shows two browse lines; on a menu with several such options only
-- the first one is typed.
CREATE TEMPORARY TABLE `untyped_vendor_option`
SELECT o.`MenuID`, MIN(o.`OptionID`) AS `OptionID`
FROM `gossip_menu_option` o
WHERE o.`OptionIcon` = 1 AND o.`OptionType` = 0 AND o.`OptionNpcflag` = 0
  AND o.`MenuID` IN (SELECT `gossip_menu_id` FROM `creature_template` WHERE (`npcflag` & 128) = 128)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` p WHERE p.`MenuID` = o.`MenuID` AND p.`OptionType` = 3)
GROUP BY o.`MenuID`;

UPDATE `gossip_menu_option` o
JOIN `untyped_vendor_option` u ON u.`MenuID` = o.`MenuID` AND u.`OptionID` = o.`OptionID`
SET o.`OptionType` = 3, o.`OptionNpcflag` = 128;

DROP TEMPORARY TABLE `untyped_vendor_option`;
