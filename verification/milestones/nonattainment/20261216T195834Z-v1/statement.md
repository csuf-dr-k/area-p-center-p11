# Finite non-attainment for p = 11

Milestone `nonattainment/20261216T195834Z-v1` (tag `proof/nonattainment/20261216T195834Z-v1`), problem `area-p-center-p11`.

## Statement

Q = [0,1]^2 (closed); Pt = R x R; sqd = squared Euclidean distance; Cover S F r := 0 <= r and every v in S has some i with sqd v (F i) <= r^2 (closed disks, repeated centers allowed); rho p S := sInf {r | exists F : Fin p -> Pt, (forall i, F i in Q) and Cover S F r}; R11 := sqrt of the t-coordinate of the unique root, in an explicit rational box Bx, of an exact 6-variable algebraic system encoding the doubly mirror-symmetric 4-3-4 layout (21251601649318384587/10^20 < R11 < 21251601649318384588/10^20). Theorem (non-attainment, with the full claim register): for every finite set V of points of Q (including the empty set), rho 11 V < R11 and rho 11 V < rho 11 Q; together with the existence and uniqueness of the root in Bx, the covering of Q at R11, the lower bound (L), rho 11 Q = R11 and IsLeast {r | exists F, Cover Q F r} R11.

## Scope

Proved: (N1) rho 11 V < R11 and (N2) rho 11 V < rho 11 Q for every finite V contained in Q, as part of P11.p11_claims, which also states (C0), (U), (L), rho 11 Q = R11 and IsLeast. Not claimed: anything about infinite proper subsets of Q.

## Formal declarations

| Declaration | File | Observed axioms |
|---|---|---|
| `P11.p11_claims` | `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` | propext, Classical.choice, Quot.sound |

Elaborated types (`#check`):

```
P11.p11_claims : (∃! x, x ∈ P11.Bx ∧ P11.sys x = 0) ∧
  (∃ F, (∀ (i : Fin 11), F i ∈ P11.Q) ∧ P11.Cover P11.Q F P11.R11) ∧
    (∀ (F : Fin 11 → P11.Pt) (r : ℝ), P11.Cover P11.Q F r → P11.R11 ≤ r) ∧
      P11.rho 11 P11.Q = P11.R11 ∧
        IsLeast {r | ∃ F, P11.Cover P11.Q F r} P11.R11 ∧
          (∀ (V : Finset P11.Pt), (∀ v ∈ V, v ∈ P11.Q) → P11.rho 11 ↑V < P11.R11) ∧
            ∀ (V : Finset P11.Pt), (∀ v ∈ V, v ∈ P11.Q) → P11.rho 11 ↑V < P11.rho 11 P11.Q
```

## Fidelity assessment

Lean statement (#check P11.p11_claims): (exists! x, x in Bx and sys x = 0) and (exists F, (forall i : Fin 11, F i in Q) and Cover Q F R11) and (forall (F : Fin 11 -> Pt) (r : R), Cover Q F r -> R11 <= r) and rho 11 Q = R11 and IsLeast {r | exists F, Cover Q F r} R11 and (forall V : Finset Pt, (forall v in V, v in Q) -> rho 11 V < R11) and (forall V : Finset Pt, (forall v in V, v in Q) -> rho 11 V < rho 11 Q). Matches the frozen claim line by line: finite V as Finset including the empty set, strict inequalities for N1 and N2, non-strict for U and L; no hypotheses (REPORT section 9).

## Proof status

VERIFIED_STANDARD_FOUNDATIONS; reproducibility at snapshot: DEVELOPMENT_VERIFIED (not a clean-room test).

## Known limitations

- The far field rests on 2,031 generated certificate modules (about 2.7 GiB of Lean source, about 656 module-build hours); each module was kernel-checked once when Lake built it; no independent replay of the build output (e.g. lean4checker) and no clean-room rebuild has been done.
- The far-field engine and the generators are untrusted float/heuristic tooling; every certificate instruction is re-checked by the Lean kernel.
- Not yet reviewed by the researchers (AXIOM-AUDITED, not RESEARCH-REVIEWED).
