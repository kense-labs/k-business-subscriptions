import std;
import business_subscriptions from "..";

fn main() {
    var s = business_subscriptions::Subscription { active: true, cadence: 1, period_end_day: 30, cycle_seq: 1 };
    let p = business_subscriptions::next_period(s, 2);
    assert(p.ok && p.start_day == 30 && p.end_day == 60 && s.cycle_seq == 2);

    let rep = business_subscriptions::next_period(s, 2);
    assert(!rep.ok && rep.rc == 3 && s.period_end_day == 60);
    assert(business_subscriptions::subscriptions_diagnostic(rep.rc) == "out_of_order_or_replayed_cycle");

    var inact = business_subscriptions::Subscription { active: false, cadence: 1, period_end_day: 0, cycle_seq: 0 };
    let b1 = business_subscriptions::next_period(inact, 1);
    assert(!b1.ok && b1.rc == 1);
    var sq = business_subscriptions::Subscription { active: true, cadence: 2, period_end_day: 0, cycle_seq: 0 };
    assert(business_subscriptions::next_period(sq, 1).end_day == 90);
    var sa = business_subscriptions::Subscription { active: true, cadence: 3, period_end_day: 0, cycle_seq: 0 };
    assert(business_subscriptions::next_period(sa, 1).end_day == 365);
    var sbad = business_subscriptions::Subscription { active: true, cadence: 9, period_end_day: 0, cycle_seq: 0 };
    let b2 = business_subscriptions::next_period(sbad, 1);
    assert(!b2.ok && b2.rc == 2);
    assert(business_subscriptions::subscriptions_diagnostic(0) == "ok");
    assert(business_subscriptions::subscriptions_diagnostic(1) == "subscription_not_active");
    assert(business_subscriptions::subscriptions_diagnostic(2) == "unsupported_billing_cadence");
    print("E2E OK");
}
