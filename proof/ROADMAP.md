# p = 11 exact optimality: roadmap

Status 2026-12-16 (step S0013): **PROVED, AXIOM-AUDITED, pending the researcher's review.** `P11.p11_claims`
(`cert/P11Cert/Final.lean`) states the whole frozen claim register with no hypotheses: (C0), (U), (L),
`rho 11 Q = R11`, `IsLeast`, (N1), (N2). Strict checks pass (journal runs 00087–00104); axioms `[propext,
Classical.choice, Quot.sound]`. Details: `REPORT.md` (overall status, §6.10, §7, §9, §10); journal: `PROGRESS.md`.

Remaining (researcher's decisions): research review of the result (§11 checklist); the formal checkpoint snapshot
and the private archive both exceed their 2 GiB limits (REPORT §10.3); an independent clean-room rebuild.

The sections below are the record of the earlier steps.

## Resolved (kernel-checked, axiom-audited, `P11Main.lean`)

| Milestone (handoff) | Result | Lean |
|---|---|---|
| B: exact root, rational enclosure | unique root of the 6-variable system in `Bx`; `R11` bracket to 20 digits | `C0`, `R11_bracket` |
| C: continuous upper bound, critical set | explicit cover at `R11`; 24-vertex cells, 18 contacts, 6 strict circumcenters | `ub_cover`, `U`, `rho_le` |
| C/D: exact stress | positive equilibrium stress on 32 contacts (4 orbit multipliers) | `S1` |
| D: unrestricted near field | every covering with centers in `NB` (half-width 1/80) has `t* ≤ r²` | `NF` |
| D (S0007): wide near field | every covering with centers in `NBW` (half-width 1/40, same centers) has `t* ≤ r²`; forced-witness proof | `NFW`, `NB_sub_NBW` |
| F (part): finite improvement | `rho 11 V < R11` for finite `V ⊆ Q` | `N1`, `N1_set` |
| E/F interface | (L) reduced to the far-field statement; `FarField ↔ LowerBound`; conditional main theorem | `L_of_FF`, `FF_iff_L`, `main_of_FF` |
| E/F interface (S0007) | weaker far-field statement with target `NBW`; `FarFieldW ↔ LowerBound`; conditional main theorem | `FFW_of_FF`, `L_of_FFW`, `FFW_iff_L`, `main_of_FFW` |
| far-field ingredient (S0010, standalone `proto/PigeonR.lean`) | every covering of `Q` by 11 closed disks of radius `r` has `r² ≥ 34/900` | `pigeon_r` |
| far-field ingredient (S0012, standalone `leaf/LeafCore.lean`) | a relaxation-leaf certificate accepted by `chkLeaf` excludes every anchor-labeled covering with `r² < THq` in its box | `leaf_sound` |

## Open (before S0013; resolved by the far-field certificate of step S0013)

1. **(FF) `P11.FarField`**, or the weaker **`P11.FarFieldW`** (target box `N(1/40)`) — each equivalent to (L). Needed for `rho 11 Q = R11`, `IsLeast`, and (N2) unconditionally.
   Form: no normalized anchor-labeled covering at radius `r < R11` outside the near-field box (after the map back by
   `x ↦ 1-x`). This is a finite box-exclusion statement; it needs an exact p = 11 box checker and certificate.

## Gate A assessment: RED (re-assessed in S0004)

Validated estimator (exact p = 9 count of the same tree, 416,525 nodes; estimator low by ×1.87): p = 11 far-field
tree ≈ 5.9·10⁷ uncalibrated, ≈ 1.1·10⁸ calibrated, ≈ 50 × p = 8 (heavy-tailed; uncertain by a factor of several).
Engine changes tried in S0004 — adaptive max–min witnesses, larger radial-leaf range, free-center ordering, split
variants — did not reduce the total robustly (ordering lowers the median probe by 35–40% only). Diagnosis: with
box-based witnesses, exclusion needs all 22 coordinates cut to widths 0.02–0.15; the anchored boxes leave no hole
until depth 27. The far field is out of reach of the p = 8/9 method at p = 11.

## S0005 finding (search for a new far-field principle)

About 94% of the far-field cost lies in configurations within 1% of R11 (excluding radius < 0.99·R11 needs
~1.3·10⁶ nodes instead of ~1.9·10⁷). These form flat valleys around the candidate and four rivals within +0.5%
(critical-cone dimension 9; a 1% radius increase allows center moves of ~0.05 per soft coordinate, while the Voronoi
combinatorics change after ~0.018). Exact line-cover tests, exact finite-mask relaxations (p = 10's principle) on
grids and on ~1,400 Voronoi-vertex witnesses, and free-center hole tests all fail to exclude the valley boxes before
they are 0.02–0.1 wide. See REPORT §6.2.

## S0006 finding (valley bounds by moving witnesses)

S1 holds for arbitrary centers and witness points, so a valley-wide bound needs only the *existence* of witness
points with the right contacts. Deriving them existentially (chord ends, lens tips, closedness: the p = 10 profile
technique) on boxes and bounding r² by the convex minimax over the forced contacts gives a relaxation that follows
the valleys (MWR, REPORT §6.3):

- Far-field estimate on the same probes: 1.79·10⁷ → 2.8·10⁶ (6.4×); every variant tried plateaus there.
- Calibrated, that is about 5·10⁶ nodes, about 2.3 × p = 8, with about 10⁶ leaves that each need heavy certificates.
- The last 1% now costs 3.5× instead of 12×. The residue is a broad base tree of wide boxes.
- On the candidate, an analytic near field 2.4–3.2 times wider than NB is reachable as S1 plus a case analysis.
  It does not shrink the far field.

## S0007 result (option B1 taken: wide near field formalized)

`NFW` proves the near-field bound on `N(1/40)`, twice NF's half-width, without case analysis. All fourteen S1
witnesses are forced: corner owners, the four chord-end chains, and the lens tips of the pairs (1,4) and (4,7).
Certificates: 238 interval checks and 2,662 leaves of a verified bisection checker. The compile now takes about
5 minutes. At `1/32` the corner disks reach the lens tips (floating point), so wider boxes would need the
disjunction branches.

Effect on the far field: none measurable. On the same 2,000 probe paths the estimate is 1.79·10⁷ nodes with
near-field acceptance at 1/80 or at 1/40, and no probe ends in a near-field acceptance (REPORT §6.4).

## S0008 result (option B2 taken: base-tree discovery; REPORT §6.5)

- The S0006 tree's base is not valleys: in 87% of its node mass the boxes contain no covering within 1% of R11.
  The relaxation is weak on wide boxes, mostly of types with at most one 4-disk side.
- Engine changes, same estimator and probes: the mean falls from 3.9·10⁶ to 7.7·10⁵ nodes.
  - type splits at the side-reach thresholds of the free centers;
  - split choice guided by the relaxation values of the children;
  - free-center ordering (needs an extended normalization in Lean).
- Replay pruning of exact subtrees (drop a split when one child's proof also works for the parent) halves the
  tree again (×2.09 weighted below depth 24).
- Combined: about 4–5·10⁵ nodes uncalibrated, 0.7–1.0·10⁶ calibrated (0.3–0.45 × p = 8 by node count).
- Leaves: 46% are relaxation leaves. Each needs a dual certificate (about 11 convex solves in its search) and
  interval proofs of its forced witnesses: up to about 1,900 lens-tip pieces as derived now. That is the new
  bottleneck. No checker for such leaves exists.
- Not helpful: adaptive point branching (800–2,000 solves per box), lens-tip disjunctions with 3–4 alternatives
  (interior coverage stays unconstrained).

## S0009 result (option B3 taken: leaf weight; REPORT §6.6)

- Every leaf of the exact replay-pruned subtrees (305 depth-24 nodes, weighted) was audited. A relaxation leaf needs
  about 7 dual certificates and 15 witnesses (after dual-weight pruning).
- In Lean form (S0007's bisection trees over `(G_i, G_j, μ)`) that is about 500 tree leaves, mostly lens tips
  (about 70 leaves per tip). Plus about 80 dual-certificate primitives.
- Measured unit cost: 27 ms of kernel time and 16 bytes per tree leaf (617-leaf tree of `parts/N_nfw.lean`).
- Projection, calibrated: about 4–8 GB and 800–1,900 kernel-hours, against p = 8's 1 GB and 37 hours. Relaxation
  leaves take 98–99% of the kernel time.
- Reductions that worked:
  - dual pruning (48 → 15 witnesses);
  - adaptive radius pieces (side checks 485 → 84);
  - wider tip regions (region trees about −60%).
- Reductions that did not: sharing with ancestors (×1.02), look-ahead tree splits (×1.06).
- The engine's lower radius (area bound) is not in Lean. The pigeonhole bound `r ≥ √34/30` (12 points, exact,
  easy to formalize) is stronger and gives about the same total (fewer nodes, costlier tips).

## S0010 result (option B4 taken: cheaper tip proofs; REPORT §6.7)

- Better interval forms for the same trees did not help:
  - the bilinear separation identity `sqd(L, G_m) − r² = a·b + 2σμ·cross(a, b)`;
  - a narrower `μ` range;
  - centered (slope) arithmetic.
- A `μ`-free formulation (three polynomial cases per condition) is exact pointwise but too loose in interval form.
- The cost sits in a few near-tangent tip/disk pairs: 2.7% of separation trees carry 70% of their leaves.
- Dropping expensive tips (rerun the certificate search with them banned) plus three-way tip alternatives:
  primitives per relaxation leaf 759 → 384, tree −26%. Projection calibrated: 1.9–3.5 GB and 350–700
  kernel-hours, ×2.6 below S0009, still 10–20 × p = 8 (37 h).
- Lean: `pigeon_r` (`r² ≥ 34/900` for every 11-disk covering of `Q`), standalone `proto/PigeonR.lean`,
  AXIOM-AUDITED.

## S0011 result (option B5 taken: further tip reduction; REPORT §6.8)

- **Three new moves in each leaf's certificate search:**
  - an expensive tip/disk separation becomes an alternative disk (a disjunction branch);
  - tip regions widen to all of `Q`, and tips used only to prove that disks meet get no region;
  - each condition uses the cheaper of the `μ` tree and the `μ`-free tree.
- **Weighted result:** primitives per relaxation leaf 384 → 235. The remainder is no longer mostly tips: side checks
  69, dual certificates 67, tips 57.
- **Checker unit cost (measured on Lean fixtures):** leaves tagged with their certifying expression plus a dyadic
  integer evaluator take 10–12 ms per tree leaf, against 28 ms. Dyadic box endpoints alone change nothing.
- **Projection, calibrated:** 1.8–2.8 GB.
  - With that checker: 114–224 kernel-hours, about 3–6 × p = 8 (37 h).
  - With S0009's unit cost: 220–436 kernel-hours.

## S0012 result (option A1 taken: relaxation-leaf checker; REPORT §6.9)

- **Lean:** `P11.leaf_sound` in `leaf/LeafCore.lean`, AXIOM-AUDITED (journal check PASS, `verify=0; audit=0;
  raw=0`). Certificates are built from facts (box, contacts, alternatives) added by four kinds of step:
  - fixed points;
  - segment meets (connectedness);
  - side chains, with symmetries and radius pieces from `pigeon_r`;
  - lens tips with alternative disks (`chkT` trees).

  They branch with `split` on disjunctions and close with linear dual certificates.
- **Real leaves:** the engine dumps audited leaves (`dumpm=`), and `discovery/s12_export.py` converts them to exact
  certificates. All 14 leaves sampled pass `decide +kernel`, each with an exclusion theorem; the raw axioms are
  clean. Nothing had to be changed or dropped. One separation needed the separated center's coordinates bisected
  too, which `chkT` already allows.
- **Measured kernel cost:**
  - per leaf: 0.8–70 s (median 3 s, mean 13 s);
  - per primitive: about 57 ms per tip-tree leaf and about 11 ms per other primitive;
  - memory: 5–13 GB per file, plus about 35 s to elaborate `LeafCore` per file.
- **Projection for relaxation leaves:** about 240 kernel-hours calibrated at S0011's leaf mix, or about 590 at this
  sample's mean. Tagged and dyadic tip evaluation would cut the tip part about 2–3×.

## Options for the researcher (decision needed, updated after S0012)

A2. **Cheaper tip leaves in Lean.** Tag each tree leaf with its certifying expression, add the dyadic evaluator
    and `μ`-free trees, each with a soundness proof, and re-time the same 14 leaves. This is small and low-risk.
    Expected gain: about 2–3× on the tip share of the kernel time.
A3. **One far-field subtree end to end (next structural milestone).** This needs:
    - the far-field tree checker (box splits, the engine's other leaf kinds, `leaf_sound` at relaxation leaves);
    - the free-center ordering in `M_reduce`;
    - the link `r < R11 → r² < THq`;
    - a generator for the tree.

    Then check a few real depth-24 subtrees completely. This settles the remaining design risk before any large run.
A4. **Authorize a `[[lean_lib]]` entry in `lakefile.toml`** so that `LeafCore` (and later the tree checker) compiles
    once as a library. It is needed before any certificate of real size, since each file now spends about 35 s
    elaborating `LeafCore`.
C. **Stop at the current result.**

Recommendation: A3, then A2 and A4 before a full run.

### Earlier options (after S0011, superseded)


A. **Build the far-field certificate.** About 3.3·10⁵ nodes uncalibrated and 0.9·10⁵ relaxation leaves, projected
   at 1.8–2.8 GB and 114–224 kernel-hours calibrated. Kernel-hours are CPU time; wall time depends on how many
   modules can be checked in parallel within memory.
   Needs, roughly in this order:
   1. a checker for relaxation leaves: dual certificates, disjunction branches, side chains, lens tips with
      alternative disks, `μ`-free leaves, segment meets and fixed points, and its soundness proofs;
   2. the dyadic tagged evaluator and its soundness proof (or accept about 2 × the kernel time with the existing
      `PE` checker);
   3. `pigeon_r` linked in;
   4. the free-center ordering in `normalize` (`M_reduce`);
   5. a float-to-exact generator for the far-field tree;
   6. a `[[lean_lib]]` entry in `lakefile.toml`, which needs your authorization.

   This is a large engineering project, larger than p = 8's certificate code, but no longer an obviously
   infeasible machine budget.
A1. **First milestone of A, recommended if A is wanted:** the relaxation-leaf checker and its soundness proof,
    tested on a handful of real far-field leaves. That settles the checker design and the real per-leaf cost
    before any large run.
C. **Stop at the current result.** Everything except `FarField`/`FarFieldW` is AXIOM-AUDITED. `main_of_FFW` states
   the theorem conditionally under the weaker hypothesis. The far-field cost and design are documented in REPORT
   §6–6.8.

Recommendation: A1 if a complete proof of p = 11 is wanted, because the projection is now within a small multiple
of p = 8. Otherwise C. Further sizing work (B) has diminishing returns.
