import std;
import visual_line from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vp_i in 0..2 {
        for cnt_i in 0..3 {
            for m_i in 0..4 {
                let vp = vp_i * 100;
                let cnt = if cnt_i == 0 { 0 } else if cnt_i == 1 { 4 } else { 10 };
                let mask = if m_i == 0 { 0 } else if m_i == 1 { 5 } else if m_i == 2 { 11 } else { 15 };
                let exp = vp > 0 && cnt >= 0 && cnt <= 8;
                let r = visual_line::trace_line(cnt, mask, vp, 100);
                let ep = if cnt == 0 { 0 } else if m_i == 0 { 0 } else if m_i == 1 { 2 } else if m_i == 2 { 3 } else { 4 };
                let es = if cnt == 0 { 0 } else if m_i <= 1 { 0 } else if m_i == 2 { 1 } else { 3 };
                let post = if exp {
                    r.rc == 0 && r.valid_points == ep && r.segments == es
                } else {
                    r.rc == 1 && r.segments == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
