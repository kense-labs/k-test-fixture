namespace test_fixture_core;

import std;

fn has_id(ids: const i64[:], n: i64, target: i64) -> bool {
    for i in 0..n {
        if ids[i] == target { return true; }
    }
    return false;
}
