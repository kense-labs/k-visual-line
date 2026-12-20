namespace visual_line_core;

fn is_valid(mask: i64, idx: i64) -> bool {
    var b: i64 = 1;
    for _ in 0..idx { b = b * 2; }
    return ((mask / b) % 2) == 1;
}
