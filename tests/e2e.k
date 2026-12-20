import std;
import test_fixture from "..";

fn main() {
    var fx = test_fixture::FixtureScope { cap: 2, .. };
    assert(test_fixture::set_up(fx, 10).ok);
    assert(test_fixture::set_up(fx, 20).ok);
    let dup = test_fixture::set_up(fx, 10);
    assert(!dup.ok && dup.rc == 2);
    assert(test_fixture::fixture_diagnostic(dup.rc) == "duplicate_active_fixture");
    assert(test_fixture::tear_down_last(fx) == 20);
    assert(test_fixture::tear_down_last(fx) == 10);
    print("E2E OK");
}
