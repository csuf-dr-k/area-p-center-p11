# Provenance

Per-milestone origin, development verification and AI-assistance statements. Absolute local paths are
replaced by placeholders (`<WORKSPACE>`, `<ARCHIVE_HOME>`, `<EVIDENCE>`, `~`).

## `nonattainment/20261216T195834Z-v1`

Research handoff (ZIP, sha256 recorded) with the theorem contract for p = 11; formalization in a local Lean 4.37.0-rc1 / Mathlib workspace over steps S0001-S0013: exact root and upper bound, exact stress, near field and wide near field, finite improvement, reduction of the lower bound to a far-field statement, relaxation-leaf checker, and a far-field certificate library (P11Cert) generated from an exactly replayed branch-and-bound search. Strict checks (verify, axiom audit, raw #print axioms) recorded in the local research journal.

- First verified (UTC): 2026-12-16T19:58:34Z — evidence: researchctl
- Verification completed (UTC): 2026-12-16T20:15:05Z
- Clock: local system clock, UTC, 1 s resolution; NTPSynchronized=no at capture time
- Handoff fingerprint (SHA-256; the handoff itself is retained privately): `b46294f1f048237b2ecc9bbc5d95388231b668d6bc529485de6f9630aa79f102`
- `P11.p11_claims`: researchctl `CHECK_FINISHED` at 2026-12-16T19:58:34Z (Research/ExactOptimalityP11/.autonomy/events.jsonl line 267, step S0013)
- Workspace sources: `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` → `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`, `Research/ExactOptimalityP11/REPORT.md` → `proof/REPORT.md`, `Research/ExactOptimalityP11/ROADMAP.md` → `proof/ROADMAP.md`
- AI assistance: Lean formalization, certificate generation and verification scripts were developed with Claude Code assistance under the authors' direction; the mathematical results are attributed to the authors.

## `optimality/20261216T200011Z-v1`

Research handoff (ZIP, sha256 recorded) with the theorem contract for p = 11; formalization in a local Lean 4.37.0-rc1 / Mathlib workspace over steps S0001-S0013: exact root and upper bound, exact stress, near field and wide near field, finite improvement, reduction of the lower bound to a far-field statement, relaxation-leaf checker, and a far-field certificate library (P11Cert) generated from an exactly replayed branch-and-bound search. Strict checks (verify, axiom audit, raw #print axioms) recorded in the local research journal.

- First verified (UTC): 2026-12-16T20:00:11Z — evidence: researchctl
- Verification completed (UTC): 2026-12-16T20:15:05Z
- Clock: local system clock, UTC, 1 s resolution; NTPSynchronized=no at capture time
- Handoff fingerprint (SHA-256; the handoff itself is retained privately): `b46294f1f048237b2ecc9bbc5d95388231b668d6bc529485de6f9630aa79f102`
- `P11.lowerBound`: researchctl `CHECK_FINISHED` at 2026-12-16T20:00:11Z (Research/ExactOptimalityP11/.autonomy/events.jsonl line 281, step S0013)
- `P11.p11_main`: researchctl `CHECK_FINISHED` at 2026-12-16T19:59:22Z (Research/ExactOptimalityP11/.autonomy/events.jsonl line 274, step S0013)
- Workspace sources: `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` → `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`, `Research/ExactOptimalityP11/REPORT.md` → `proof/REPORT.md`, `Research/ExactOptimalityP11/ROADMAP.md` → `proof/ROADMAP.md`
- AI assistance: Lean formalization, certificate generation and verification scripts were developed with Claude Code assistance under the authors' direction; the mathematical results are attributed to the authors.

# Publication provenance

## Replication

On December 31, 2026 the researcher, Pawel Kalczynski, reported that the replicability of the exact proof for
p = 11 is confirmed. This entry records that report. The logs of that run are not included here.
The milestone records above remain the evidence of the original verification.
Replication is not an independent human review of the mathematics.

## Publication changes

Baseline commit before the publication changes: `d91f1244b02a3a0f5c981b519e2c740d7c744a2b`

On December 31, 2026, `README.md` was rewritten in the format of the p <= 10 repositories, `REFERENCES.md` was
added, and `CITATION.cff`, `THIRD_PARTY.md`, `RELEASE_CHECKLIST.md` and this section were updated.

The `SHA256SUMS` entries were refreshed. The Lean sources, certificates, dependency pins, verification scripts,
research report and milestone records are unchanged from the baseline commit.

After the release, the DOI was added to `README.md`, `CITATION.cff`, `RELEASE_CHECKLIST.md` and this file, and
their `SHA256SUMS` entries were refreshed. Release `v1.0.0`: commit `0bb01b310649c34de0a53fb49dd2eebc106fe2c2`, DOI 10.5281/zenodo.25836223.

Git timestamps alone are not proof of public priority.
