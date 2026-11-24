# Catn Yapper: moderation commands (short design)

**Why:** the user wants the bot to be the server's mod toolbox, customizable per server.

**Goals:** slash commands ban/unban, kick, mute/unmute (Discord timeout, max 28 days), warn/warnings/clearwarns,
purge (1-100, under 14 days, optional user filter), slowmode, lockdown/unlock (one channel or the whole server),
and /modsettings: log channel, DM-the-reason on/off, staff role that can still talk during a lockdown,
auto-mute after N warnings for a set time.

**Non-goals:** automatic chat filters (spam/word/invite), text-prefix versions of mod commands, a web dashboard.

**Constraints:** each command is visible to and usable by only members with the Discord permission it needs
(Ban Members, Kick Members, Moderate Members, Manage Messages, Manage Channels, Manage Server). Nobody can act on
themselves, the owner, the bot, or anyone with an equal or higher top role; the bot can't act above its own role.
Settings, warnings and lock state live in `mod.json` next to the bot, per server.

**Approaches:** (picked) slash commands in the existing bot, in their own `mod.js`, using Discord permissions.
Considered: text `!ban` commands (rejected: no user picker, easier to hit the wrong person); a separate bot
(rejected: second token and process for no gain).

**Calls I made:** lockdown denies @everyone Send Messages (+ threads) and restores each channel's exact previous
setting on unlock; the log channel is never locked; purge, warnings and settings replies are private;
the auto-mute repeats on every warning at or past the limit.
