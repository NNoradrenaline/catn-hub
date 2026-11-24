// Moderation slash commands. Each one is shown to, and usable by, only members who hold the Discord permission
// a mod would need to do the same thing by hand. Per-server settings, warnings and lockdown state live in mod.json.
const fs = require("fs");
const path = require("path");
const { SlashCommandBuilder, PermissionFlagsBits: P, EmbedBuilder, ChannelType, escapeMarkdown } = require("discord.js");

const FILE = process.env.MOD_FILE || path.join(__dirname, "mod.json");
const COLOR = 0x8f70ec;
const MAX_MUTE = 28 * 86400000; // Discord's timeout limit
const PURGE_AGE = 14 * 86400000 - 60000; // Discord refuses to bulk-delete anything older than 14 days
const DEFAULTS = { logChannel: null, dm: true, staffRole: null, warnLimit: 0, warnMute: "1h", warns: {}, locks: {} };
// What a lockdown takes away from @everyone, and gives the staff role back.
const LOCK_PERMS = ["SendMessages", "SendMessagesInThreads", "CreatePublicThreads", "CreatePrivateThreads"];
const STAFF_PERMS = ["SendMessages", "SendMessagesInThreads"];
const LOCKABLE = [ChannelType.GuildText, ChannelType.GuildAnnouncement, ChannelType.GuildForum];

// --- storage: loaded once, written whole after every change (atomic rename, so a crash can't half-write it) ---
let DB = null;
function settings(gid) {
  if (!DB) {
    try { DB = JSON.parse(fs.readFileSync(FILE, "utf8")); } catch (e) { DB = {}; }
  }
  DB[gid] = Object.assign({}, DEFAULTS, { warns: {}, locks: {} }, DB[gid]);
  return DB[gid];
}
function save() {
  fs.writeFileSync(FILE + ".tmp", JSON.stringify(DB, null, 1));
  fs.renameSync(FILE + ".tmp", FILE);
}

// --- pure helpers ---
const UNITS = { s: 1e3, m: 6e4, h: 36e5, d: 864e5, w: 6048e5 };
// "10m", "1h30m", "2d", "1w"; a bare number means minutes. Returns ms, or null if it can't be read.
function parseDuration(s) {
  const t = String(s || "").trim().toLowerCase().replace(/\s+/g, "");
  if (/^\d+$/.test(t)) return Number(t) > 0 ? Number(t) * UNITS.m : null;
  if (!/^(\d+[smhdw])+$/.test(t)) return null;
  let ms = 0;
  for (const [, n, u] of t.matchAll(/(\d+)([smhdw])/g)) ms += Number(n) * UNITS[u];
  return ms > 0 ? ms : null;
}
function fmtDuration(ms) {
  const out = [];
  for (const [u, n] of [["d", 864e5], ["h", 36e5], ["m", 6e4], ["s", 1e3]]) {
    if (ms >= n) { out.push(Math.floor(ms / n) + u); ms %= n; }
  }
  return out.join(" ") || "0s";
}
// Why this action is not allowed, or null. Positions are each member's highest role; targetTop null = not a member.
function blockReason({ actorId, actorTop, targetId, targetTop, botId, botTop, ownerId }) {
  if (targetId === actorId) return "You can't do that to yourself.";
  if (targetId === botId) return "I won't do that to myself.";
  if (targetId === ownerId) return "That's the server owner.";
  if (targetTop == null) return null;
  if (actorId !== ownerId && targetTop >= actorTop) return "Their highest role is the same as or above yours.";
  if (targetTop >= botTop) return "Their highest role is the same as or above mine. Move my role higher in Server Settings > Roles.";
  return null;
}
// An overwrite's state for one permission: true allowed, false denied, null not set.
const owState = (ow, perm) => (!ow ? null : ow.allow.has(perm) ? true : ow.deny.has(perm) ? false : null);
const snapshot = (ow, perms) => Object.fromEntries(perms.map((p) => [p, owState(ow, p)]));
const fill = (perms, v) => Object.fromEntries(perms.map((p) => [p, v]));

// --- commands ---
const cmd = (name, desc, perm) => new SlashCommandBuilder().setName(name).setDescription(desc).setDefaultMemberPermissions(perm).setDMPermission(false);
const userOpt = (o) => o.setName("user").setDescription("Who").setRequired(true);
const reasonOpt = (req) => (o) => o.setName("reason").setDescription("Why (goes in the log, and to them if DMs are on)").setMaxLength(400).setRequired(req);
const scopeOpt = (o) => o.setName("where").setDescription("This channel (default) or every channel").addChoices({ name: "this channel", value: "channel" }, { name: "whole server", value: "server" });

const PERM = {
  ban: P.BanMembers, unban: P.BanMembers, kick: P.KickMembers,
  mute: P.ModerateMembers, unmute: P.ModerateMembers, warn: P.ModerateMembers, warnings: P.ModerateMembers, clearwarns: P.ModerateMembers,
  purge: P.ManageMessages, slowmode: P.ManageChannels, lockdown: P.ManageChannels, unlock: P.ManageChannels, modsettings: P.ManageGuild,
};
const PERM_NAME = { [P.BanMembers]: "Ban Members", [P.KickMembers]: "Kick Members", [P.ModerateMembers]: "Timeout Members", [P.ManageMessages]: "Manage Messages", [P.ManageChannels]: "Manage Channels", [P.ManageGuild]: "Manage Server" };
const PRIVATE = new Set(["warnings", "purge", "modsettings"]); // replies only the mod sees

const SLASH = [
  cmd("ban", "Ban someone (works even if they already left)", PERM.ban).addUserOption(userOpt).addStringOption(reasonOpt(false)).addIntegerOption((o) =>
    o.setName("delete").setDescription("Also delete their recent messages").addChoices({ name: "none", value: 0 }, { name: "last hour", value: 3600 }, { name: "last day", value: 86400 }, { name: "last 7 days", value: 604800 })
  ),
  cmd("unban", "Lift a ban", PERM.unban).addStringOption((o) => o.setName("user_id").setDescription("Their user ID (right-click them > Copy User ID)").setRequired(true)).addStringOption(reasonOpt(false)),
  cmd("kick", "Kick someone (they can rejoin with an invite)", PERM.kick).addUserOption(userOpt).addStringOption(reasonOpt(false)),
  cmd("mute", "Time someone out: they can't talk or react", PERM.mute).addUserOption(userOpt)
    .addStringOption((o) => o.setName("duration").setDescription("How long: 10m, 1h, 2d, 1w (max 28d)").setRequired(true)).addStringOption(reasonOpt(false)),
  cmd("unmute", "End someone's timeout", PERM.unmute).addUserOption(userOpt).addStringOption(reasonOpt(false)),
  cmd("warn", "Warn someone (saved; can auto-mute, see /modsettings)", PERM.warn).addUserOption(userOpt).addStringOption(reasonOpt(true)),
  cmd("warnings", "See someone's warnings", PERM.warnings).addUserOption(userOpt),
  cmd("clearwarns", "Wipe someone's warnings", PERM.clearwarns).addUserOption(userOpt),
  cmd("purge", "Delete recent messages in this channel", PERM.purge)
    .addIntegerOption((o) => o.setName("count").setDescription("How many (1-100)").setMinValue(1).setMaxValue(100).setRequired(true))
    .addUserOption((o) => o.setName("user").setDescription("Only this person's messages")),
  cmd("slowmode", "Set how often people can send messages", PERM.slowmode)
    .addIntegerOption((o) => o.setName("seconds").setDescription("0 = off, max 21600 (6h)").setMinValue(0).setMaxValue(21600).setRequired(true))
    .addChannelOption((o) => o.setName("channel").setDescription("Default: this channel").addChannelTypes(...LOCKABLE)),
  cmd("lockdown", "Stop regular members from talking", PERM.lockdown).addStringOption(scopeOpt).addStringOption(reasonOpt(false)),
  cmd("unlock", "Undo a lockdown", PERM.unlock).addStringOption(scopeOpt),
  cmd("modsettings", "Show or change this server's moderation settings", PERM.modsettings)
    .addChannelOption((o) => o.setName("log_channel").setDescription("Where every mod action is logged").addChannelTypes(ChannelType.GuildText))
    .addBooleanOption((o) => o.setName("dm").setDescription("DM people the reason when they're warned, muted, kicked or banned"))
    .addRoleOption((o) => o.setName("staff_role").setDescription("Can still talk during a lockdown"))
    .addIntegerOption((o) => o.setName("warn_limit").setDescription("Auto-mute at this many warnings (0 = off)").setMinValue(0).setMaxValue(20))
    .addStringOption((o) => o.setName("warn_mute").setDescription("How long that auto-mute lasts: 10m, 1h, 1d"))
    .addBooleanOption((o) => o.setName("clear_log").setDescription("Stop logging")),
];
const NAMES = new Set(SLASH.map((s) => s.name));

class Say extends Error {} // a message for the mod, not a crash
const tag = (u) => escapeMarkdown(u.tag || u.username || String(u.id));
const audit = (i, reason) => `${i.user.tag}: ${reason || "no reason given"}`.slice(0, 512);

// The target user, their membership (or null), after the role checks.
async function target(i, mustBeMember) {
  const u = i.options.getUser("user", true);
  const m = await i.guild.members.fetch(u.id).catch(() => null);
  if (mustBeMember && !m) throw new Say(`**${tag(u)}** isn't in this server.`);
  const actor = i.member && i.member.roles && i.member.roles.highest ? i.member : await i.guild.members.fetch(i.user.id);
  const me = i.guild.members.me || (await i.guild.members.fetchMe());
  const why = blockReason({
    actorId: i.user.id, actorTop: actor.roles.highest.position, targetId: u.id, targetTop: m ? m.roles.highest.position : null,
    botId: me.id, botTop: me.roles.highest.position, ownerId: i.guild.ownerId,
  });
  if (why) throw new Say(why);
  return { u, m };
}
async function dm(s, i, u, what, reason) {
  if (!s.dm) return "";
  const sent = await u.send(`You were **${what}** in **${escapeMarkdown(i.guild.name)}**${reason ? `\nReason: ${reason}` : "."}`).then(() => true, () => false);
  return sent ? "" : " _(couldn't DM them)_";
}
async function log(i, s, action, fields) {
  if (!s.logChannel) return;
  const ch = await i.guild.channels.fetch(s.logChannel).catch(() => null);
  if (!ch || !ch.isTextBased()) return;
  const e = new EmbedBuilder().setColor(COLOR).setTitle(action).setTimestamp()
    .addFields({ name: "Moderator", value: `<@${i.user.id}>`, inline: true }, ...fields.filter((f) => f.value).map((f) => ({ inline: true, ...f, value: String(f.value).slice(0, 1024) })));
  await ch.send({ embeds: [e] }).catch((err) => console.error("[mod] log failed:", err.message));
}
const who = (u) => `<@${u.id}> (${tag(u)})`;
const reasonLine = (r) => (r ? `\nReason: ${r}` : "");

async function muteFor(i, s, m, ms, reason, label) {
  await m.timeout(ms, audit(i, reason));
  const note = await dm(s, i, m.user, `muted for ${fmtDuration(ms)}`, reason);
  await log(i, s, label || "🔇 Mute", [{ name: "User", value: who(m.user) }, { name: "For", value: fmtDuration(ms) }, { name: "Reason", value: reason, inline: false }]);
  return note;
}

// Lock or unlock one channel; returns true if it changed. State is kept in s.locks so unlock restores exactly.
async function lockChannel(c, s, everyoneId, reason) {
  if (s.locks[c.id]) return false;
  const ow = c.permissionOverwrites.cache.get(everyoneId);
  if (owState(ow, "SendMessages") === false) return false; // already closed by hand: not ours to reopen
  const lock = { everyone: snapshot(ow, LOCK_PERMS), staff: null, staffRole: s.staffRole };
  if (s.staffRole) lock.staff = snapshot(c.permissionOverwrites.cache.get(s.staffRole), STAFF_PERMS);
  await c.permissionOverwrites.edit(everyoneId, fill(LOCK_PERMS, false), { reason });
  s.locks[c.id] = lock; // recorded first, so unlock can undo it even if the staff step fails
  if (s.staffRole) await c.permissionOverwrites.edit(s.staffRole, fill(STAFF_PERMS, true), { reason });
  return true;
}
async function unlockChannel(c, s, everyoneId, reason) {
  const lock = s.locks[c.id];
  if (!lock) {
    if (owState(c.permissionOverwrites.cache.get(everyoneId), "SendMessages") !== false) return false;
    await c.permissionOverwrites.edit(everyoneId, { SendMessages: null }, { reason }); // a lock we didn't record
    return true;
  }
  await c.permissionOverwrites.edit(everyoneId, lock.everyone, { reason });
  if (lock.staff && lock.staffRole) await c.permissionOverwrites.edit(lock.staffRole, lock.staff, { reason }).catch(() => {});
  delete s.locks[c.id];
  return true;
}
const hereChannel = (i) => (i.channel && i.channel.isThread() ? i.channel.parent : i.channel);

const RUN = {
  async ban(i, s) {
    const { u, m } = await target(i, false);
    const reason = i.options.getString("reason");
    const note = m ? await dm(s, i, u, "banned", reason) : "";
    await i.guild.members.ban(u.id, { reason: audit(i, reason), deleteMessageSeconds: i.options.getInteger("delete") || 0 });
    await log(i, s, "🔨 Ban", [{ name: "User", value: who(u) }, { name: "Reason", value: reason, inline: false }]);
    return `🔨 **${tag(u)}** was banned.${reasonLine(reason)}${note}`;
  },
  async unban(i, s) {
    const id = i.options.getString("user_id", true).trim().replace(/[<@!>]/g, "");
    if (!/^\d{17,20}$/.test(id)) throw new Say("That isn't a user ID. Right-click them (or their name in the ban list) > Copy User ID.");
    const reason = i.options.getString("reason");
    await i.guild.bans.remove(id, audit(i, reason)).catch((e) => { throw e.code === 10026 ? new Say("They aren't banned.") : e; });
    await log(i, s, "✅ Unban", [{ name: "User", value: `<@${id}> (${id})` }, { name: "Reason", value: reason, inline: false }]);
    return `✅ <@${id}> was unbanned.${reasonLine(reason)}`;
  },
  async kick(i, s) {
    const { u, m } = await target(i, true);
    const reason = i.options.getString("reason");
    const note = await dm(s, i, u, "kicked", reason);
    await m.kick(audit(i, reason));
    await log(i, s, "👢 Kick", [{ name: "User", value: who(u) }, { name: "Reason", value: reason, inline: false }]);
    return `👢 **${tag(u)}** was kicked.${reasonLine(reason)}${note}`;
  },
  async mute(i, s) {
    const { u, m } = await target(i, true);
    const ms = parseDuration(i.options.getString("duration", true));
    if (!ms) throw new Say("I can't read that duration. Try `10m`, `1h`, `1h30m`, `2d` or `1w`.");
    if (ms > MAX_MUTE) throw new Say("Discord's longest mute is 28 days.");
    const reason = i.options.getString("reason");
    const note = await muteFor(i, s, m, ms, reason);
    return `🔇 **${tag(u)}** is muted for **${fmtDuration(ms)}**.${reasonLine(reason)}${note}`;
  },
  async unmute(i, s) {
    const { u, m } = await target(i, true);
    if (!m.isCommunicationDisabled()) throw new Say(`**${tag(u)}** isn't muted.`);
    const reason = i.options.getString("reason");
    await m.timeout(null, audit(i, reason));
    await log(i, s, "🔊 Unmute", [{ name: "User", value: who(u) }, { name: "Reason", value: reason, inline: false }]);
    return `🔊 **${tag(u)}** can talk again.`;
  },
  async warn(i, s) {
    const { u, m } = await target(i, true);
    const reason = i.options.getString("reason", true);
    const list = (s.warns[u.id] = s.warns[u.id] || []);
    list.push({ by: i.user.id, reason, at: Math.floor(Date.now() / 1000) });
    save();
    let note = await dm(s, i, u, `warned (warning ${list.length})`, reason);
    await log(i, s, "⚠️ Warning", [{ name: "User", value: who(u) }, { name: "Total", value: String(list.length) }, { name: "Reason", value: reason, inline: false }]);
    let out = `⚠️ **${tag(u)}** was warned (**${list.length}** total).${reasonLine(reason)}`;
    if (s.warnLimit && list.length >= s.warnLimit) {
      const ms = parseDuration(s.warnMute) || UNITS.h;
      try {
        note += await muteFor(i, s, m, ms, `reached ${s.warnLimit} warnings`, "🔇 Auto-mute");
        out += `\nThat's ${list.length} of ${s.warnLimit}: auto-muted for **${fmtDuration(ms)}**.`;
      } catch (e) {
        out += `\nThe auto-mute failed: ${e.message}`;
      }
    }
    return out + note;
  },
  async warnings(i, s) {
    const u = i.options.getUser("user", true);
    const list = s.warns[u.id] || [];
    if (!list.length) return `**${tag(u)}** has no warnings.`;
    const lines = list.slice(-10).reverse().map((w, n) => `**${list.length - n}.** <t:${w.at}:R> by <@${w.by}>: ${escapeMarkdown(w.reason)}`.slice(0, 300));
    return { embeds: [new EmbedBuilder().setColor(COLOR).setTitle(`⚠️ ${u.tag || u.username}: ${list.length} warning${list.length === 1 ? "" : "s"}`).setDescription(lines.join("\n"))] };
  },
  async clearwarns(i, s) {
    const u = i.options.getUser("user", true);
    const n = (s.warns[u.id] || []).length;
    delete s.warns[u.id];
    save();
    await log(i, s, "🧹 Warnings cleared", [{ name: "User", value: who(u) }, { name: "Removed", value: String(n) }]);
    return `🧹 Cleared **${n}** warning${n === 1 ? "" : "s"} for **${tag(u)}**.`;
  },
  async purge(i, s) {
    const count = i.options.getInteger("count", true);
    const from = i.options.getUser("user");
    const fetched = await i.channel.messages.fetch({ limit: 100 });
    const cutoff = Date.now() - PURGE_AGE;
    const pick = [...fetched.values()].filter((msg) => msg.createdTimestamp > cutoff && (!from || msg.author.id === from.id)).slice(0, count);
    if (!pick.length) return "Nothing to delete (Discord can't bulk-delete messages older than 14 days).";
    const gone = await i.channel.bulkDelete(pick, true);
    await log(i, s, "🗑️ Purge", [{ name: "Channel", value: `<#${i.channelId}>` }, { name: "Deleted", value: String(gone.size) }, { name: "From", value: from ? who(from) : "" }]);
    return `🗑️ Deleted **${gone.size}** message${gone.size === 1 ? "" : "s"}${from ? ` from **${tag(from)}**` : ""}.`;
  },
  async slowmode(i, s) {
    const sec = i.options.getInteger("seconds", true);
    const ch = i.options.getChannel("channel") || hereChannel(i);
    await ch.setRateLimitPerUser(sec, audit(i, "slowmode"));
    await log(i, s, "🐢 Slowmode", [{ name: "Channel", value: `<#${ch.id}>` }, { name: "Delay", value: sec ? fmtDuration(sec * 1000) : "off" }]);
    return sec ? `🐢 Slowmode in <#${ch.id}>: one message every **${fmtDuration(sec * 1000)}**.` : `🐢 Slowmode is off in <#${ch.id}>.`;
  },
  async lockdown(i, s) {
    const server = i.options.getString("where") === "server";
    const reason = i.options.getString("reason");
    const everyone = i.guild.roles.everyone.id;
    const chans = server ? [...i.guild.channels.cache.values()].filter((c) => LOCKABLE.includes(c.type) && c.id !== s.logChannel) : [hereChannel(i)];
    let done = 0, failed = 0;
    for (const c of chans) {
      try { if (await lockChannel(c, s, everyone, audit(i, reason))) done++; } catch (e) { failed++; }
    }
    save();
    await log(i, s, "🔒 Lockdown", [{ name: "Where", value: server ? `whole server (${done} channels)` : `<#${chans[0].id}>` }, { name: "Reason", value: reason, inline: false }]);
    const fail = failed ? `\n${failed} channel${failed === 1 ? "" : "s"} couldn't be locked: I need **Manage Roles** and **Manage Channels** there.` : "";
    if (!done) return (server ? "Nothing new to lock." : "This channel is already locked.") + fail;
    const staff = s.staffRole ? ` <@&${s.staffRole}> can still talk.` : " Only admins can talk (set a staff role with `/modsettings`).";
    return `🔒 ${server ? `Locked **${done}** channels.` : "This channel is locked."}${staff}${reasonLine(reason)}${fail}`;
  },
  async unlock(i, s) {
    const server = i.options.getString("where") === "server";
    const everyone = i.guild.roles.everyone.id;
    const chans = server ? Object.keys(s.locks).map((id) => i.guild.channels.cache.get(id) || id) : [hereChannel(i)];
    let done = 0, failed = 0;
    for (const c of chans) {
      if (typeof c === "string") { delete s.locks[c]; continue; } // that channel was deleted
      try { if (await unlockChannel(c, s, everyone, audit(i, "unlock"))) done++; } catch (e) { failed++; }
    }
    save();
    await log(i, s, "🔓 Unlock", [{ name: "Where", value: server ? `whole server (${done} channels)` : `<#${chans[0].id}>` }]);
    const fail = failed ? `\n${failed} channel${failed === 1 ? "" : "s"} couldn't be unlocked.` : "";
    if (!done) return (server ? "No channels are locked." : "This channel isn't locked.") + fail;
    return `🔓 ${server ? `Unlocked **${done}** channels.` : "This channel is open again."}${fail}`;
  },
  async modsettings(i, s) {
    const o = i.options;
    const mute = o.getString("warn_mute");
    if (mute != null) {
      const ms = parseDuration(mute);
      if (!ms || ms > MAX_MUTE) throw new Say("I can't use that auto-mute length. Try `10m`, `1h` or `1d` (max 28d).");
      s.warnMute = fmtDuration(ms).replace(/ /g, "");
    }
    const log_ = o.getChannel("log_channel"), dmOpt = o.getBoolean("dm"), role = o.getRole("staff_role"), limit = o.getInteger("warn_limit");
    if (log_) s.logChannel = log_.id;
    if (o.getBoolean("clear_log")) s.logChannel = null;
    if (dmOpt != null) s.dm = dmOpt;
    if (role) s.staffRole = role.id === i.guild.roles.everyone.id ? null : role.id;
    if (limit != null) s.warnLimit = limit;
    const changed = [log_, dmOpt, role, limit, mute, o.getBoolean("clear_log")].some((v) => v != null);
    if (changed) save();
    const locked = Object.keys(s.locks).length;
    return {
      content: changed ? "Saved." : undefined,
      embeds: [new EmbedBuilder().setColor(COLOR).setTitle("🛡️ Moderation settings").addFields(
        { name: "Log channel", value: s.logChannel ? `<#${s.logChannel}>` : "off", inline: true },
        { name: "DM the reason", value: s.dm ? "on" : "off", inline: true },
        { name: "Staff role (talks in lockdown)", value: s.staffRole ? `<@&${s.staffRole}>` : "none (admins only)", inline: true },
        { name: "Auto-mute", value: s.warnLimit ? `at ${s.warnLimit} warnings, for ${s.warnMute}` : "off", inline: true },
        { name: "Locked channels", value: String(locked), inline: true }
      ).setFooter({ text: "Change any of these with the /modsettings options." })],
    };
  },
};

async function handle(i) {
  const name = i.commandName;
  if (!i.inGuild() || !i.guild) return void i.reply({ content: "Use that in a server.", ephemeral: true }).catch(() => {});
  if (!i.memberPermissions || !i.memberPermissions.has(PERM[name])) {
    return void i.reply({ content: `You need the **${PERM_NAME[PERM[name]]}** permission for that.`, ephemeral: true }).catch(() => {});
  }
  try {
    await i.deferReply({ ephemeral: PRIVATE.has(name) });
    const out = await RUN[name](i, settings(i.guildId));
    await i.editReply(typeof out === "string" ? { content: out, allowedMentions: { parse: [] } } : { ...out, allowedMentions: { parse: [] } });
  } catch (e) {
    const msg = e instanceof Say ? e.message
      : e.code === 50013 ? "I'm missing a Discord permission for that. Check my role's permissions, and that my role is above theirs."
      : "That didn't work: " + e.message;
    if (!(e instanceof Say)) console.error(`[mod] /${name} failed:`, e.message);
    (i.deferred ? i.editReply({ content: msg, embeds: [] }) : i.reply({ content: msg, ephemeral: true })).catch(() => {});
  }
}

module.exports = { SLASH, NAMES, handle, parseDuration, fmtDuration, blockReason, lockChannel, unlockChannel, settings, save, RUN, PERM };
