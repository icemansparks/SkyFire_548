/*
 * This file is part of Project SkyFire https://www.projectskyfire.org.
 * See LICENSE.md file for Copyright information
 */
#ifndef SIEGE_OF_NIUZAO_TEMPLE_SAVE_DATA_H
#define SIEGE_OF_NIUZAO_TEMPLE_SAVE_DATA_H

#include <array>
#include <cstddef>
#include <cstdint>
#include <sstream>
#include <string>

// The instance save string: "N T " and one EncounterState number per boss.
namespace SiegeOfNiuzaoTempleSaveData
{
    // EncounterState values of InstanceScript.h
    constexpr std::uint32_t StateNotStarted = 0;
    constexpr std::uint32_t StateInProgress = 1;
    constexpr std::uint32_t StateToBeDecided = 5;

    inline std::string Write(std::string const& bossStates)
    {
        return "N T " + bossStates;
    }

    // Fills `states` only from a complete, valid string, so a truncated or corrupt one changes nothing.
    // A fight cut off by the save, and a boss that never spawned (TO_BE_DECIDED), load as not started.
    template<std::size_t N>
    bool Read(std::string const& data, std::array<std::uint32_t, N>& states)
    {
        std::istringstream stream(data);
        char head1 = 0;
        char head2 = 0;
        if (!(stream >> head1 >> head2) || head1 != 'N' || head2 != 'T')
            return false;

        std::array<std::uint32_t, N> read{};
        for (std::uint32_t& state : read)
        {
            if (!(stream >> state) || state > StateToBeDecided)
                return false;
            if (state == StateInProgress || state == StateToBeDecided)
                state = StateNotStarted;
        }

        if (!(stream >> std::ws).eof())
            return false;

        states = read;
        return true;
    }
}

#endif
