import std;
import kv_memory from "..";

fn main() {
    var t = kv_memory::Table { .. }; assert(kv_memory::put_entry(t, "key", "", 0) && kv_memory::lookup(t, "key") == 0);
    assert(kv_memory::put_entry(t, "key", "new", 1) && !kv_memory::put_entry(t, "key", "bad", 1) && t.rows[0].value[..] == "new");
    assert(kv_memory::erase(t, "key") && kv_memory::lookup(t, "key") == -1);
    print("E2E OK");
}
