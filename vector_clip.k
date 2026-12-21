namespace vector_clip;

import std;
import .internal.vector_clip_core;

struct ClipSpec {
    xmin: i64 = 0,
    ymin: i64 = 0,
    xmax: i64 = 10,
    ymax: i64 = 10,
    x0:   i64 = 2,
    y0:   i64 = 2,
    x1:   i64 = 8,
    y1:   i64 = 8,
}

struct ClipResult {
    ok:      bool = false,
    rc:      i64  = 0,
    visible: bool = false,
    cx0:     i64  = 0,
    cy0:     i64  = 0,
    cx1:     i64  = 0,
    cy1:     i64  = 0,
}

inline fn clip_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_clip_rect"; }
    return "unknown_error";
}

inline fn clip_path(req: ClipSpec&) -> ClipResult {
    if req.xmax <= req.xmin || req.ymax <= req.ymin {
        return ClipResult { ok: false, rc: 1, .. };
    }
    let c0 = vector_clip_core::outcode(req.x0, req.y0, req.xmin, req.ymin, req.xmax, req.ymax);
    let c1 = vector_clip_core::outcode(req.x1, req.y1, req.xmin, req.ymin, req.xmax, req.ymax);
    if (c0 & c1) != 0 {
        return ClipResult { ok: true, rc: 0, visible: false, .. };
    }
    return ClipResult {
        ok:      true,
        rc:      0,
        visible: true,
        cx0:     vector_clip_core::clamp_i64(req.x0, req.xmin, req.xmax),
        cy0:     vector_clip_core::clamp_i64(req.y0, req.ymin, req.ymax),
        cx1:     vector_clip_core::clamp_i64(req.x1, req.xmin, req.xmax),
        cy1:     vector_clip_core::clamp_i64(req.y1, req.ymin, req.ymax),
    };
}
