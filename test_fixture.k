namespace test_fixture;

import std;
import .internal.test_fixture_core;

struct FixtureScope {
    cap:   i64    = 8,
    depth: i64    = 0,
    ids:   i64[8] = [0; 8],
}

struct SetupResult {
    ok:          bool = false,
    rc:          i64  = 0,
    depth_after: i64  = 0,
}

inline fn fixture_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_fixture_id_or_cap"; }
    if rc == 2 { return "duplicate_active_fixture"; }
    if rc == 3 { return "fixture_stack_full"; }
    return "unknown_error";
}

inline fn set_up(fx: FixtureScope&, res_id: i64) -> SetupResult {
    if res_id <= 0 || fx.cap <= 0 || fx.cap > 8 || fx.depth < 0 || fx.depth > fx.cap {
        return SetupResult { ok: false, rc: 1, depth_after: fx.depth };
    }
    if test_fixture_core::has_id(fx.ids[..], fx.depth, res_id) {
        return SetupResult { ok: false, rc: 2, depth_after: fx.depth };
    }
    if fx.depth >= fx.cap {
        return SetupResult { ok: false, rc: 3, depth_after: fx.depth };
    }
    fx.ids[(fx.depth) & 7] = res_id;
    fx.depth += 1;
    return SetupResult { ok: true, rc: 0, depth_after: fx.depth };
}

inline fn tear_down_last(fx: FixtureScope&) -> i64 {
    if fx.depth <= 0 { return -1; }
    fx.depth -= 1;
    return fx.ids[(fx.depth) & 7];
}
