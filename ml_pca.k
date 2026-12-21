namespace ml_pca;

import std;
import math;
import .internal.ml_pca_core;

struct Pca2D {
    ok:              bool = false,
    rc:              i64  = 0,
    pc1_x:           f64  = 0.0,
    pc1_y:           f64  = 0.0,
    explained_ratio: f64  = 0.0,
}

inline fn pca_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 2 paired 2D samples"; }
    return "zero total variance";
}

inline fn principal_components(x: const f64[:], y: const f64[:]) -> Pca2D {
    let n = x.len;
    if n < 2 || y.len != n {
        return Pca2D { ok: false, rc: 1, .. };
    }
    var mx = 0.0; var my = 0.0;
    for i in 0..n { mx += x[i]; my += y[i]; }
    mx /= (n * 1.0); my /= (n * 1.0);
    var cxx = 0.0; var cxy = 0.0; var cyy = 0.0;
    for i in 0..n {
        let dx = x[i] - mx;
        let dy = y[i] - my;
        cxx += dx * dx;
        cxy += dx * dy;
        cyy += dy * dy;
    }
    let tot = cxx + cyy;
    if tot <= 1.0e-14 {
        return Pca2D { ok: false, rc: 2, .. };
    }
    var l1 = 0.0; var l2 = 0.0; var vx = 0.0; var vy = 0.0;
    ml_pca_core::eig2_top(cxx, cxy, cyy, l1, l2, vx, vy);
    return Pca2D { ok: true, rc: 0, pc1_x: vx, pc1_y: vy, explained_ratio: l1 / tot };
}
