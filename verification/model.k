import std;
import math;
import ml_pca from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for flat in 0..2 {
            for slant in 0..2 {
                var x: f64[>..] = [];
                var y: f64[>..] = [];
                for i in 0..n {
                    x.push(if flat == 1 { 1.0 } else { (i * 2) * 1.0 });
                    y.push(if flat == 1 { 1.0 } else if slant == 1 { (i * 2) * 1.0 } else { (i % 2) * 0.5 });
                }
                let res = ml_pca::principal_components(x[..], y[..]);
                let expected = n >= 2 && flat == 0;
                let post = if expected {
                    res.rc == 0 && res.explained_ratio >= 0.5 - 1.0e-12 && res.explained_ratio <= 1.0 + 1.0e-12 && abs(res.pc1_x * res.pc1_x + res.pc1_y * res.pc1_y - 1.0) < 1.0e-11
                } else {
                    res.rc > 0
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
