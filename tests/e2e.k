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
    assert(vector_stroke::stroke_diagnostic(0) == "ok");
    assert(vector_stroke::stroke_diagnostic(1) == "invalid_segment_length");
    assert(vector_stroke::stroke_diagnostic(2) == "invalid_stroke_width");
    assert(vector_stroke::stroke_diagnostic(3) == "invalid_cap_or_miter");
    assert(vector_stroke::stroke_diagnostic(99) == "unknown_error");
    var cov_s_1 = vector_stroke::StrokeSpec { seg_len: -1, stroke_width: 10, cap_style: 2, miter_limit: 4 };
    let cov_r_1 = vector_stroke::expand_stroke(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = vector_stroke::StrokeSpec { seg_len: 100, stroke_width: 10, cap_style: -1, miter_limit: 4 };
    let cov_r_2 = vector_stroke::expand_stroke(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    print("E2E OK");
}
