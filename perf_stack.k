namespace perf_stack;

import std;
import .internal.perf_stack_core;

struct FrameStats {
    ok:             bool = false,
    rc:             i64  = 0,
    self_hits:      i64  = 0,
    inclusive_hits: i64  = 0,
}

inline fn stack_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty samples or invalid frame id";
}

// Each sample has (caller_frame, leaf_frame)
inline fn aggregate_frames(callers: const i64[:], leaves: const i64[:], target_frame: i64) -> FrameStats {
    if callers.len == 0 || callers.len != leaves.len || !perf_stack_core::frame_valid(target_frame) {
        return FrameStats { ok: false, rc: 1, .. };
    }
    var self_hits: i64 = 0;
    var incl_hits: i64 = 0;
    for i in 0..callers.len {
        let cal = callers[i];
        let leaf = leaves[i];
        if !perf_stack_core::frame_valid(cal) || !perf_stack_core::frame_valid(leaf) {
            return FrameStats { ok: false, rc: 1, .. };
        }
        if leaf == target_frame { self_hits += 1; }
        if leaf == target_frame || cal == target_frame { incl_hits += 1; }
    }
    return FrameStats { ok: true, rc: 0, self_hits: self_hits, inclusive_hits: incl_hits };
}
