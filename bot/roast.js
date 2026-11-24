// Roasts: every so often the bot roasts someone who has been chatting in the roast channel, and /roast @someone
// does it on demand. Uses Groq's free AI when GROQ_API_KEY is in .env, otherwise a built-in list.
// Settings live with the moderation settings in mod.json (roastOn, roastChannel, roastEvery minutes).
const { SlashCommandBuilder, PermissionFlagsBits: P, escapeMarkdown } = require("discord.js");
const mod = require("./mod.js");

const ACTIVE_MS = 30 * 60000; // only people who chatted in the last 30 minutes get picked
const COOLDOWN_MS = 30000; // per person, for /roast
const MODEL = (process.env.GROQ_MODEL || "llama-3.3-70b-versatile").trim();
const RULES =
  "You are Catn Yapper, a Discord bot in a gaming community. Roast the user in ONE or TWO short sentences (under 200 characters). " +
  "Be completely unhinged: chaotic, absurd, wildly over the top, deranged comparisons and fever-dream logic, " +
  "like a gremlin that drank six energy drinks and chose violence. Brutal, but still trash talk between friends. " +
  "Use their name and, if it helps, twist what they said. " +
  "Never use slurs, never mention race, ethnicity, religion, gender, sexuality, disability, body or weight, and nothing sexual or about self-harm. " +
  "Reply with only the roast, no quotes, no emojis spam, no @mentions.";
const CANNED = [
  "{n}, you type like your keyboard owes you money.",
  "{n} has the reaction time of a loading screen.",
  "{n}, even the bots in Funky Friday hit more notes than you.",
  "{n} brings nothing to the chat and still manages to take up space.",
  "{n}, your takes are like your ping: way too high and nobody asked.",
  "If being mid was a sport, {n} would finally win something.",
  "{n} talks a lot for someone whose best combo is alt+F4.",
  "{n}, I've seen better plays from an AFK account.",
];

// channelId -> Map(userId -> { name, said: [last 3 messages], at })
const recent = new Map();
const lastPick = new Map(); // guildId -> userId, so it doesn't pick the same person twice in a row
const nextAt = new Map(); // guildId -> ms
const cooldown = new Map(); // userId -> ms

function track(msg) {
  if (msg.author.bot || !msg.guildId) return;
  const s = mod.settings(msg.guildId);
  if (!s.roastOn || msg.channelId !== s.roastChannel) return;
  const ch = recent.get(msg.channelId) || new Map();
  recent.set(msg.channelId, ch);
  const e = ch.get(msg.author.id) || { said: [] };
  e.name = msg.member ? msg.member.displayName : msg.author.username;
  e.at = Date.now();
  if (msg.content) e.said = e.said.concat(msg.content.slice(0, 200)).slice(-3);
  ch.set(msg.author.id, e);
}

// Who to roast: someone active recently, not the last victim unless they're the only one. Pure, for tests.
function pickTarget(people, now, last, rand = Math.random) {
  const live = [...people].filter(([, e]) => now - e.at < ACTIVE_MS);
  const pool = live.length > 1 ? live.filter(([id]) => id !== last) : live;
  return pool.length ? pool[Math.floor(rand() * pool.length)][0] : null;
}
// Next random roast: somewhere between half and one and a half of the set interval.
const nextDelay = (minutes, rand = Math.random) => Math.round(minutes * 60000 * (0.5 + rand()));
const canned = (name, rand = Math.random) => CANNED[Math.floor(rand() * CANNED.length)].replace("{n}", name);
// Keep the AI's reply to one clean line.
const clean = (t) => String(t || "").replace(/^["'\s]+|["'\s]+$/g, "").replace(/\s+/g, " ").slice(0, 300);

async function roastLine(name, said) {
  const key = (process.env.GROQ_API_KEY || "").trim();
  if (!key) return canned(name);
  try {
    const r = await fetch("https://api.groq.com/openai/v1/chat/completions", {
      method: "POST",
      headers: { Authorization: "Bearer " + key, "Content-Type": "application/json" },
      body: JSON.stringify({
        model: MODEL, temperature: 1, max_tokens: 120,
        messages: [
          { role: "system", content: RULES },
          { role: "user", content: `Name: ${name}\nRecent messages:\n${(said || []).map((m) => "- " + m).join("\n") || "(they said nothing interesting)"}` },
        ],
      }),
      signal: AbortSignal.timeout(15000),
    });
    const j = await r.json().catch(() => ({}));
    const text = clean(j.choices && j.choices[0] && j.choices[0].message && j.choices[0].message.content);
    if (!r.ok || !text) {
      console.error("[roast] AI failed:", r.status, j.error && j.error.message);
      return canned(name);
    }
    return text;
  } catch (e) {
    console.error("[roast] AI error:", e.message);
    return canned(name);
  }
}
const post = (ch, userId, line) => ch.send({ content: `<@${userId}> ${line}`, allowedMentions: { users: [userId] } });

// Runs every minute: roast someone in each server whose timer is up.
async function tick(client) {
  const now = Date.now();
  for (const g of client.guilds.cache.values()) {
    const s = mod.settings(g.id);
    if (!s.roastOn || !s.roastChannel) continue;
    if (!nextAt.has(g.id)) nextAt.set(g.id, now + nextDelay(s.roastEvery || 60));
    if (now < nextAt.get(g.id)) continue;
    nextAt.set(g.id, now + nextDelay(s.roastEvery || 60));
    const people = recent.get(s.roastChannel) || new Map();
    const id = pickTarget(people, now, lastPick.get(g.id));
    if (!id) continue; // nobody's talking: stay quiet
    lastPick.set(g.id, id);
    const ch = await client.channels.fetch(s.roastChannel).catch(() => null);
    const e = people.get(id);
    if (ch) await post(ch, id, await roastLine(escapeMarkdown(e.name), e.said)).catch((err) => console.error("[roast] send failed:", err.message));
  }
}

const SLASH = [
  new SlashCommandBuilder().setName("roast").setDescription("Have the bot roast someone").setDMPermission(false)
    .addUserOption((o) => o.setName("user").setDescription("Who").setRequired(true)),
  new SlashCommandBuilder().setName("roastsettings").setDescription("Turn the random roasts on/off, pick the channel and how often")
    .setDefaultMemberPermissions(P.ManageGuild).setDMPermission(false)
    .addBooleanOption((o) => o.setName("on").setDescription("Random roasts on or off"))
    .addChannelOption((o) => o.setName("channel").setDescription("Where it watches chat and roasts people").addChannelTypes(0))
    .addIntegerOption((o) => o.setName("every").setDescription("About every how many minutes (5-1440, default 60)").setMinValue(5).setMaxValue(1440)),
];
const NAMES = new Set(SLASH.map((s) => s.name));

async function handle(i) {
  if (!i.inGuild()) return void i.reply({ content: "Use that in a server.", ephemeral: true }).catch(() => {});
  const s = mod.settings(i.guildId);
  try {
    if (i.commandName === "roastsettings") {
      if (!i.memberPermissions.has(P.ManageGuild)) return void (await i.reply({ content: "You need **Manage Server** for that.", ephemeral: true }));
      const on = i.options.getBoolean("on"), ch = i.options.getChannel("channel"), every = i.options.getInteger("every");
      if (on != null) s.roastOn = on;
      if (ch) s.roastChannel = ch.id;
      if (every != null) s.roastEvery = every;
      if (on != null || ch || every != null) { mod.save(); nextAt.delete(i.guildId); }
      const ai = (process.env.GROQ_API_KEY || "").trim() ? "Groq AI" : "built-in lines (add GROQ_API_KEY to .env for AI roasts)";
      return void (await i.reply({
        content: `🔥 Random roasts: **${s.roastOn ? "on" : "off"}** · channel: ${s.roastChannel ? `<#${s.roastChannel}>` : "**not set**"} · about every **${s.roastEvery || 60} min** · using ${ai}`,
        ephemeral: true,
      }));
    }
    // /roast
    const u = i.options.getUser("user", true);
    const wait = (cooldown.get(i.user.id) || 0) - Date.now();
    if (wait > 0) return void (await i.reply({ content: `Easy. Try again in ${Math.ceil(wait / 1000)}s.`, ephemeral: true }));
    cooldown.set(i.user.id, Date.now() + COOLDOWN_MS);
    await i.deferReply();
    if (u.id === i.client.user.id) return void (await i.editReply({ content: `Nice try, <@${i.user.id}>. ${await roastLine(escapeMarkdown(i.user.username), [])}`, allowedMentions: { users: [i.user.id] } }));
    const m = await i.guild.members.fetch(u.id).catch(() => null);
    const said = ((recent.get(i.channelId) || new Map()).get(u.id) || {}).said;
    const line = await roastLine(escapeMarkdown(m ? m.displayName : u.username), said);
    await i.editReply({ content: `<@${u.id}> ${line}`, allowedMentions: { users: [u.id] } });
  } catch (e) {
    console.error("[roast] failed:", e.message);
    (i.deferred ? i.editReply("My roast got stuck. Try again.") : i.reply({ content: "That didn't work.", ephemeral: true })).catch(() => {});
  }
}

module.exports = { SLASH, NAMES, handle, track, tick, pickTarget, nextDelay, canned, clean, roastLine };
