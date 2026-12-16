# Area p-center problem for p = 11

> **Private development archive.** Dated, machine-checked research milestones kept in a private
> repository. Development verification is **not** an independent clean-room reproduction and **not**
> peer review. This is not a public release.

Exact results for covering the closed unit square by eleven closed Euclidean disks of equal minimum radius: the exact optimal radius R11 of the doubly mirror-symmetric 4-3-4 layout, its global optimality, and finite non-attainment, formally verified in Lean 4 with Mathlib.

## Results

| Claim | Status | Lean declaration(s) | First verified (UTC) | Milestone tag |
|---|---|---|---|---|
| `nonattainment` — Finite non-attainment for p = 11 | VERIFIED_STANDARD_FOUNDATIONS | `P11.p11_claims` | 2026-12-16T19:58:34Z | `proof/nonattainment/20261216T195834Z-v1` |
| `optimality` — Exact global minimum covering radius for p = 11 | VERIFIED_STANDARD_FOUNDATIONS | `P11.lowerBound`, `P11.p11_main` | 2026-12-16T20:00:11Z | `proof/optimality/20261216T200011Z-v1` |

## Exact statements

### Finite non-attainment for p = 11 (`nonattainment`, revision 1)

**Statement.** Q = [0,1]^2 (closed); Pt = R x R; sqd = squared Euclidean distance; Cover S F r := 0 <= r and every v in S has some i with sqd v (F i) <= r^2 (closed disks, repeated centers allowed); rho p S := sInf {r | exists F : Fin p -> Pt, (forall i, F i in Q) and Cover S F r}; R11 := sqrt of the t-coordinate of the unique root, in an explicit rational box Bx, of an exact 6-variable algebraic system encoding the doubly mirror-symmetric 4-3-4 layout (21251601649318384587/10^20 < R11 < 21251601649318384588/10^20). Theorem (non-attainment, with the full claim register): for every finite set V of points of Q (including the empty set), rho 11 V < R11 and rho 11 V < rho 11 Q; together with the existence and uniqueness of the root in Bx, the covering of Q at R11, the lower bound (L), rho 11 Q = R11 and IsLeast {r | exists F, Cover Q F r} R11.

**Scope.** Proved: (N1) rho 11 V < R11 and (N2) rho 11 V < rho 11 Q for every finite V contained in Q, as part of P11.p11_claims, which also states (C0), (U), (L), rho 11 Q = R11 and IsLeast. Not claimed: anything about infinite proper subsets of Q.

**Formal declarations.**

- `P11.p11_claims` in `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`; axioms: propext, Classical.choice, Quot.sound

Elaborated types: `verification/milestones/nonattainment/20261216T195834Z-v1/statements.log`.

**Known limitations.**

- The far field rests on 2,031 generated certificate modules (about 2.7 GiB of Lean source, about 656 module-build hours); each module was kernel-checked once when Lake built it; no independent replay of the build output (e.g. lean4checker) and no clean-room rebuild has been done.
- The far-field engine and the generators are untrusted float/heuristic tooling; every certificate instruction is re-checked by the Lean kernel.
- Not yet reviewed by the researchers (AXIOM-AUDITED, not RESEARCH-REVIEWED).

### Exact global minimum covering radius for p = 11 (`optimality`, revision 1)

**Statement.** Q = [0,1]^2 (closed); Pt = R x R; sqd = squared Euclidean distance; Cover S F r := 0 <= r and every v in S has some i with sqd v (F i) <= r^2 (closed disks, repeated centers allowed); rho p S := sInf {r | exists F : Fin p -> Pt, (forall i, F i in Q) and Cover S F r}; R11 := sqrt of the t-coordinate of the unique root, in an explicit rational box Bx, of an exact 6-variable algebraic system encoding the doubly mirror-symmetric 4-3-4 layout (21251601649318384587/10^20 < R11 < 21251601649318384588/10^20). Theorem (optimality): (L) for every F : Fin 11 -> Pt (centers anywhere in the plane) and every real r, Cover Q F r implies R11 <= r; the candidate layout covers Q at R11 with centers in Q; hence rho 11 Q = R11, and R11 is the least r such that some F covers Q at radius r (IsLeast {r | exists F, Cover Q F r} R11).

**Scope.** Proved: the lower bound (L) with unrestricted centers, the existence of an optimal layout with centers in Q, rho 11 Q = R11 and IsLeast. Conventions: closed unit square, closed Euclidean disks, centers unrestricted in (L), restricted to Q in rho. Not claimed: uniqueness of the optimal layout or minimality of a critical set.

**Formal declarations.**

- `P11.lowerBound` in `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`; axioms: propext, Classical.choice, Quot.sound
- `P11.p11_main` in `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`; axioms: propext, Classical.choice, Quot.sound

Elaborated types: `verification/milestones/optimality/20261216T200011Z-v1/statements.log`.

**Known limitations.**

- The far field rests on 2,031 generated certificate modules (about 2.7 GiB of Lean source, about 656 module-build hours); each module was kernel-checked once when Lake built it; no independent replay of the build output (e.g. lean4checker) and no clean-room rebuild has been done.
- The far-field engine and the generators are untrusted float/heuristic tooling; every certificate instruction is re-checked by the Lean kernel.
- Not yet reviewed by the researchers (AXIOM-AUDITED, not RESEARCH-REVIEWED).

## What is not claimed

- Only the claims listed above are asserted, each exactly as stated and within its scope. A claim does
  not imply any other property (for example, exact optimality does not by itself imply attainment,
  non-attainment, minimality or uniqueness) unless that property is listed as a separate claim.
- Conditional, literature-dependent or hybrid claims are not unconditional fully formal results.
- Development verification was run by the authors' tooling; the independent clean-room test is pending
  unless `RELEASE_CHECKLIST.md` records it.

## Reproduce

Requirements: Linux (tested on Ubuntu), Git, Bash, GNU coreutils (`sha256sum`), Python 3 (standard
library only) and [Elan](https://github.com/leanprover/elan). Lean is pinned by `lean-toolchain` (`leanprover/lean4:v4.37.0-rc1`);
Mathlib and every other package are pinned by `lake-manifest.json`.

```bash
bash verify.sh
```

`verify.sh` (1) checks `SHA256SUMS`; (2) fetches the pinned dependencies and the official Mathlib build
cache with `lake exe cache get` — a trust boundary: prebuilt Mathlib `.olean` files from the Mathlib cache
(build Mathlib from source instead to avoid it; this is much slower); (3) compares the checked-out revision
of every package with `lake-manifest.json`; (4) builds any required certificate libraries; (5) elaborates
each principal theorem from a temporary copy (sources are never modified) and audits its transitive
axioms against an exact per-theorem allowlist; (6) re-checks `SHA256SUMS`. Expected last line:
`PASS: all archived claims verified`. Results are written to `verification-run/<UTC>/`.

To reproduce one milestone exactly: `git checkout <milestone tag>` then `bash verify.sh`; its frozen input
manifest is `verification/milestones/<claim>/<UTC>-v<N>/source.sha256` (`sha256sum -c` from the repository root).

Observed development resources (per principal source file):

- `nonattainment` / `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`: wall 4.84 s, peak process RSS 4.08 GiB (development machine; checking only, certificate generation was not re-run)
- `optimality` / `Research/ExactOptimalityP11/cert/P11Cert/Final.lean`: wall 4.84 s, peak process RSS 4.08 GiB (development machine; checking only, certificate generation was not re-run)

## Evidence layout

- `verification/milestones/<claim>/<UTC>-v<N>/`: `claim.json`, `statement.md`, `statements.log`, `axioms.log`,
  `compile.log`, `environment.txt`, `audit-report.json`, `source.sha256` (frozen at the proof commit).
- `verification/receipts/<claim>/<UTC>-v<N>.json`: server-generated private issue receipt (later commit).
- `RESULTS.md` and `verification/ledger.jsonl`: append-only chronology.
- Logs are sanitized copies (absolute local paths replaced by placeholders); originals are retained privately.

## License

- Original proof code, verification scripts and other software (`*.lean`, `*.py`, `*.sh`, generated
  original certificate code): **Apache-2.0** — see `LICENSE`.
- Original mathematical exposition and documentation (`proof/`, Markdown files, author-owned PDFs
  and figures): **CC-BY-4.0** — see `LICENSE-DOCS`.
- Verification logs, hashes, ledgers and receipts are factual records included for verification;
  no separate license is asserted for them.
- Dependencies (Lean, Mathlib and the packages pinned in `lake-manifest.json`) keep their own terms; see
  `THIRD_PARTY.md`. GitHub's license detection may show only the code license.
- See `NOTICE` for scope and exclusions. A license is a grant of rights, not a confidentiality control.

## Citation

See `CITATION.cff`.

## Provenance and AI assistance

See `PROVENANCE.md`.
