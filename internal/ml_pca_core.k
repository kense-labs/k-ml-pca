namespace ml_pca_core;

import std;
import math;

inline fn eig2_top(cxx: f64, cxy: f64, cyy: f64, lam1: f64&, lam2: f64&, vx: f64&, vy: f64&) {
    let tr = cxx + cyy;
    let diff = cxx - cyy;
    let disc = sqrt(diff * diff + 4.0 * cxy * cxy);
    lam1 = 0.5 * (tr + disc);
    lam2 = 0.5 * (tr - disc);
    if abs(cxy) > 1.0e-12 {
        let ux = lam1 - cyy;
        let uy = cxy;
        let nm = sqrt(ux * ux + uy * uy);
        vx = ux / nm;
        vy = uy / nm;
    } else if cxx >= cyy {
        vx = 1.0; vy = 0.0;
    } else {
        vx = 0.0; vy = 1.0;
    }
}
