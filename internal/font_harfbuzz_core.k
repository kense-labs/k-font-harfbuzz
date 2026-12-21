namespace font_harfbuzz_core;

// '^' (94) represents combining mark (zero advance), '?' (63) represents missing glyph (.notdef)
inline fn glyph_class(b: u8) -> i64 {
    if b == 94 { return 1; }
    if b == 63 { return 2; }
    return 0;
}
