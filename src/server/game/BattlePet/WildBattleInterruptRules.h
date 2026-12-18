/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_WILD_BATTLE_INTERRUPT_RULES_H
#define SKYFIRE_WILD_BATTLE_INTERRUPT_RULES_H

// Pure rules of ending a wild pet battle on an attack, kept free of game headers so unit tests can include them.
namespace Skyfire::WildBattleInterrupt
{
    // Spell 132103 "Shielded": 3 seconds of 50% less damage taken after a pet battle was broken up.
    constexpr unsigned SPELL_PET_BATTLE_SHIELDED = 132103;

    // In 5.4.8 another player, or a unit a player controls, attacking someone in a running wild pet battle
    // ends that battle. Creatures are refused instead, the player's own units do not count, and a PvP pet
    // battle is not a wild one.
    constexpr bool AttackEndsBattle(bool battleRunning, bool pvpBattle, bool attackerControlledByPlayer, bool attackerIsOwnUnit)
    {
        return battleRunning && !pvpBattle && attackerControlledByPlayer && !attackerIsOwnUnit;
    }
}

#endif
