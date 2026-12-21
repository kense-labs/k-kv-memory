namespace kv_memory;

import std;

struct Item { key: u8[..63] = "", value: u8[..255] = "", version: i64 = 0 }
struct Table { rows: Item[128] = [Item { .. }; 128], n: i64 = 0, revision: i64 = 0 }
inline fn lookup(t: Table&, key: const u8[:]) -> i64 {
    let n = min(max(t.n, 0), 128); let klen = key.len;
    for i in n { let idx = i & 127; if t.rows[idx].key.len == klen && t.rows[idx].key[..] == key { return i; } }
    return -1;
}
inline fn put_entry(t: Table&, key: const u8[:], value: const u8[:], expected: i64) -> bool {
    if key.len == 0 || key.len > 63 || value.len > 255 || t.revision == 9223372036854775807 { return false; }
    var j = lookup(t, key); let version = if j < 0 { 0 } else { t.rows[j & 127].version };
    if expected != version { return false; }
    let n = min(max(t.n, 0), 128);
    if j < 0 { if n == 128 { return false; } j = n; t.n = n + 1; }
    t.revision += 1; t.rows[j & 127] = Item { key, value, t.revision }; return true;
}
inline fn erase(t: Table&, key: const u8[:]) -> bool {
    let j = lookup(t, key); if j < 0 { return false; }
    let last = min(max(t.n - 1, 0), 127); t.n = last; t.rows[j & 127] = t.rows[last & 127]; return true;
}
inline fn batch(t: Table&, a: Item&, b: Item&) -> bool {
    var next = t;
    if !put_entry(next, a.key, a.value, a.version) || !put_entry(next, b.key, b.value, b.version) { return false; }
    t = next; return true;
}
