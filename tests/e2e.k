import std;
import perf_stack from "..";

fn main() {
    let cal = [1, 2, 1];
    let lf = [2, 3, 2];
    let r = perf_stack::aggregate_frames(cal[..], lf[..], 2);
    assert(r.ok && r.self_hits == 2 && r.inclusive_hits == 3);

    let bad = perf_stack::aggregate_frames(cal[..], lf[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(perf_stack::stack_diagnostic(bad.rc) == "empty samples or invalid frame id");
    let bad_c = [1, 0, 1];
    let e1 = perf_stack::aggregate_frames(bad_c[..], lf[..], 2);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
