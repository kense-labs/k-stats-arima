namespace stats_arima;

import std;
import math;
import .internal.stats_arima_core;

struct Ar1Fit {
    ok:         bool = false,
    rc:         i64  = 0,
    phi:        f64  = 0.0,
    intercept:  f64  = 0.0,
    forecast:   f64  = 0.0,
    stationary: bool = false,
}

inline fn arima_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 3 time-series points"; }
    return "zero lagged variance";
}

inline fn fit_series(xs: const f64[:]) -> Ar1Fit {
    let n = xs.len;
    if n < 3 {
        return Ar1Fit { ok: false, rc: 1, .. };
    }
    let m_prev = stats_arima_core::lag_mean(xs, 0, n - 1);
    let m_curr = stats_arima_core::lag_mean(xs, 1, n);
    var num = 0.0;
    var den = 0.0;
    for i in 1..n {
        let dx = xs[i - 1] - m_prev;
        let dy = xs[i] - m_curr;
        num += dx * dy;
        den += dx * dx;
    }
    if den <= 1.0e-14 {
        return Ar1Fit { ok: false, rc: 2, .. };
    }
    let phi = num / den;
    let c = m_curr - phi * m_prev;
    let f1 = c + phi * xs[n - 1];
    return Ar1Fit { ok: true, rc: 0, phi: phi, intercept: c, forecast: f1, stationary: abs(phi) < 1.0 };
}
