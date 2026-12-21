namespace business_subscriptions_core;

import std;

inline fn cadence_days(cadence: i64) -> i64 {
    if cadence == 1 { return 30; }  // monthly
    if cadence == 2 { return 90; }  // quarterly
    if cadence == 3 { return 365; } // annual
    return 0;
}
