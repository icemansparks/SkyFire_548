/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

#ifndef DEF_OBSIDIAN_SANCTUM_H
#define DEF_OBSIDIAN_SANCTUM_H

enum DataTypes
{
    TYPE_SARTHARION_EVENT       = 1,
    TYPE_TENEBRON_PREKILLED     = 2,
    TYPE_SHADRON_PREKILLED      = 3,
    TYPE_VESPERON_PREKILLED     = 4,

    DATA_SARTHARION             = 10,
    DATA_TENEBRON               = 11,
    DATA_SHADRON                = 12,
    DATA_VESPERON               = 13,
    DATA_ACOLYTE_OF_SHADRON     = 14,
    DATA_ACOLYTE_OF_VESPERON    = 15
};

enum CreaturesIds
{
    NPC_SARTHARION              = 28860,
    NPC_TENEBRON                = 30452,
    NPC_SHADRON                 = 30451,
    NPC_VESPERON                = 30449,
    NPC_ACOLYTE_OF_SHADRON      = 31218,
    NPC_ACOLYTE_OF_VESPERON     = 31219,
    NPC_TWILIGHT_EGG            = 30882,
    NPC_SARTHARION_TWILIGHT_EGG = 31204
};

enum GameObjectIds
{
    GO_TWILIGHT_PORTAL          = 193988
};

enum TwilightSpells
{
    SPELL_TWILIGHT_SHIFT_ENTER       = 57620,   // enter phase. Player get this when click GO
    SPELL_TWILIGHT_SHIFT             = 57874,   // Twilight Shift Aura
    SPELL_TWILIGHT_SHIFT_REMOVAL_ALL = 61190,   // leave phase (probably version to make all leave)
    SPELL_TWILIGHT_RESIDUE           = 61885    // makes immune to shadow damage, applied when leave phase
};

#endif
