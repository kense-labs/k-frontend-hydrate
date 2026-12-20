import std;
import frontend_hydrate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sn_i in 0..3 {
        for cn_i in 0..2 {
            for sig_ok in 0..2 {
                for st in 0..2 {
                    let sn = if sn_i == 0 { 0 } else if sn_i == 1 { 5 } else { 8 };
                    let cn = if cn_i == 0 { 5 } else { 8 };
                    let csig = if sig_ok == 1 { 42 } else { 99 };
                    let valid = sn > 0 && cn > 0;
                    let match_ok = sn == cn && csig == 42;
                    let exp = valid && (match_ok || st == 0);
                    let r = frontend_hydrate::attach_root(sn, 42, cn, csig, st == 1);
                    let post = if exp {
                        r.rc == 0 && r.matched == match_ok && r.fallback_render == !match_ok
                    } else {
                        r.rc > 0 && !r.matched
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
