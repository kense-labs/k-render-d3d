import std;
import render_d3d from "..";

fn main() {
    var a = render_d3d::D3dAdapterSpec { feature_level: 121, cbv_srv_uav_count: 512, warp_fallback: false, removed: false };
    let r = render_d3d::open_adapter(a);
    assert(r.ok && r.feature_level == 121 && r.heap_bytes == 16384);

    var bad = render_d3d::D3dAdapterSpec { feature_level: 105, cbv_srv_uav_count: 512, warp_fallback: false, removed: false };
    let e = render_d3d::open_adapter(bad);
    assert(!e.ok && e.rc == 2);
    assert(render_d3d::d3d_diagnostic(e.rc) == "unsupported_feature_level");
    print("E2E OK");
}
