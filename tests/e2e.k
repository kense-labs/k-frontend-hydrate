import std;
import frontend_hydrate from "..";

fn main() {
    let ok = frontend_hydrate::attach_root(10, 777, 10, 777, true);
    assert(ok.ok && ok.matched && !ok.fallback_render);

    let mis = frontend_hydrate::attach_root(10, 777, 12, 777, true);
    assert(!mis.ok && mis.rc == 2);
    assert(frontend_hydrate::hydrate_diagnostic(mis.rc) == "hydration_mismatch_strict");

    let fb = frontend_hydrate::attach_root(10, 777, 12, 777, false);
    assert(fb.ok && !fb.matched && fb.fallback_render);
    assert(frontend_hydrate::hydrate_diagnostic(0) == "ok");
    assert(frontend_hydrate::hydrate_diagnostic(1) == "invalid_ssr_or_client_root");
    assert(frontend_hydrate::hydrate_diagnostic(2) == "hydration_mismatch_strict");
    assert(frontend_hydrate::hydrate_diagnostic(99) == "unknown_error");
    let cov_bad = frontend_hydrate::attach_root(0, 777, 10, 777, true);
    assert(!cov_bad.ok && cov_bad.rc == 1);
    print("E2E OK");
}
