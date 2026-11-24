// Run with: node roast.test.js   (no token / network)
process.env.MOD_FILE = require("path").join(require("os").tmpdir(), "catn-roast-test.json");
delete process.env.GROQ_API_KEY;
const R = require("./roast.js");
let pass = 0, fail = 0;
const ok = (c, n) => { c ? pass++ : fail++; console.log((c ? "  ok   " : "  FAIL ") + n); };
const now = 10e6;
const people = new Map([["a", { at: now - 1000 }], ["b", { at: now - 2000 }], ["old", { at: now - 31 * 60000 }]]);
ok(["a", "b"].includes(R.pickTarget(people, now, null)), "pick: someone who chatted recently");
ok(R.pickTarget(people, now, "a", () => 0) === "b" && R.pickTarget(people, now, "a", () => 0.99) === "b", "pick: not the same person twice in a row");
ok(R.pickTarget(new Map([["a", { at: now }]]), now, "a") === "a", "pick: the only chatter can be picked again");
ok(R.pickTarget(new Map([["old", { at: now - 31 * 60000 }]]), now, null) === null, "pick: nobody active -> nobody");
ok(R.nextDelay(60, () => 0) === 1800000 && R.nextDelay(60, () => 1) === 5400000, "timer: 0.5x to 1.5x the interval");
ok(R.clean(' "you\n  stink" ') === "you stink" && R.clean("x".repeat(500)).length === 300, "clean: one trimmed line, capped");
ok(R.SLASH.every((s) => { try { s.toJSON(); return true; } catch (e) { return false; } }), "slash: builds");
R.roastLine("Bob", []).then((l) => {
  ok(/Bob/.test(l), "no key: falls back to a built-in roast with their name");
  console.log(`\n${pass} passed, ${fail} failed`);
  process.exit(fail ? 1 : 0);
});
