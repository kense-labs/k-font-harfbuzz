import std;
import font_harfbuzz from "..";

fn main() {
    let r = font_harfbuzz::shape_run("e^a?", 10);
    assert(r.ok && r.clusters == 3 && r.missing == 1 && r.total_advance == 30);

    let bad = font_harfbuzz::shape_run("", 10);
    assert(!bad.ok && bad.rc == 1);
    assert(font_harfbuzz::harfbuzz_diagnostic(bad.rc) == "invalid_shape_params");

    let ok2 = font_harfbuzz::shape_run("abc", 8);
    assert(ok2.ok && ok2.clusters == 3 && ok2.missing == 0 && ok2.total_advance == 24);
    assert(font_harfbuzz::harfbuzz_diagnostic(0) == "ok");
    assert(font_harfbuzz::harfbuzz_diagnostic(1) == "invalid_shape_params");
    assert(font_harfbuzz::harfbuzz_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
