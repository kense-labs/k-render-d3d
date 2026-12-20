import std;
import render_d3d from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let fls:  i64[3] = [105, 110, 122];
    let cnts: i64[2] = [0, 256];
    for fi in 0..3 {
        for ci in 0..2 {
            for rem in 0..2 {
                let fl = fls[fi];
                let cnt = cnts[ci];
                var a = render_d3d::D3dAdapterSpec { feature_level: fl, cbv_srv_uav_count: cnt, warp_fallback: false, removed: rem == 1 };
                let res = render_d3d::open_adapter(a);
                let exp = (rem == 0) && (fl == 110 || fl == 122) && (cnt > 0);
                let post = if exp {
                    res.rc == 0 && res.heap_bytes == cnt * 32
                } else {
                    res.rc > 0 && res.heap_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
