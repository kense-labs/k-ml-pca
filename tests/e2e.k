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

    let s1 = [1.0];
    let b1 = ml_pca::principal_components(s1[..], s1[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_pca::pca_diagnostic(0) == "ok");
    assert(ml_pca::pca_diagnostic(1) == "need at least 2 paired 2D samples");
    let hx = [0.0, 2.0];
    let hy = [1.0, 1.0];
    let rh = ml_pca::principal_components(hx[..], hy[..]);
    assert(rh.ok && abs(rh.pc1_x - 1.0) < 1.0e-12 && abs(rh.pc1_y) < 1.0e-12);
    let vx = [1.0, 1.0];
    let vy = [0.0, 2.0];
    let rv = ml_pca::principal_components(vx[..], vy[..]);
    assert(rv.ok && abs(rv.pc1_x) < 1.0e-12 && abs(rv.pc1_y - 1.0) < 1.0e-12);
    print("E2E OK");
}
