import std;
import etl_mapping from "..";

fn main() {
    let src: i64[2] = [2, 4];
    var dst: i64[2] = [0; 2];
    let r = etl_mapping::map_fields(src[..], 2, 2, 1, 0, 9, dst[..]);
    assert(r.ok && r.mapped == 2 && dst[0] == 5 && dst[1] == 9 && r.out_sum == 14);

    var dst2: i64[2] = [7, 7];
    let bad = etl_mapping::map_fields(src[..], 2, 2, 1, 0, 8, dst2[..]);
    assert(!bad.ok && bad.rc == 2 && dst2[0] == 7);
    assert(etl_mapping::mapping_diagnostic(bad.rc) == "mapped field value outside target bounds");
    // edge coverage
    let inv = etl_mapping::map_fields(src[..], 0, 2, 1, 0, 9, dst[..]);
    assert(!inv.ok && inv.rc == 1 && etl_mapping::mapping_diagnostic(inv.rc) == "invalid row count or output range");
    print("E2E OK");
}
