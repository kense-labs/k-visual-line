namespace visual_line_core;

inline fn is_valid(mask: i64, idx: i64) -> bool {
    return ((mask >> idx) & 1) == 1;
}
