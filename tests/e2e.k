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
    assert(test_fixture::fixture_diagnostic(3) == "fixture_stack_full");
    assert(test_fixture::fixture_diagnostic(99) == "unknown_error");
    let e1 = test_fixture::set_up(fx, 0);
    assert(!e1.ok && e1.rc == 1);
    assert(test_fixture::set_up(fx, 10).ok);
    assert(test_fixture::set_up(fx, 20).ok);
    let e3 = test_fixture::set_up(fx, 30);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
