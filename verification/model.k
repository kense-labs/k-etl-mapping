import std;
import etl_mapping from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sc in 1..3 {
        for x1 in 1..4 {
            for hi in 4..8 {
                let src: i64[2] = [1, x1];
                var dst: i64[2] = [99, 99];
                let y0 = 1 * sc + 1;
                let y1 = x1 * sc + 1;
                let exp = y0 >= 0 && y0 <= hi && y1 >= 0 && y1 <= hi;
                let r = etl_mapping::map_fields(src[..], 2, sc, 1, 0, hi, dst[..]);
                let post = if exp {
                    r.rc == 0 && r.mapped == 2 && r.out_sum == (y0 + y1) && dst[0] == y0 && dst[1] == y1
                } else {
                    r.rc > 0 && dst[0] == 99 && dst[1] == 99
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
