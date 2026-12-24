/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_PROC_COOLDOWN_H
#define SKYFIRE_PROC_COOLDOWN_H

#include <cstdint>

// The shortest time between two procs of one aura. Times are getMSTime() values.
class ProcCooldown
{
public:
    // spell_proc_event overrides the client data. Its cooldown is in seconds, SpellAuraOptions.dbc has milliseconds.
    static std::uint32_t GetLength(std::uint32_t eventSeconds, std::uint32_t clientMilliseconds)
    {
        return eventSeconds ? eventSeconds * 1000 : clientMilliseconds;
    }

    void Start(std::uint32_t now, std::uint32_t length)
    {
        _start = now;
        _length = length;
    }

    void Reset() { _length = 0; }

    // The unsigned difference stays correct when the millisecond counter wraps.
    bool IsRunning(std::uint32_t now) const { return now - _start < _length; }

private:
    std::uint32_t _start = 0;
    std::uint32_t _length = 0;
};

#endif
