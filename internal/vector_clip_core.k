namespace vector_clip_core;

import std;

inline fn outcode(x: i64, y: i64, xmin: i64, ymin: i64, xmax: i64, ymax: i64) -> i64 {
    var code: i64 = 0;
    if x < xmin { code += 1; }
    if x > xmax { code += 2; }
    if y < ymin { code += 4; }
    if y > ymax { code += 8; }
    return code;
}

inline fn clamp_i64(v: i64, lo: i64, hi: i64) -> i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}
