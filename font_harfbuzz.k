namespace font_harfbuzz;

import std;
import .internal.font_harfbuzz_core;

struct ShapeResult {
    ok:            bool = false,
    rc:            i64  = 0,
    clusters:      i64  = 0,
    missing:       i64  = 0,
    total_advance: i64  = 0,
}

inline fn harfbuzz_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_shape_params"; }
    return "unknown_error";
}

inline fn shape_run(text: const u8[:], adv_px: i64) -> ShapeResult {
    if text.len == 0 || adv_px <= 0 {
        return ShapeResult { ok: false, rc: 1, .. };
    }
    var clusters: i64 = 0;
    var missing:  i64 = 0;
    var adv:      i64 = 0;
    for i in 0..text.len {
        let b = text[i];
        if b == 94 {
            // combining mark attaches to previous cluster with 0 advance
            if clusters == 0 { clusters = 1; }
        } else {
            clusters += 1;
            adv += adv_px;
            if font_harfbuzz_core::glyph_class(b) == 2 {
                missing += 1;
            }
        }
    }
    return ShapeResult { ok: true, rc: 0, clusters: clusters, missing: missing, total_advance: adv };
}
