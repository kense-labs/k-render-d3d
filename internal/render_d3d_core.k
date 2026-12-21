namespace render_d3d_core;

import std;

inline fn valid_feature_level(fl: i64) -> bool {
    return fl == 110 || fl == 120 || fl == 121 || fl == 122;
}
