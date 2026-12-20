import std;
import visual_line from "..";

fn main() {
    // 5 points, mask 0b11011 = 27 (gap at index 2 -> 2 disjoint segments)
    let r = visual_line::trace_line(5, 27, 200, 100);
    assert(r.ok && r.valid_points == 4 && r.segments == 2);

    let bad = visual_line::trace_line(5, 31, 0, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_line::line_diagnostic(bad.rc) == "invalid_series_or_viewport");

    let empty = visual_line::trace_line(0, 0, 200, 100);
    assert(empty.ok && empty.valid_points == 0 && empty.segments == 0);
    print("E2E OK");
}
