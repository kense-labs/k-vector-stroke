namespace vector_stroke_core;

import std;

inline fn cap_extra_vertices(cap: i64) -> i64 {
    if cap == 0 { return 0; }
    if cap == 1 { return 8; }
    return 2;
}
