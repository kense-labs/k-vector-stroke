import std;
import vector_stroke from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sws: i64[3] = [-2, 0, 10];
    for si in 0..3 {
        for cap in 0..4 {
            for ml in 0..2 {
                let sw = sws[si];
                var s = vector_stroke::StrokeSpec { seg_len: 40, stroke_width: sw, cap_style: cap, miter_limit: ml };
                let res = vector_stroke::expand_stroke(s);
                let exp = (sw > 0) && (cap <= 2) && (ml >= 1);
                let post = if exp {
                    res.rc == 0 && res.expanded_height == sw && res.vertex_count >= 4
                } else {
                    res.rc > 0 && res.vertex_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
