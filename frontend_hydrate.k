namespace frontend_hydrate;

import std;
import .internal.frontend_hydrate_core;

struct HydrateResult {
    ok:              bool = false,
    rc:              i64  = 0,
    matched:         bool = false,
    fallback_render: bool = false,
}

inline fn hydrate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ssr_or_client_root"; }
    if rc == 2 { return "hydration_mismatch_strict"; }
    return "unknown_error";
}

inline fn attach_root(ssr_nodes: i64, ssr_sig: i64, client_nodes: i64, client_sig: i64, strict: bool) -> HydrateResult {
    if !frontend_hydrate_core::valid_tree(ssr_nodes, ssr_sig) || !frontend_hydrate_core::valid_tree(client_nodes, client_sig) {
        return HydrateResult { ok: false, rc: 1, .. };
    }
    if ssr_sig != client_sig || ssr_nodes != client_nodes {
        if strict {
            return HydrateResult { ok: false, rc: 2, matched: false, fallback_render: false };
        }
        return HydrateResult { ok: true, rc: 0, matched: false, fallback_render: true };
    }
    return HydrateResult { ok: true, rc: 0, matched: true, fallback_render: false };
}
