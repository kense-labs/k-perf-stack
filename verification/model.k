import std;
import perf_stack from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tgt in 0..4 {
        for c0 in 0..3 {
            let cal = [c0, 1];
            let lf = [2, 3];
            let exp = tgt > 0 && c0 > 0;
            var ws: i64 = 0;
            var wi: i64 = 0;
            if 2 == tgt { ws += 1; }
            if 3 == tgt { ws += 1; }
            if c0 == tgt || 2 == tgt { wi += 1; }
            if 1 == tgt || 3 == tgt { wi += 1; }
            let r = perf_stack::aggregate_frames(cal[..], lf[..], tgt);
            let post = if exp { r.rc == 0 && r.self_hits == ws && r.inclusive_hits == wi } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
