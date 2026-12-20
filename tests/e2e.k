import std;
import math;
import stats_arima from "..";

fn main() {
    // Exact AR(1): x_t = 0.5 * x_{t-1} + 2.0 -> 8, 6, 5, 4.5 -> next 4.25
    let xs = [8.0, 6.0, 5.0, 4.5];
    let r = stats_arima::fit_series(xs[..]);
    assert(r.ok && r.stationary && abs(r.phi - 0.5) < 1.0e-12 && abs(r.intercept - 2.0) < 1.0e-12 && abs(r.forecast - 4.25) < 1.0e-12);

    let flat = [3.0, 3.0, 3.0];
    let bad = stats_arima::fit_series(flat[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_arima::arima_diagnostic(bad.rc) == "zero lagged variance");

    let s3 = [1.0, 2.0, 4.0];
    let r3 = stats_arima::fit_series(s3[..]);
    assert(r3.ok && !r3.stationary && abs(r3.phi - 2.0) < 1.0e-12);

    let short = [1.0, 2.0];
    let b1 = stats_arima::fit_series(short[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(stats_arima::arima_diagnostic(0) == "ok");
    assert(stats_arima::arima_diagnostic(1) == "need at least 3 time-series points");
    print("E2E OK");
}
