import std;
import kv_memory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var t = kv_memory::Table { .. }; var a = kv_memory::Item { "a", "x", i / 8 }; var b = kv_memory::Item { if i % 8 < 4 { "a" } else { "b" }, "y", i % 4 };
        let ok = kv_memory::batch(t, a, b);
        law(i, i == 1 || i == 4, ok, if ok { t.revision == 2 && t.rows[t.n - 1].value[..] == "y" } else { t.n == 0 && t.revision == 0 }); }
}
