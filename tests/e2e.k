import std;
import math;
import ml_pca from "..";

fn main() {
    let x = [1.0, 2.0, 3.0, 4.0];
    let y = [1.0, 2.0, 3.0, 4.0];
    let r = ml_pca::principal_components(x[..], y[..]);
    assert(r.ok && abs(r.explained_ratio - 1.0) < 1.0e-12 && abs(r.pc1_x * r.pc1_x + r.pc1_y * r.pc1_y - 1.0) < 1.0e-12);

    let flat = [2.0, 2.0, 2.0];
    let bad = ml_pca::principal_components(flat[..], flat[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_pca::pca_diagnostic(bad.rc) == "zero total variance");
    print("E2E OK");
}
