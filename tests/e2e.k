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
    assert(render_d3d::d3d_diagnostic(0) == "ok");
    assert(render_d3d::d3d_diagnostic(1) == "device_removed");
    assert(render_d3d::d3d_diagnostic(2) == "unsupported_feature_level");
    assert(render_d3d::d3d_diagnostic(3) == "descriptor_heap_limit_exceeded");
    assert(render_d3d::d3d_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_d3d::D3dAdapterSpec { feature_level: 121, cbv_srv_uav_count: 512, warp_fallback: false, removed: true };
    let cov_r_1 = render_d3d::open_adapter(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_d3d::D3dAdapterSpec { feature_level: 121, cbv_srv_uav_count: 0, warp_fallback: false, removed: false };
    let cov_r_2 = render_d3d::open_adapter(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    print("E2E OK");
}
