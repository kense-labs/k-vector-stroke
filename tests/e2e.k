import std;
import vector_stroke from "..";

fn main() {
    var s = vector_stroke::StrokeSpec { seg_len: 100, stroke_width: 10, cap_style: 2, miter_limit: 4 };
    let r = vector_stroke::expand_stroke(s);
    assert(r.ok && r.rc == 0 && r.expanded_len == 110 && r.expanded_height == 10 && r.vertex_count == 6);

    var bad = vector_stroke::StrokeSpec { seg_len: 100, stroke_width: 0, cap_style: 0, miter_limit: 4 };
    let e = vector_stroke::expand_stroke(bad);
    assert(!e.ok && e.rc == 2);
    assert(vector_stroke::stroke_diagnostic(e.rc) == "invalid_stroke_width");

    var butt = vector_stroke::StrokeSpec { seg_len: 50, stroke_width: 6, cap_style: 0, miter_limit: 1 };
    let r2 = vector_stroke::expand_stroke(butt);
    assert(r2.ok && r2.expanded_len == 50 && r2.vertex_count == 4);
    print("E2E OK");
}
