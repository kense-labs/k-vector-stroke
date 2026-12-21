namespace vector_stroke;

import std;
import .internal.vector_stroke_core;

struct StrokeSpec {
    seg_len:      i64 = 100,
    stroke_width: i64 = 10,
    cap_style:    i64 = 0,
    miter_limit:  i64 = 4,
}

struct StrokeResult {
    ok:              bool = false,
    rc:              i64  = 0,
    expanded_len:    i64  = 0,
    expanded_height: i64  = 0,
    vertex_count:    i64  = 0,
}

inline fn stroke_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_segment_length"; }
    if rc == 2 { return "invalid_stroke_width"; }
    if rc == 3 { return "invalid_cap_or_miter"; }
    return "unknown_error";
}

inline fn expand_stroke(req: StrokeSpec&) -> StrokeResult {
    if req.seg_len < 0 || req.seg_len > 100000 {
        return StrokeResult { ok: false, rc: 1, .. };
    }
    if req.stroke_width <= 0 || req.stroke_width > 1000 {
        return StrokeResult { ok: false, rc: 2, .. };
    }
    if req.cap_style < 0 || req.cap_style > 2 || req.miter_limit < 1 {
        return StrokeResult { ok: false, rc: 3, .. };
    }
    let ext = if req.cap_style == 0 { 0 } else { req.stroke_width };
    return StrokeResult {
        ok:              true,
        rc:              0,
        expanded_len:    req.seg_len + ext,
        expanded_height: req.stroke_width,
        vertex_count:    4 + vector_stroke_core::cap_extra_vertices(req.cap_style),
    };
}
