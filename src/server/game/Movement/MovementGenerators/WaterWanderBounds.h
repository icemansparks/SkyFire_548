/* Project SkyFire - see LICENSE.md. */
#ifndef SKYFIRE_WATER_WANDER_BOUNDS_H
#define SKYFIRE_WATER_WANDER_BOUNDS_H
#include <algorithm>
#include <cmath>
namespace Skyfire { namespace Movement
{
// Less water than this is waded through on the ground, not swum in.
constexpr float MinSwimDepth = 1.5f;

// Most templates that can walk can also swim, so the inhabit type does not tell a fish from a shore creature.
// The water at home does: a walker at home in shallow water wanders on the ground and may leave the water.
inline bool WandersInWater(bool canWalk, float homeSurface, float homeFloor)
{
    return !canWalk || homeSurface - homeFloor >= MinSwimDepth;
}

inline bool WaterWanderHeight(float homeZ, float homeSurface, float surface, float floor, float& z)
{
    if (!std::isfinite(homeZ) || !std::isfinite(homeSurface) || !std::isfinite(surface) ||
        !std::isfinite(floor) || floor <= -100000.0f || surface-floor < 0.1f) return false;
    // Keep the creature's depth rather than making it walk across the lake bed.
    float depth = std::max(0.0f,homeSurface-homeZ);
    z = std::max(floor+0.05f,std::min(surface,surface-depth));
    return true;
}
}}
#endif
