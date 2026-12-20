import std;
import vector_clip from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xms: i64[2] = [-1, 10];
    let x0s: i64[3] = [-5, 2, 15];
    let x1s: i64[2] = [5, 20];
    for xmi in 0..2 {
        for i0 in 0..3 {
            for i1 in 0..2 {
                let xm = xms[xmi];
                let x0 = x0s[i0];
                let x1 = x1s[i1];
                var s = vector_clip::ClipSpec { xmin: 0, ymin: 0, xmax: xm, ymax: 10, x0: x0, y0: 5, x1: x1, y1: 5 };
                let res = vector_clip::clip_path(s);
                let exp = xm > 0;
                let exp_vis = !(x0 > 10 && x1 > 10) && !(x0 < 0 && x1 < 0);
                let post = if exp {
                    res.rc == 0 && res.visible == exp_vis
                } else {
                    res.rc > 0 && !res.visible
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
