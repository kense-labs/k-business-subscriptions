import std;
import business_subscriptions from "..";

fn main() {
    var s = business_subscriptions::Subscription { active: true, cadence: 1, period_end_day: 30, cycle_seq: 1 };
    let p = business_subscriptions::next_period(s, 2);
    assert(p.ok && p.start_day == 30 && p.end_day == 60 && s.cycle_seq == 2);

    let rep = business_subscriptions::next_period(s, 2);
    assert(!rep.ok && rep.rc == 3 && s.period_end_day == 60);
    assert(business_subscriptions::subscriptions_diagnostic(rep.rc) == "out_of_order_or_replayed_cycle");
    print("E2E OK");
}
