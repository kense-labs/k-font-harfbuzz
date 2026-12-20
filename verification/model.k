import std;
import font_harfbuzz from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s_i in 0..6 {
        for adv_i in 0..3 {
            let s: const u8[:] = if s_i == 0 { "" }
                else if s_i == 1 { "ab" }
                else if s_i == 2 { "a^b" }
                else if s_i == 3 { "a??" }
                else if s_i == 4 { "e^^" }
                else { "x^?" };
            let adv = if adv_i == 0 { 0 } else if adv_i == 1 { 8 } else { 12 };
            let exp = s.len > 0 && adv > 0;
            let r = font_harfbuzz::shape_run(s, adv);
            let ec = if s_i == 1 || s_i == 2 || s_i == 5 { 2 } else if s_i == 3 { 3 } else if s_i == 4 { 1 } else { 0 };
            let em = if s_i == 3 { 2 } else if s_i == 5 { 1 } else { 0 };
            let post = if exp {
                r.rc == 0 && r.clusters == ec && r.missing == em && r.total_advance == ec * adv
            } else {
                r.rc == 1 && r.clusters == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
