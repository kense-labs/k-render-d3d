namespace render_d3d;

import std;
import .internal.render_d3d_core;

struct D3dAdapterSpec {
    feature_level:     i64  = 121,
    cbv_srv_uav_count: i64  = 1024,
    warp_fallback:     bool = false,
    removed:           bool = false,
}

struct D3dAdapter {
    ok:            bool = false,
    rc:            i64  = 0,
    feature_level: i64  = 0,
    heap_bytes:    i64  = 0,
}

inline fn d3d_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "device_removed"; }
    if rc == 2 { return "unsupported_feature_level"; }
    if rc == 3 { return "descriptor_heap_limit_exceeded"; }
    return "unknown_error";
}

inline fn open_adapter(req: D3dAdapterSpec&) -> D3dAdapter {
    if req.removed {
        return D3dAdapter { ok: false, rc: 1, .. };
    }
    if !render_d3d_core::valid_feature_level(req.feature_level) {
        return D3dAdapter { ok: false, rc: 2, .. };
    }
    if req.cbv_srv_uav_count <= 0 || req.cbv_srv_uav_count > 1000000 {
        return D3dAdapter { ok: false, rc: 3, .. };
    }
    return D3dAdapter {
        ok:            true,
        rc:            0,
        feature_level: req.feature_level,
        heap_bytes:    req.cbv_srv_uav_count * 32,
    };
}
