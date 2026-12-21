namespace etl_mapping_core;

import std;

inline fn linear(x: i64, scale: i64, offset: i64) -> i64 {
    return x * scale + offset;
}
