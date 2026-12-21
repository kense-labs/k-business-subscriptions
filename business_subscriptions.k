namespace business_subscriptions;

import std;
import .internal.business_subscriptions_core;

struct Subscription {
    active:         bool = true,
    cadence:        i64  = 1,
    period_end_day: i64  = 0,
    cycle_seq:      i64  = 0,
}

struct PeriodPlan {
    ok:        bool = false,
    rc:        i64  = 0,
    start_day: i64  = 0,
    end_day:   i64  = 0,
    cycle_seq: i64  = 0,
}

inline fn subscriptions_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "subscription_not_active"; }
    if rc == 2 { return "unsupported_billing_cadence"; }
    return "out_of_order_or_replayed_cycle";
}

inline fn next_period(sub: Subscription&, cycle_seq: i64) -> PeriodPlan {
    if !sub.active {
        return PeriodPlan { ok: false, rc: 1, .. };
    }
    let days = business_subscriptions_core::cadence_days(sub.cadence);
    if days == 0 {
        return PeriodPlan { ok: false, rc: 2, .. };
    }
    if cycle_seq != sub.cycle_seq + 1 {
        return PeriodPlan { ok: false, rc: 3, .. };
    }
    let start = sub.period_end_day;
    let end_d = start + days;
    sub.period_end_day = end_d;
    sub.cycle_seq = cycle_seq;
    return PeriodPlan { ok: true, rc: 0, start_day: start, end_day: end_d, cycle_seq: cycle_seq };
}
