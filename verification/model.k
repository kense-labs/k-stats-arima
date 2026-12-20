import std;
import math;
import stats_arima from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 2..5 {
        for mode in 0..3 {
            var xs: f64[>..] = [];
            var v = 8.0;
            for i in 0..n {
                xs.push(v);
                if mode == 1 { v = 0.5 * v; }
                else if mode == 2 { v = 2.0 * v; }
            }
            let res = stats_arima::fit_series(xs[..]);
            let exp = n >= 3 && mode > 0;
            let post = if exp {
                res.rc == 0 && (mode == 1 && res.stationary && abs(res.phi - 0.5) < 1.0e-11 || mode == 2 && !res.stationary && abs(res.phi - 2.0) < 1.0e-11)
            } else {
                res.rc > 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
