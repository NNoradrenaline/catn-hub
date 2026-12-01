// node app/core.test.js
const assert = require("assert");
const C = require("./core.js");

assert.strictEqual(C.encodeKey("a.b/c[d]"), "a_b|c_d_");
assert.strictEqual(C.encodeKey(""), "_");

// streaming events
let t = C.applyEvent({}, "/", { a: { x: 1 }, b: 2 }, "put");
t = C.applyEvent(t, "/a/y", 5, "put");
assert.deepStrictEqual(t, { a: { x: 1, y: 5 }, b: 2 });
t = C.applyEvent(t, "/a", { x: null, z: 3 }, "patch");
assert.deepStrictEqual(t.a, { y: 5, z: 3 });
t = C.applyEvent(t, "/a", null, "put");
assert.deepStrictEqual(t, { b: 2 });
assert.deepStrictEqual(C.applyEvent({ b: 2 }, "/", null, "put"), {});

// online
assert.ok(C.isOnline({ t: 1000 }, 1100));
assert.ok(!C.isOnline({ t: 1000 }, 1200));
assert.ok(!C.isOnline({ t: 1000, st: "left" }, 1001));
assert.ok(C.windowAlive({ t: 1000 }, 50000) && !C.windowAlive({ t: 1000 }, 100000));

// layout grouping keeps order
const g = C.groupLayout([
  { id: "a", tab: "Farm", section: "Duo" },
  { id: "b", tab: "Misc", section: "" },
  { id: "c", tab: "Farm", section: "Duo" },
  { id: "d", tab: "Farm", section: "Solo" },
]);
assert.deepStrictEqual(g.map((x) => x.tab), ["Farm", "Misc"]);
assert.deepStrictEqual(g[0].sections.map((s) => s.controls.map((c) => c.id)), [["a", "c"], ["d"]]);

// status line
assert.strictEqual(C.statusText({ layout: [{ id: "s", kind: "Paragraph", name: "Status" }], v: { s: "on the pad" } }), "on the pad");
assert.strictEqual(C.statusText({ layout: [{ id: "s", kind: "Toggle", name: "Status" }], v: { s: true } }), null);
// falls back to the first live line when nothing is literally named "status"
assert.strictEqual(C.statusText({ layout: [{ id: "a", kind: "Label", name: "starting" }, { id: "b", kind: "Paragraph", name: "Last songs" }], v: { a: "waiting for a song", b: "a long log" } }), "waiting for a song");
assert.strictEqual(C.statusText({ layout: [{ id: "a", kind: "Label", name: "song" }], v: { a: "-" } }), null);

// order outcomes
const o = { op: "set", kind: "Toggle", value: true, t: 1000 };
assert.strictEqual(C.orderOutcome(o, null, 2000).state, "pending");
assert.deepStrictEqual(C.orderOutcome(o, null, 1000 + 60001), { state: "fail", msg: "the account didn't answer" });
assert.strictEqual(C.orderOutcome(o, { ok: true, value: true }, 2000).state, "ok");
assert.strictEqual(C.orderOutcome(o, { ok: true, value: false }, 2000).state, "fail"); // a locked toggle
assert.deepStrictEqual(C.orderOutcome(o, { ok: false, err: "out of range" }, 2000), { state: "fail", msg: "out of range" });
assert.strictEqual(C.orderOutcome({ op: "press", t: 1 }, { ok: true }, 2).state, "ok");

// ids are unique and Firebase-safe
const ids = new Set(Array.from({ length: 500 }, () => C.newOrderId(1795130000000)));
assert.strictEqual(ids.size, 500);
for (const id of ids) assert.match(id, /^[a-z0-9]+$/);

// progress metric per account
assert.deepStrictEqual(C.metricOf({ w: 61, sw: 0 }), { m: "wins", v: 61 });
assert.deepStrictEqual(C.metricOf({ rn: 13, rl: "kills" }), { m: "kills", v: 13 });
assert.strictEqual(C.metricOf({ n: "x" }), null);

// gains over time
const M = 60000, smp = (t, d) => ({ t: t * M, d });
const H = [
  smp(0, { a: ["wins", 10], b: ["kills", 30] }),
  smp(1, { a: ["wins", 12], b: ["kills", 0] }),   // b's script restarted: not a loss, not a gain
  smp(2, { a: ["wins", 0], b: ["kills", 4] }),    // a's board rebuilding shows 0
  smp(3, { a: ["wins", 13], b: ["kills", 9] }),   // a back to 12, then +1: only the +1 counts
];
const gw = C.gained(H, "wins", 0);
assert.strictEqual(gw.total, 3);
assert.deepStrictEqual(gw.series.map((p) => p.v), [0, 2, 2, 3]);
assert.strictEqual(C.gained(H, "kills", 0).total, 9);
// a range starting mid-way uses the sample just before it as the baseline
assert.strictEqual(C.gained(H, "kills", 2 * M).total, 9);
assert.strictEqual(C.gained(H, "kills", 3 * M).total, 5);
assert.deepStrictEqual(C.gained(H, "wins", 0, "b"), { series: [{ t: 0, v: 0 }, { t: M, v: 0 }, { t: 2 * M, v: 0 }, { t: 3 * M, v: 0 }], by: {}, total: 0 });
// the app closed for an hour: the jump across the gap isn't counted
assert.strictEqual(C.gained([smp(0, { a: ["wins", 5] }), smp(60, { a: ["wins", 50] }), smp(61, { a: ["wins", 51] })], "wins", 0).total, 1);

// downtime: holes in an account's samples, and a missing tail up to now
const DS = [smp(0, { a: ["wins", 1], b: ["wins", 1] }), smp(1, { a: ["wins", 1] }), smp(2, { a: ["wins", 1] }), smp(10, { a: ["wins", 2], b: ["wins", 2] }), smp(11, { a: ["wins", 3] })];
assert.deepStrictEqual(C.downtime(DS, 0, 11 * M, "a"), [[2 * M, 10 * M]]);
assert.deepStrictEqual(C.downtime(DS, 0, 11 * M, "b"), [[0, 10 * M], [10 * M, 11 * M]].filter(([x, y]) => y - x > 3 * M));
assert.deepStrictEqual(C.downtime(DS, 0, 20 * M, "a"), [[2 * M, 10 * M], [11 * M, 20 * M]]);
assert.deepStrictEqual(C.downtime(DS, 5 * M, 11 * M, "a"), [], "starts at the first sample in range");
assert.deepStrictEqual(C.downtime([], 0, 20 * M, "a"), [], "no history, no downtime");

// usage: totals, live, unique players, per-day buckets, top lists
{
  const DAY = 864e5, now = 100 * DAY + 3600e3;
  const u = C.usage({
    a: { p: "d1", c: "US", x: "Wave", d: "PC", gn: "ABA", s: "aba", v: "1.18.0", n: 1, st: now - 600e3, t: now - 30e3, sec: 540, fps: 60, ping: 80 },
    b: { p: "d1", c: "US", x: "Wave", d: "PC", gn: "ABA", s: "", v: "1.18.0", n: 0, st: now - 2 * DAY, t: now - 2 * DAY + 1800e3, sec: 1800 },
    c: { p: "d2", c: "BR", x: "Delta", d: "Mobile", gn: "FF", s: "ff", v: "1.17.6", n: 1, st: now - 40 * DAY, t: now - 40 * DAY + 60e3, sec: 60, fps: 30 },
    junk: "x", bad: { p: "d3" },
  }, now, 14);
  assert.strictEqual(u.runs, 3);
  assert.strictEqual(u.live, 1);
  assert.strictEqual(u.players, 2);
  assert.strictEqual(u.newPlayers, 2);
  assert.strictEqual(Math.round(u.hours * 60), 41); // 9.5 (start to last heartbeat) + 30 + 1 minutes
  assert.strictEqual(u.perDay.length, 14);
  assert.strictEqual(u.perDay[13].runs, 1);
  assert.strictEqual(u.perDay[11].runs, 1);
  assert.deepStrictEqual(u.top.country[0], ["US", 2]);
  assert.deepStrictEqual(u.top.script.map((x) => x[0]).sort(), ["aba", "ff", "none"]);
  assert.strictEqual(u.fps, 45);
  assert.strictEqual(C.usage(null, now).runs, 0);
}

console.log("core: all tests pass");
