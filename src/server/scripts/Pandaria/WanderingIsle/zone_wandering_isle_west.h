/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_ZONE_WANDERING_ISLE_WEST_H
#define SKYFIRE_ZONE_WANDERING_ISLE_WEST_H

#include <cstdint>

// ChallengerFireVisibility
namespace WanderingIsle
{
inline std::uint8_t ChallengerFlameMask(bool incomplete, bool complete, bool rewarded,
    std::uint32_t red, std::uint32_t blue, std::uint32_t violet)
{
    if (complete || rewarded)
        return 7;
    if (!incomplete)
        return 0;
    return (red ? 1 : 0) | (blue ? 2 : 0) | (violet ? 4 : 0);
}
}

// FeFengQuestRules
namespace WanderingIsle
{
inline bool FeFengEnemy(std::uint32_t entry)
{
    return entry==55632 || entry==55633 || entry==57465 || entry==57466 || entry==55634;
}
inline bool JiMayAssist(bool ownerFighting, bool ownerVisible, bool hostile, bool targetAlive,
    bool targetPlayerControlled, std::uint32_t entry)
{
    return ownerFighting && ownerVisible && hostile && targetAlive && !targetPlayerControlled && FeFengEnemy(entry);
}
inline bool JiNeeded(bool island, bool alive, bool unfinishedHub)
{
    return island && alive && unfinishedHub;
}
class RukRocketClock
{
    std::uint32_t elapsed = 0;
    bool launched = false;
public:
    void Advance(std::uint32_t diff) { elapsed += diff; }
    bool Launch()
    {
        // Captured spawn 18:39:23.728, first movement 18:39:24.944.
        if (launched || elapsed<1216) return false;
        launched=true; return true;
    }
    bool Moving() const { return launched; }
    bool Expired() const { return elapsed>=8000; }
};
}

// DafengWindRules
namespace WanderingIsle
{
constexpr std::uint32_t WindHalfCycle=10850;
inline std::uint32_t WindPhase(std::uint32_t elapsed) { return elapsed%(2*WindHalfCycle); }
inline bool WindsCalm(std::uint32_t elapsed) { return WindPhase(elapsed)>=WindHalfCycle; }
inline bool GuideMayCross(std::uint32_t elapsed)
{
    auto phase=WindPhase(elapsed);
    // Both crossings began about 1.2 seconds into the recorded calm window.
    return phase>=WindHalfCycle+1200 && phase<WindHalfCycle+1700;
}
inline bool MayLocateDafeng(bool active,bool alive,bool visible,bool nearby,bool lineOfSight)
{
    return active && alive && visible && nearby && lineOfSight;
}
}

// SkiesCombatRules
namespace WanderingIsle
{
enum class SkiesPhase : std::uint32_t { Idle,Flying,Landing,Ground,Defeated };
constexpr std::uint32_t SkiesStunTime=12000,SkiesSweepTime=2500,SkiesLauncherCooldown=30000;
inline bool SkiesShouldStart(SkiesPhase phase,bool participantPresent)
{
    return phase==SkiesPhase::Idle && participantPresent;
}
inline bool SkiesLauncherAllowed(bool active,bool alive,bool visible,bool withinReach,bool ready,bool overhead,SkiesPhase phase)
{
    return active && alive && visible && withinReach && ready && overhead &&
        (phase==SkiesPhase::Idle || phase==SkiesPhase::Flying || phase==SkiesPhase::Landing);
}
inline bool SkiesLandingDue(std::uint32_t health,std::uint32_t maximum,std::uint32_t landings)
{
    return maximum && ((landings==0 && std::uint64_t(health)*100<std::uint64_t(maximum)*80) ||
        (landings==1 && std::uint64_t(health)*100<std::uint64_t(maximum)*30));
}
inline bool SkiesCreditAllowed(bool active,bool alive,bool visible,bool nearby,bool contributor)
{
    return active && alive && visible && nearby && contributor;
}
}

// BalloonSceneRules
namespace WanderingIsle
{
constexpr std::uint32_t BalloonQuest=29791, BalloonBoardCredit=56378, BalloonPainCredit=55939;
constexpr std::uint32_t BalloonFinishTime=214532;
constexpr std::int8_t BalloonPlayerSeat=0, BalloonAysaSeat=1, BalloonJiSeat=2;
inline bool BalloonCanStart(bool eligible,bool alive,bool aboard,bool crewReady) { return eligible && alive && aboard && crewReady; }
inline bool BalloonCanDiscover(bool eligible,bool alive,bool aboard,std::uint32_t leg) { return eligible && alive && aboard && leg>=3; }
struct BalloonPoint { float x,y,z; };
struct BalloonLeg { std::uint32_t at,duration,offset,count; };
static BalloonPoint const BalloonRoute[] = {
    { 934.23956000f,4571.04440000f,233.65158000f },
    { 1015.71530000f,4604.32900000f,216.54951000f },
    { 1056.44790000f,4658.65500000f,187.73737000f },
    { 1081.41850000f,4796.37500000f,157.66225000f },
    { 1091.84900000f,4926.61600000f,137.92683000f },
    { 1026.32810000f,5137.09700000f,138.05545000f },
    { 818.29340000f,5216.31000000f,134.63963000f },
    { 621.71530000f,5132.55660000f,142.15000000f },
    { 547.25520000f,5035.90620000f,130.49385000f },
    { 440.75174000f,4867.26100000f,117.57952000f },
    { 403.52084000f,4650.16300000f,81.13639000f },
    { 341.30383000f,4475.93500000f,75.50136000f },
    { 222.55730000f,4369.27250000f,93.21405000f },
    { 164.75868000f,4297.12600000f,112.24255000f },
    { 131.75174000f,4156.70750000f,124.63768000f },
    { 123.95139000f,4109.05220000f,124.63768000f },
    { 112.04688000f,3931.90450000f,128.34170000f },
    { 218.50000000f,3824.76900000f,137.57524000f },
    { 388.92360000f,3765.60500000f,159.46547000f },
    { 596.57117000f,3689.25340000f,183.04228000f },
    { 745.18580000f,3664.53220000f,194.04964000f },
};
static BalloonLeg const BalloonLegs[] = {
    { 0,44491,0,4 },
    { 44179,98889,4,4 },
    { 142990,42320,8,7 },
    { 185594,29142,15,6 },
};
// The words and sounds are `creature_text` rows; each speaker's groups follow the spoken order.
struct BalloonLine { std::uint32_t at,entry; std::uint8_t group; bool yell; };
static BalloonLine const BalloonLines[] = {
    { 93,56660,0,false },
    { 3307,56661,0,false },
    { 9734,56660,1,false },
    { 20202,56661,1,false },
    { 25818,56660,2,false },
    { 31434,56661,2,false },
    { 44289,56661,3,true },
    { 51511,56661,4,true },
    { 57533,56676,0,false },
    { 71199,56676,1,false },
    { 84849,56676,2,false },
    { 98499,56676,3,false },
    { 113350,56661,5,true },
    { 120183,56676,4,false },
    { 135065,56661,6,true },
    { 141898,56676,5,false },
    { 148716,56660,3,false },
    { 155143,56660,4,false },
    { 161586,56661,7,false },
    { 176063,56660,5,false },
    { 182490,56661,8,false },
    { 189713,56660,6,false },
    { 196967,56661,9,false },
    { 203394,56661,10,false },
};
}

#endif
