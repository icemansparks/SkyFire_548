/* Project SkyFire - see LICENSE.md. */
#ifndef SKYFIRE_WANDERING_ISLE_TEXT_H
#define SKYFIRE_WANDERING_ISLE_TEXT_H
#include "Chat.h"
#include "Creature.h"
#include "CreatureTextMgr.h"
#include "Log.h"
#include "Player.h"
#include "WorldSession.h"

namespace WanderingIsle
{
// The sound of a creature_text line, 0 if it has none.
inline uint32 LineSound(uint32 entry, uint8 group, uint8 id)
{
    CreatureTextMap const& texts = sCreatureTextMgr->GetTextMap();
    CreatureTextMap::const_iterator const creature = texts.find(entry);
    if (creature == texts.end()) return 0;
    CreatureTextHolder::const_iterator const lines = creature->second.find(group);
    if (lines == creature->second.end()) return 0;
    for (CreatureTextEntry const& line : lines->second)
        if (line.id == id) return line.sound;
    return 0;
}

// Sends one creature_text line, in the player's language and with the line's sound, to the scene's owner only.
inline void SayTo(Creature* actor, Player* player, uint8 group, ChatMsg type = ChatMsg::CHAT_MSG_MONSTER_SAY,
    uint8 id = 0)
{
    if (!actor || !player) return;
    LocaleConstant const locale = player->GetSession()->GetSessionDbLocaleIndex();
    std::string text = sCreatureTextMgr->GetLocalizedChatString(actor->GetEntry(), group, id, locale);
    if (text.empty())
    {
        SF_LOG_ERROR("sql.sql", "WanderingIsle::SayTo: creature %u has no `creature_text` line %u in group %u.",
            actor->GetEntry(), uint32(id), uint32(group));
        return;
    }
    for (char const* token : { "$n", "$p" })
        for (size_t at = text.find(token); at != std::string::npos; at = text.find(token, at + player->GetName().size()))
            text.replace(at, 2, player->GetName());
    WorldPacket packet;
    ChatHandler::BuildChatPacket(packet, type, Language::LANG_UNIVERSAL, actor, player, text, 0, "", locale);
    player->SendDirectMessage(&packet);
    if (uint32 const sound = LineSound(actor->GetEntry(), group, id)) player->SendPlaySound(sound, true);
}
}
#endif
