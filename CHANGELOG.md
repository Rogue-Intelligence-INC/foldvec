# Changelog

## v0.1.2

- Separate execution-status checks from output-value verification. Status-only matches report `partially_verified` and「数值未验证」. On the same reference case, status-only and successful status-plus-value checks yield 0.685 and 0.860 respectively.
- Compute the verification factor from the signed means of executed non-value and output-value checks. Surface the individual outcomes in the credibility factor. Missing output fields no longer match explicit null expectations.
- Use one `spec_only` rejection contract across `pilot` and `evaluate_case`. Batch selection reports unavailable adapters before running and loopback HTTP returns the same structured 400 response for both endpoints.
- Retain the experimental, non-authoritative scope and encrypted source distribution. No new blind or full regression result is claimed.


## v0.1.1

- Fix `/eval-case` verification semantics: no oracle now yields `not_verified_no_oracle` and `all_declared_checks_pass=null`; never `true` on computation-only results.
- Add auditable credibility algebra `C=clamp01(0.35*E+0.35*V+0.20*S+0.10*K-P)` with factors, bands, scope cap, and reference examples in SDK/CLI/HTTP responses.
- Unify input/rejection contracts with structured bounded errors (`invalid_input`, `missing_data`, `unsupported_operator`, `spec_only`).
- Add `adapter_available` / `adapter_kind` / `selection_contract` to menu; spec-only candidates no longer look like empty passes.
- Add deterministic development holdout-style simulation artifact; explicitly not blind.
- Repair corrupted Chinese README/SDK docs and make examples runnable.
- Package version bumped to `0.1.1`.

## v0.1.0

- Initial encrypted FoldVec SDK release.
