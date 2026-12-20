import std;
import business_subscriptions from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let acts: const bool[2] = [false, true];
    let cads: const i64[2]  = [1, 9];
    let seqs: const i64[4]  = [0, 1, 2, 4];
    for ai in 0..2 {
        for ci in 0..2 {
            for si in 0..4 {
                var s = business_subscriptions::Subscription { active: acts[ai], cadence: cads[ci], period_end_day: 30, cycle_seq: 1 };
                let exp = acts[ai] && cads[ci] == 1 && seqs[si] == 2;
                let r = business_subscriptions::next_period(s, seqs[si]);
                let post = if exp { r.rc == 0 && r.start_day == 30 && r.end_day == 60 && s.cycle_seq == 2 } else { r.rc > 0 && s.period_end_day == 30 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
