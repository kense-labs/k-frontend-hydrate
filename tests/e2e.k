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
    print("E2E OK");
}
