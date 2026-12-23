import assert from "node:assert/strict";
import { readdir, readFile } from "node:fs/promises";
import { pool } from "../server/db.js";

const origin = process.env.CHECK_ORIGIN || "http://127.0.0.1:5173";
try {
  const expected = (await readdir("db")).filter(name => /^\d+.*\.sql$/.test(name)).sort();
  const { rows } = await pool.query("SELECT name FROM schema_migrations ORDER BY name");
  assert.deepEqual(rows.map(row => row.name), expected);
  console.log("Migrations verified:", expected.length);
  for (const role of ["student", "teacher", "headman", "coordinator", "curator"]) {
    const response = await fetch(origin + "/api/login", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ email: role + "@example.org", password: process.env.DEMO_PASSWORD }),
    });
    assert.equal(response.status, 200);
    assert.equal((await response.json()).role, role);
    const cookie = response.headers.get("set-cookie").split(";")[0];
    const me = await fetch(origin + "/api/me", { headers: { cookie } });
    assert.equal(me.status, 200);
    assert.equal((await me.json()).role, role);
    console.log("Login verified:", role);
  }
  for (const name of (await readdir("demo")).filter(n => n.endsWith(".sql")).sort()) {
    await pool.query(await readFile("demo/" + name, "utf8"));
    console.log("SQL verified:", name);
  }
} finally {
  await pool.end();
}
