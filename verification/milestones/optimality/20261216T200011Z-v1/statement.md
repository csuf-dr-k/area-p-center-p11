# Exact global minimum covering radius for p = 11

Milestone `optimality/20261216T200011Z-v1` (tag `proof/optimality/20261216T200011Z-v1`), problem `area-p-center-p11`.

## Statement

Q = [0,1]^2 (closed); Pt = R x R; sqd = squared Euclidean distance; Cover S F r := 0 <= r and every v in S has some i with sqd v (F i) <= r^2 (closed disks, repeated centers allowed); rho p S := sInf {r | exists F : Fin p -> Pt, (forall i, F i in Q) and Cover S F r}; R11 := sqrt of the t-coordinate of the unique root, in an explicit rational box Bx, of an exact 6-variable algebraic system encoding the doubly mirror-symmetric 4-3-4 layout (21251601649318384587/10^20 < R11 < 21251601649318384588/10^20). Theorem (optimality): (L) for every F : Fin 11 -> Pt (centers anywhere in the plane) and every real r, Cover Q F r implies R11 <= r; the candidate layout covers Q at R11 with centers in Q; hence rho 11 Q = R11, and R11 is the least r such that some F covers Q at radius r (IsLeast {r | exists F, Cover Q F r} R11).

## Scope

Proved: the lower bound (L) with unrestricted centers, the existence of an optimal layout with centers in Q, rho 11 Q = R11 and IsLeast. Conventions: closed unit square, closed Euclidean disks, centers unrestricted in (L), restricted to Q in rho. Not claimed: uniqueness of the optimal layout or minimality of a critical set.

## Formal declarations

| Declaration | File | Observed axioms |
|---|---|---|
| `P11.lowerBound` | `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` | propext, Classical.choice, Quot.sound |
| `P11.p11_main` | `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` | propext, Classical.choice, Quot.sound |

Elaborated types (`#check`):

```
P11.lowerBound : P11.LowerBound
P11.p11_main : (P11.rho 11 P11.Q = P11.R11 ∧
    IsLeast {r | ∃ F, P11.Cover P11.Q F r} P11.R11 ∧
      ∀ (V : Finset P11.Pt), (∀ v ∈ V, v ∈ P11.Q) → P11.rho 11 ↑V < P11.rho 11 P11.Q) ∧
  P11.FarFieldW
```

## Fidelity assessment

Lean statements (#check): P11.lowerBound : P11.LowerBound, where LowerBound := forall (F : Fin 11 -> Pt) (r : R), Cover Q F r -> R11 <= r; P11.p11_main : (rho 11 Q = R11 and IsLeast {r | exists F, Cover Q F r} R11 and forall V : Finset Pt, (forall v in V, v in Q) -> rho 11 V < rho 11 Q) and FarFieldW. These match the frozen claim exactly: same quantifiers (all F, all real r), same domains (centers unrestricted in (L), in Q for rho), non-strict inequalities, closed disks and closed square; no hypotheses. Definitions checked with #print (REPORT section 9).

## Proof status

VERIFIED_STANDARD_FOUNDATIONS; reproducibility at snapshot: DEVELOPMENT_VERIFIED (not a clean-room test).

## Known limitations

- The far field rests on 2,031 generated certificate modules (about 2.7 GiB of Lean source, about 656 module-build hours); each module was kernel-checked once when Lake built it; no independent replay of the build output (e.g. lean4checker) and no clean-room rebuild has been done.
- The far-field engine and the generators are untrusted float/heuristic tooling; every certificate instruction is re-checked by the Lean kernel.
- Not yet reviewed by the researchers (AXIOM-AUDITED, not RESEARCH-REVIEWED).
