/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "HostileRefManager.h"
#include "ObjectAccessor.h"
#include "PassiveAI.h"
#include "Pet.h"
#include "Player.h"
#include "TemporarySummon.h"
#include "ThreatManager.h"
#include "Vehicle.h"

// Lunk's Adventure (27959, 27983): Lunk follows a player on the quest and sits on the prey the player wears down,
// so that it need not be killed.

enum LunksAdventure
{
    NPC_GLASSWEB_SPIDER         = 5856,
    NPC_DARK_IRON_STEAMSMITH    = 5840,
    NPC_LUNK_SPIDERS            = 47281,
    NPC_LUNK_STEAMSMITHS        = 47333,
    QUEST_LUNK_SPIDERS          = 27959,
    QUEST_LUNK_STEAMSMITHS      = 27983,
    SPELL_SUMMON_LUNK_SPIDERS   = 88166,
    SPELL_SUMMON_LUNK_STEAMSMITHS = 88292,
    SPELL_TUMMY_VENOM           = 88154,
    SPELL_HOLDING_LOOT          = 88320,
    SPELL_SLEEP_VISUAL_FLAVOR   = 34664,

    SAY_STEAMSMITH_ASLEEP       = 0,
    SAY_SPIDERS_RIDE            = 0,
    SAY_SPIDERS_DONE            = 1,
    SAY_STEAMSMITHS_DONE        = 0,

    EVENT_CHECK_OWNER           = 1,
    EVENT_SLEEP,
    EVENT_SAY_CAUGHT,
    EVENT_CREDIT
};

struct LunkVariant
{
    uint32 Entry;
    uint32 Quest;
    uint32 Prey;
    uint32 SummonSpell;
    uint32 CreditSpell;
    uint32 CreditDelay;                                     // ms from the catch, 5.4.8 action lists 5856000, 5840000
    uint8 SayDone;
};

static LunkVariant const LunkVariants[] =
{
    { NPC_LUNK_SPIDERS, QUEST_LUNK_SPIDERS, NPC_GLASSWEB_SPIDER, SPELL_SUMMON_LUNK_SPIDERS, SPELL_TUMMY_VENOM, 6000, SAY_SPIDERS_DONE },
    { NPC_LUNK_STEAMSMITHS, QUEST_LUNK_STEAMSMITHS, NPC_DARK_IRON_STEAMSMITH, SPELL_SUMMON_LUNK_STEAMSMITHS, SPELL_HOLDING_LOOT, 6500, SAY_STEAMSMITHS_DONE }
};

class npc_lunk_follower : public CreatureScript
{
public:
    npc_lunk_follower() : CreatureScript("npc_lunk_follower") { }

    struct npc_lunk_followerAI : public PassiveAI
    {
        npc_lunk_followerAI(Creature* creature, LunkVariant const& variant) : PassiveAI(creature), _variant(variant), _preyGuid(0), _leaving(false) { }

        void IsSummonedBy(Unit* summoner) OVERRIDE
        {
            // The spell's summon properties are not applied, so nothing else replaces an earlier Lunk of this player.
            std::list<TempSummon*> const summons = summoner->GetSummons();
            for (std::list<TempSummon*>::const_iterator itr = summons.begin(); itr != summons.end(); ++itr)
                if (*itr != me && (*itr)->GetEntry() == me->GetEntry())
                    (*itr)->DespawnOrUnsummon(1);

            me->setActive(true);                            // the player can leave his grid behind in one teleport
            me->SetWalk(false);
            Follow(summoner);
            _events.ScheduleEvent(EVENT_CHECK_OWNER, 1000);
        }

        void EnterEvadeMode() OVERRIDE { }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (_leaving)
                return;

            Player* owner = GetOwner();
            if (!owner)
            {
                Leave(0);
                return;
            }

            _events.Update(diff);
            while (uint32 eventId = _events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_CHECK_OWNER:
                        if (!CheckOwner(owner))
                            return;
                        _events.ScheduleEvent(EVENT_CHECK_OWNER, 1000);
                        break;
                    case EVENT_SLEEP:
                        if (Creature* prey = GetPrey())
                            prey->CastSpell(prey, SPELL_SLEEP_VISUAL_FLAVOR, true);
                        break;
                    case EVENT_SAY_CAUGHT:
                        if (_variant.Prey == NPC_GLASSWEB_SPIDER)
                            Talk(SAY_SPIDERS_RIDE);
                        else if (Creature* prey = GetPrey())
                            prey->AI()->Talk(SAY_STEAMSMITH_ASLEEP);
                        break;
                    case EVENT_CREDIT:
                        me->CastSpell(me, _variant.CreditSpell, true);
                        me->ExitVehicle();
                        Talk(_variant.SayDone);
                        _preyGuid = 0;
                        Follow(owner);
                        break;
                }
            }

            if (!_preyGuid && owner->GetQuestStatus(_variant.Quest) == QUEST_STATUS_INCOMPLETE)
                if (Creature* prey = FindPrey(owner))
                    Catch(prey);
        }

    private:
        Player* GetOwner() const
        {
            TempSummon* summon = me->ToTempSummon();
            Player* owner = summon ? ObjectAccessor::FindPlayer(summon->GetSummonerGUID()) : NULL;
            return owner && owner->IsInMap(me) ? owner : NULL;
        }

        Creature* GetPrey() const
        {
            Creature* prey = ObjectAccessor::GetCreature(*me, _preyGuid);
            return prey && prey->IsAlive() ? prey : NULL;
        }

        void Leave(uint32 delay)
        {
            _leaving = true;
            me->ExitVehicle();
            me->DespawnOrUnsummon(delay);
        }

        void Follow(Unit* owner)
        {
            me->GetMotionMaster()->Clear();
            me->GetMotionMaster()->MoveFollow(owner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
        }

        bool CheckOwner(Player* owner)
        {
            QuestStatus const status = owner->GetQuestStatus(_variant.Quest);
            if (status != QUEST_STATUS_INCOMPLETE && status != QUEST_STATUS_COMPLETE)
            {
                // Abandoning the quest leaves the aura on the player, and spell_area skips a player who has it.
                owner->RemoveAurasDueToSpell(_variant.SummonSpell);
                Leave(2000);
                return false;
            }

            if (!owner->HasAura(_variant.SummonSpell))
            {
                Leave(0);
                return false;
            }

            if (!_preyGuid && !me->IsWithinDistInMap(owner, 50.0f))
            {
                me->NearTeleportTo(owner->GetPositionX(), owner->GetPositionY(), owner->GetPositionZ(), owner->GetOrientation());
                Follow(owner);
            }
            return true;
        }

        Creature* FindPreyFighting(Unit* unit) const
        {
            for (HostileReference* ref = unit->getHostileRefManager().getFirst(); ref; ref = ref->next())
                if (Creature* creature = ref->GetSource()->GetOwner()->ToCreature())
                    if (creature->GetEntry() == _variant.Prey && creature->IsAlive() && creature->GetHealthPct() <= 50.0f &&
                        !creature->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC) && me->IsWithinDistInMap(creature, 50.0f))
                        return creature;
            return NULL;
        }

        Creature* FindPrey(Player* owner) const
        {
            if (Creature* prey = FindPreyFighting(owner))
                return prey;
            if (Pet* pet = owner->GetPet())
                return FindPreyFighting(pet);
            return NULL;
        }

        void Catch(Creature* prey)
        {
            _preyGuid = prey->GetGUID();

            // No evade: that would heal the prey and send it home.
            prey->SetReactState(REACT_PASSIVE);
            prey->RemoveAllAuras();
            prey->DeleteThreatList();
            prey->CombatStop(true);
            prey->GetMotionMaster()->Clear();
            prey->GetMotionMaster()->MoveIdle();
            prey->StopMoving();

            me->GetMotionMaster()->Clear();
            if (_variant.Prey == NPC_DARK_IRON_STEAMSMITH)
            {
                me->EnterVehicle(prey, 0);
                _events.ScheduleEvent(EVENT_SLEEP, 500);
                _events.ScheduleEvent(EVENT_SAY_CAUGHT, 2500);
            }
            else
            {
                // The spider's vehicle (584) has no seat to board.
                me->GetMotionMaster()->MoveJump(prey->GetPositionX(), prey->GetPositionY(), prey->GetPositionZ(), 10.0f, 10.0f);
                _events.ScheduleEvent(EVENT_SAY_CAUGHT, 2000);
            }
            _events.ScheduleEvent(EVENT_CREDIT, _variant.CreditDelay);

            // The prey's SmartAI clears the flags once it is gone. Its despawn is set now, so that it never stays
            // immune when Lunk leaves early.
            prey->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);
            prey->DespawnOrUnsummon(_variant.CreditDelay + 2000);
        }

        LunkVariant const& _variant;
        EventMap _events;
        uint64 _preyGuid;
        bool _leaving;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        for (LunkVariant const& variant : LunkVariants)
            if (variant.Entry == creature->GetEntry())
                return new npc_lunk_followerAI(creature, variant);
        return NULL;
    }
};

// The summon aura is saved with the player and Lunk is not: a login with the aura but without him summons him again.
class player_lunk_follower : public PlayerScript
{
public:
    player_lunk_follower() : PlayerScript("player_lunk_follower") { }

    void OnLogin(Player* player, bool /*firstLogin*/) OVERRIDE
    {
        for (LunkVariant const& variant : LunkVariants)
        {
            if (!player->HasAura(variant.SummonSpell))
                continue;

            std::list<TempSummon*> lunks;
            player->GetSummons(lunks, variant.Entry);
            if (!lunks.empty())
                continue;

            player->RemoveAurasDueToSpell(variant.SummonSpell);
            player->CastSpell(player, variant.SummonSpell, true);
        }
    }
};

void AddSC_searing_gorge()
{
    new npc_lunk_follower();
    new player_lunk_follower();
}
