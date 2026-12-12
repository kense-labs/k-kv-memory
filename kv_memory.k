namespace kv_memory;

import std;

struct Item { key: u8[..63] = "", value: u8[..255] = "", version: i64 = 0 }
struct Table { rows: Item[128] = [Item { .. }; 128], n: i64 = 0, revision: i64 = 0 }
fn lookup(t: Table&, key: const u8[:]) -> i64 { for i in t.n { if t.rows[i].key[..] == key { return i; } } return -1; }
fn put_entry(t: Table&, key: const u8[:], value: const u8[:], expected: i64) -> bool {
    if key.len == 0 || key.len > 63 || value.len > 255 || t.revision == 9223372036854775807 { return false; }
    var j = lookup(t, key); let version = if j < 0 { 0 } else { t.rows[j].version };
    if expected != version { return false; }
    if j < 0 { if t.n == 128 { return false; } j = t.n; t.n += 1; }
    t.revision += 1; t.rows[j] = Item { key, value, t.revision }; return true;
}
fn erase(t: Table&, key: const u8[:]) -> bool {
    let j = lookup(t, key); if j < 0 { return false; } t.n -= 1; t.rows[j] = t.rows[t.n]; return true;
}
fn batch(t: Table&, a: Item&, b: Item&) -> bool {
    var next = t;
    if !put_entry(next, a.key, a.value, a.version) || !put_entry(next, b.key, b.value, b.version) { return false; }
    t = next; return true;
}
