namespace visual_line;

import std;
import .internal.visual_line_core;

struct LineTrace {
    ok:           bool = false,
    rc:           i64  = 0,
    valid_points: i64  = 0,
    segments:     i64  = 0,
}

inline fn line_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_series_or_viewport"; }
    return "unknown_error";
}

inline fn trace_line(count: i64, valid_mask: i64, vp_w: i64, vp_h: i64) -> LineTrace {
    if count < 0 || count > 8 || vp_w <= 0 || vp_h <= 0 {
        return LineTrace { ok: false, rc: 1, .. };
    }
    var pts:  i64 = 0;
    var segs: i64 = 0;
    var prev_ok = false;
    for i in 0..count {
        let valid = visual_line_core::is_valid(valid_mask, i);
        if valid {
            pts += 1;
            if prev_ok { segs += 1; }
            prev_ok = true;
        } else {
            prev_ok = false;
        }
    }
    return LineTrace { ok: true, rc: 0, valid_points: pts, segments: segs };
}
