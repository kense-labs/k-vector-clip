import std;
import vector_clip from "..";

fn main() {
    var s = vector_clip::ClipSpec { xmin: 0, ymin: 0, xmax: 10, ymax: 10, x0: -5, y0: 5, x1: 5, y1: 5 };
    let r = vector_clip::clip_path(s);
    assert(r.ok && r.visible && r.cx0 == 0 && r.cx1 == 5);

    var bad = vector_clip::ClipSpec { xmin: 10, ymin: 0, xmax: 5, ymax: 10, x0: 0, y0: 0, x1: 5, y1: 5 };
    let e = vector_clip::clip_path(bad);
    assert(!e.ok && e.rc == 1);
    assert(vector_clip::clip_diagnostic(e.rc) == "invalid_clip_rect");

    var out = vector_clip::ClipSpec { xmin: 0, ymin: 0, xmax: 10, ymax: 10, x0: 20, y0: 5, x1: 30, y1: 5 };
    let r2 = vector_clip::clip_path(out);
    assert(r2.ok && !r2.visible);
    assert(vector_clip::clip_diagnostic(0) == "ok");
    assert(vector_clip::clip_diagnostic(1) == "invalid_clip_rect");
    assert(vector_clip::clip_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
