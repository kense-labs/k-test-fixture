namespace test_fixture_core;

import std;

inline fn has_id(ids: const i64[:], n: i64, target: i64) -> bool {
    for i in 0..n {
        if ids[(i) & 7] == target { return true; }
    }
    return false;
}
