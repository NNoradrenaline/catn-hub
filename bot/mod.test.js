// Run with: node mod.test.js   (no token / network: fake Discord objects)
const os = require("os"), path = require("path"), fs = require("fs");
process.env.MOD_FILE = path.join(os.tmpdir(), "catn-mod-test.json");
try { fs.unlinkSync(process.env.MOD_FILE); } catch (e) {}
process.env.BOT_TEST = "1";
const M = require("./mod.js");
const B = require("./index.js");

let pass = 0, fail = 0;
const ok = (c, n) => { c ? pass++ : fail++; console.log((c ? "  ok   " : "  FAIL ") + n); };

// --- durations ---
ok(M.parseDuration("10m") === 600000 && M.parseDuration("1h30m") === 5400000 && M.parseDuration("2d") === 172800000, "duration: units");
ok(M.parseDuration("15") === 900000, "duration: bare number is minutes");
ok(M.parseDuration("1 h") === 3600000, "duration: spaces");
ok([null, "", "abc", "0", "0m", "5x", "-5m"].every((v) => M.parseDuration(v) === null), "duration: junk is null");
ok(M.fmtDuration(5400000) === "1h 30m" && M.fmtDuration(0) === "0s", "duration: format");

// --- who can act on whom ---
const base = { actorId: "a", actorTop: 5, targetId: "t", targetTop: 3, botId: "b", botTop: 10, ownerId: "o" };
ok(M.blockReason(base) === null, "roles: lower target is fine");
ok(/yourself/.test(M.blockReason({ ...base, targetId: "a" })), "roles: not yourself");
ok(/owner/.test(M.blockReason({ ...base, targetId: "o" })), "roles: not the owner");
ok(/myself/.test(M.blockReason({ ...base, targetId: "b" })), "roles: not the bot");
ok(/above yours/.test(M.blockReason({ ...base, targetTop: 5 })), "roles: equal role blocked");
ok(M.blockReason({ ...base, actorId: "o", targetTop: 7 }) === null, "roles: owner beats any role");
ok(/above mine/.test(M.blockReason({ ...base, actorId: "o", targetTop: 10 })), "roles: bot can't act above itself");
ok(M.blockReason({ ...base, targetTop: null }) === null, "roles: non-member (ban by id) skips role checks");

// --- commands are valid for Discord and don't clash with the stats commands ---
let valid = true;
try { M.SLASH.forEach((s) => s.toJSON()); } catch (e) { valid = false; console.log(e.message); }
ok(valid, "slash: every mod command builds");
ok(M.SLASH.every((s) => s.toJSON().default_member_permissions), "slash: every mod command is permission-gated");
const all = B.SLASH.concat(M.SLASH).map((s) => s.name);
ok(new Set(all).size === all.length && all.length <= 100, "slash: no name clashes, under Discord's 100");
ok(M.SLASH.every((s) => M.PERM[s.name]), "slash: every command has a runtime permission");

// --- lockdown restores each channel exactly ---
class Bits { constructor(a) { this.s = new Set(a); } has(p) { return this.s.has(p); } }
function fakeChannel(id, overwrites) {
  const cache = new Map();
  const put = (who, perms) => {
    const cur = cache.get(who) || { allow: new Bits([]), deny: new Bits([]) };
    for (const [p, v] of Object.entries(perms)) {
      cur.allow.s.delete(p); cur.deny.s.delete(p);
      if (v === true) cur.allow.s.add(p);
      if (v === false) cur.deny.s.add(p);
    }
    cache.set(who, cur);
  };
  for (const [who, perms] of Object.entries(overwrites)) put(who, perms);
  return { id, permissionOverwrites: { cache, edit: async (who, perms) => put(who, perms) } };
}
const state = (c, who) => { const o = c.permissionOverwrites.cache.get(who); return o ? { allow: [...o.allow.s].sort(), deny: [...o.deny.s].sort() } : null; };
(async () => {
  const s = M.settings("g1");
  s.staffRole = "staff";
  const c = fakeChannel("c1", { everyone: { CreatePublicThreads: true }, staff: { SendMessages: false } });
  const before = JSON.stringify([state(c, "everyone"), state(c, "staff")]);
  ok(await M.lockChannel(c, s, "everyone", "r"), "lock: locks an open channel");
  ok(state(c, "everyone").deny.includes("SendMessages") && state(c, "staff").allow.includes("SendMessages"), "lock: everyone muted, staff can talk");
  ok(!(await M.lockChannel(c, s, "everyone", "r")), "lock: twice is a no-op");
  ok(await M.unlockChannel(c, s, "everyone", "r"), "unlock: unlocks");
  ok(JSON.stringify([state(c, "everyone"), state(c, "staff")]) === before, "unlock: exact previous permissions are back");
  ok(!s.locks.c1, "unlock: forgets the lock");
  const hand = fakeChannel("c2", { everyone: { SendMessages: false } });
  ok(!(await M.lockChannel(hand, s, "everyone", "r")) && !s.locks.c2, "lock: a channel closed by hand isn't taken over");

  // --- warn: auto-mute at the limit ---
  s.warnLimit = 2; s.warnMute = "30m"; s.dm = false;
  const muted = [];
  const user = { id: "t", tag: "target#0", send: async () => {} };
  const member = { id: "t", user, roles: { highest: { position: 1 } }, timeout: async (ms) => muted.push(ms) };
  const i = {
    user: { id: "a", tag: "mod#0" }, member: { roles: { highest: { position: 5 } } }, guildId: "g1",
    guild: { ownerId: "o", name: "G", members: { fetch: async () => member, me: { id: "b", roles: { highest: { position: 9 } } } }, channels: { fetch: async () => null } },
    options: { getUser: () => user, getString: () => "spam" },
  };
  const r1 = await M.RUN.warn(i, s);
  ok(/1\*\* total/.test(r1) && muted.length === 0, "warn: first warning, no mute");
  const r2 = await M.RUN.warn(i, s);
  ok(/auto-muted for \*\*30m\*\*/.test(r2) && muted[0] === 1800000, "warn: limit reached -> auto-mute for the set time");
  ok(JSON.parse(fs.readFileSync(process.env.MOD_FILE, "utf8")).g1.warns.t.length === 2, "warn: saved to mod.json");
  const list = await M.RUN.warnings(i, s);
  ok(/2 warnings/.test(list.embeds[0].data.title), "warnings: lists them");
  await M.RUN.clearwarns(i, s);
  ok(!s.warns.t, "clearwarns: wiped");

  fs.unlinkSync(process.env.MOD_FILE);
  console.log(`\n${pass} passed, ${fail} failed`);
  process.exit(fail ? 1 : 0);
})();
