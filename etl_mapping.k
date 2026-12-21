namespace etl_mapping;

import std;
import .internal.etl_mapping_core;

struct MapReport {
    ok:      bool = false,
    rc:      i64  = 0,
    mapped:  i64  = 0,
    out_sum: i64  = 0,
}

inline fn mapping_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid row count or output range"; }
    return "mapped field value outside target bounds";
}

inline fn map_fields(src: const i64[:], n: i64, scale: i64, offset: i64, min_out: i64, max_out: i64, dst: i64[:]) -> MapReport {
    if n <= 0 || n > src.len || n > dst.len || min_out > max_out {
        return MapReport { ok: false, rc: 1, mapped: 0, out_sum: 0 };
    }
    var sum: i64 = 0;
    for i in 0..n {
        let y = etl_mapping_core::linear(src[i], scale, offset);
        if y < min_out || y > max_out {
            return MapReport { ok: false, rc: 2, mapped: 0, out_sum: 0 };
        }
        sum += y;
    }
    for i in 0..n {
        dst[i] = etl_mapping_core::linear(src[i], scale, offset);
    }
    return MapReport { ok: true, rc: 0, mapped: n, out_sum: sum };
}
