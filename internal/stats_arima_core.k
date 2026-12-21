namespace stats_arima_core;

import std;

inline fn lag_mean(xs: const f64[:], start: i64, end: i64) -> f64 {
    var s = 0.0;
    for i in start..end { s += xs[i]; }
    return s / ((end - start) * 1.0);
}
