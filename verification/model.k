import std;
import test_fixture from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for depth in 0..3 {
        for rid in 0..4 {
            for cap in 1..4 {
                if depth <= cap {
                    var fx = test_fixture::FixtureScope { cap: cap, depth: depth, .. };
                    if depth >= 1 { fx.ids[0] = 1; }
                    if depth >= 2 { fx.ids[1] = 2; }
                    let is_dup = (depth >= 1 && rid == 1) || (depth >= 2 && rid == 2);
                    let exp = rid > 0 && !is_dup && depth < cap;
                    let r = test_fixture::set_up(fx, rid);
                    let post = if exp {
                        r.rc == 0 && r.depth_after == depth + 1 && fx.depth == depth + 1 && fx.ids[depth] == rid
                    } else {
                        r.rc > 0 && fx.depth == depth
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
