# p = 11 exact optimality: report

**Overall status: PROVED — AXIOM-AUDITED, pending the researcher's review (step S0013, 2026-12-16).**
The exact optimality of the 4–3–4 candidate for p = 11 and finite non-attainment are proved unconditionally:
`P11.p11_claims` in `cert/P11Cert/Final.lean` (sha256 `1043aea0…d03f`) states the whole frozen claim register — (C0)
the unique root in `Bx`, (U) the candidate covers `Q` at `R11`, (L) every covering of `Q` by eleven closed disks of
radius `r` (centers anywhere in the plane) has `R11 ≤ r`, `rho 11 Q = R11`, `IsLeast {r | ∃ F, Cover Q F r} R11`,
(N1) `rho 11 V < R11` and (N2) `rho 11 V < rho 11 Q` for every finite `V ⊆ Q` — with no hypotheses. Strict checks
(`verify.sh`, `audit_theorem.sh`, raw `#print axioms`) pass for `P11.p11_claims`, `P11.p11_main`, `P11.lowerBound`,
`P11.farFieldO`, `P11.L_of_goodN2` and `P11.main_of_goodN2`; each depends on `[propext, Classical.choice,
Quot.sound]` only (§7). The far field is a kernel-checked certificate library `P11Cert` of 2,038 modules (2.73 GiB of
generated Lean source, §6.10). The researcher has not reviewed the result; nothing is labeled RESEARCH-REVIEWED.

**Mathematical finding of step S0013 (§6.10.3).** The certificate's per-box goal had to accept a second labeling of
the optimum: at the candidate, the anchor `(1/2, 1)` is equidistant from the two top centers and the two free
centers are equidistant from the center of the square, so the optimal layout with labels 5 and 10 exchanged
satisfies every normalization of the far-field goal and lies outside the near-field box. The goal `NGoal2` accepts
both labelings (`P11Cert.Swap`); the theorem is unaffected.

**Status before step S0013 (kept for the record): INCOMPLETE.** The candidate value `R11`, the upper bound, the exact stress, the near field, the
finite improvement and the reduction of the lower bound to one finite far-field statement are kernel-checked and
axiom-audited. Step S0007 added `NFW`, an unconditional near-field theorem on a box twice as wide as `NB`
(`N(1/40)`, §4, §6.4), and with it a weaker far-field hypothesis `FarFieldW` (target box `N(1/40)`). The far-field
statement itself (`P11.FarField` or `P11.FarFieldW`, each equivalent to the lower bound (L)) is **not proved**.
Hence `rho 11 Q = R11`, `IsLeast … R11` and finite non-attainment (N2) are proved only **conditionally** on
`FarFieldW` (`main_of_FFW`; as an explicit hypothesis, not an axiom).

**Far-field feasibility gate (Gate A): RED.** With the engine as improved in step S0004 and an estimator validated
on p = 9, the projected far-field tree is about 1·10⁸ nodes, roughly 50 times the completed p = 8 certificate; the
estimate is dominated by single probes (heavy tail) and uncertain by a factor of several, but every estimate made is
at least 2.6 × p = 8 uncalibrated and ≥ 18 × calibrated (§6). Five engine changes did not reduce it robustly (§6.1), and a search for a
new bounding principle (§6.2) found that ~94% of the cost lies in flat near-optimal valleys within 1% of R11. In
step S0006 (§6.3) a new relaxation that follows the valleys ("moving witnesses", built on the exact stress inequality
S1) cut the estimate 6.4×, to about 2.3 × p = 8 calibrated, but with much heavier leaves; the gate stays red. The
wide near field of step S0007 leaves the estimate unchanged (§6.4). In step S0008 (§6.5), type-aligned splits,
relaxation-guided split choice, ordering of the free centers and replay pruning cut the node count another 8–10×,
to about 0.3–0.45 × p = 8 calibrated. About half of the leaves are relaxation leaves with heavy certificates, so the
gate stays red on certificate weight rather than node count. Step S0009 (§6.6) measured that weight: about
600–750 interval primitives per relaxation leaf, mostly lens-tip bisection trees. At the measured 27 ms per tree
leaf that projects to about 4–8 GB and 800–1,900 kernel-hours calibrated, against p = 8's 1 GB and 37 hours.
Step S0010 (§6.7) cut this ×2.6, to about 2–3.5 GB and 350–700 kernel-hours calibrated (still 10–20 × p = 8), by
dropping expensive lens tips and allowing three-way tip alternatives. It also proved the pigeonhole radius bound
`pigeon_r` (`r² ≥ 34/900`, standalone, AXIOM-AUDITED). Step S0011 (§6.8) turns expensive tip separations into
alternative disks, widens tip regions to all of `Q`, and uses the cheaper of two tree forms. It also measured a
checker design (tagged leaves, dyadic integer evaluation) at about 10–12 ms instead of 28 ms per tree leaf.
Together these give about 1.8–2.8 GB and 114–224 kernel-hours calibrated, about 3–6 × p = 8.
Step S0012 (§6.9) built the checker for relaxation leaves: `P11.leaf_sound` in `leaf/LeafCore.lean`, KERNEL-CHECKED
and AXIOM-AUDITED as a component. Fourteen real far-field leaves were exported exactly and pass the kernel check in
0.8–70 s each. Measured cost: about 57 ms per tip-tree leaf and 11 ms per other primitive. That puts the relaxation
leaves at about 240–590 kernel-hours calibrated with this checker, before tagged or dyadic evaluation.
Producing a certificate would also need a `lakefile.toml` change. Both need a decision by the researcher (§10).

Date: 2026-12-12. Steps S0001–S0003 and S0007 (wide near field) of the journal (`PROGRESS.md`) are closed by
formal checkpoints; S0004, S0005 and S0006 (discovery only: far-field engine, bounding principles, valley bounds)
by analysis checkpoints, as are S0008 (base-tree discovery) and S0009 (leaf weight); S0010 (cheaper tips, with the standalone lemma `pigeon_r`)
is closed by a formal checkpoint, S0011 (further tip reduction) by an analysis checkpoint, S0012 (leaf checker
`leaf_sound`) by a formal checkpoint. Nothing has been reviewed by the researcher;
no result is labeled RESEARCH-REVIEWED.

## 1. Claim (frozen at intake, journal SPEC_READY)

- `Q = [0,1]²` (closed), `Pt = ℝ × ℝ`, `sqd u v = (u.1-v.1)² + (u.2-v.2)²` (Euclidean, not Mathlib's sup metric).
- `Cover S F r := 0 ≤ r ∧ ∀ v ∈ S, ∃ i, sqd v (F i) ≤ r²` (closed disks, repeated centers allowed).
- `Feas p S := {r | ∃ F : Fin p → Pt, (∀ i, F i ∈ Q) ∧ Cover S F r}`, `rho p S := sInf (Feas p S)`.
- `R11` := radius of the doubly mirror-symmetric 4–3–4 candidate, the unique root of an exact system in an explicit
  rational box; numerically `R11 ≈ 0.21251601649318384587`.
- Claims: (C0) existence/uniqueness of the root and the bracket; (U) `∃ F, (∀ i, F i ∈ Q) ∧ Cover Q F R11`;
  (L) `∀ G r, Cover Q G r → R11 ≤ r` (centers unrestricted); hence `rho 11 Q = R11` and
  `IsLeast {r | ∃ F, Cover Q F r} R11`; (N1) `rho 11 V < R11` for every finite `V ⊆ Q`;
  (N2) `rho 11 V < rho 11 Q`.

## 2. Results and status

File: `P11Main.lean` (2,039,743 bytes, sha256 `c5d04e95f7eab3d049c053867aa66ce8db35a928368597d50562783dd6997e51`,
step S0007), built by `generators/build.py` from `parts/` (§8). Namespace `P11`. The unconditional results of step
S0013 are in the Lake library `P11Cert` (`cert/P11Cert/`, §6.10); its module `P11Cert.Base` contains the 14 parts of
`P11Main.lean` with byte-identical bodies (checked part by part, §9), so every `P11Main.lean` declaration below is
also a declaration of `P11Cert.Base` with the same statement and proof. Line numbers refer to
`P11Main.lean`. Parts present before S0007 are unchanged, so their line numbers are unchanged too.

| Claim | Lean declaration (line) | Status |
|---|---|---|
| C0 | `theorem C0 : ∃! x : Fin 6 → ℝ, x ∈ Bx ∧ sys x = 0` (595) | AXIOM-AUDITED |
| C0 bracket | `theorem R11_bracket : (21251601649318384587 / 10 ^ 20 : ℝ) < R11 ∧ R11 < 21251601649318384588 / 10 ^ 20` (641) | AXIOM-AUDITED |
| U | `theorem ub_cover : (∀ i, Fc i ∈ Q) ∧ Cover Q Fc R11` (1623); `theorem U : ∃ F : Fin 11 → Pt, (∀ i, F i ∈ Q) ∧ Cover Q F R11` (3442) | AXIOM-AUDITED |
| upper bound on rho | `theorem rho_le : rho 11 Q ≤ R11` (3450) | AXIOM-AUDITED |
| exact stress | `theorem S1 (W : Fin 24 → Pt) (G : Fin 11 → Pt) (s : ℝ) (side coordinates of W) (hs : ∀ x ∈ INC11, sqd (W x.1) (G x.2) ≤ s) : rt ≤ s` (2075) | AXIOM-AUDITED |
| near field | `theorem NF (G : Fin 11 → Pt) (hG : G ∈ NB) (r : ℝ) (hc : Cover Q G r) : rt ≤ r ^ 2` (2910) | AXIOM-AUDITED |
| wide near field (S0007) | `theorem NFW (G : Fin 11 → Pt) (hG : G ∈ NBW) (r : ℝ) (hc : Cover Q G r) : rt ≤ r ^ 2` (5161); `theorem NB_sub_NBW : NB ⊆ NBW` (5609) | AXIOM-AUDITED |
| pigeonhole radius (S0010, standalone `proto/PigeonR.lean`, not linked into `P11Main.lean`) | `theorem pigeon_r (F : Fin 11 → Pt) (r : ℝ) (h : Cover Q F r) : (34 : ℝ) / 900 ≤ r ^ 2` | AXIOM-AUDITED |
| N1 | `theorem N1 (V : Finset Pt) (hV : ∀ v ∈ V, v ∈ Q) : rho 11 (V : Set Pt) < R11` (3407); `N1_set` (3415) | AXIOM-AUDITED |
| reduction | `theorem L_of_FF (hFF : FarField) : LowerBound` (3782); `theorem FF_iff_L : FarField ↔ LowerBound` (3804) | AXIOM-AUDITED |
| weaker reduction (S0007) | `theorem FFW_of_FF (hFF : FarField) : FarFieldW` (5618); `theorem L_of_FFW (hFF : FarFieldW) : LowerBound` (5623); `theorem FFW_iff_L : FarFieldW ↔ LowerBound` (5645) | AXIOM-AUDITED |
| conditional main | `theorem main_of_FF (hFF : FarField) : rho 11 Q = R11 ∧ IsLeast {r : ℝ \| ∃ F : Fin 11 → Pt, Cover Q F r} R11 ∧ ∀ V : Finset Pt, (∀ v ∈ V, v ∈ Q) → rho 11 (V : Set Pt) < rho 11 Q` (3808); also `rho_eq_of_L`, `isLeast_of_L`, `N2_of_L` (3455–3469) | AXIOM-AUDITED (conditional statements) |
| conditional main, weaker hypothesis (S0007) | `theorem main_of_FFW (hFF : FarFieldW) :` (same conclusion as `main_of_FF`) (5650) | AXIOM-AUDITED (conditional statement) |
| **L** (S0013) | `def LowerBound : Prop := ∀ (F : Fin 11 → Pt) (r : ℝ), Cover Q F r → R11 ≤ r` (3439); `theorem lowerBound : LowerBound` (`cert/P11Cert/Final.lean`) | **AXIOM-AUDITED** |
| FF | `def FarField : Prop := ∀ (r : ℝ) (G : Fin 11 → Pt), LCover r G → r < R11 → (G 9).1 ≤ 1 / 2 → (G 9).2 ≤ (G 9).1 → (fun i => reflX (G (pX i))) ∈ NB` (3777) | follows from (L) by `FF_iff_L` (not stated separately) |
| **FFW** (S0013) | `def FarFieldW : Prop` (5613): `FarField` with `NBW` in place of `NB`; proved as `p11_main.2` | **AXIOM-AUDITED** |
| FFO (S0013) | `def FarFieldO : Prop` (`P11Cert/Base.lean`): `FarFieldW` with the extra order hypothesis `sqd (G 10) ctr ≤ sqd (G 9) ctr`; `theorem farFieldO : FarFieldO` | **AXIOM-AUDITED** |
| **main theorem** (S0013) | `theorem p11_main : (rho 11 Q = R11 ∧ IsLeast {r : ℝ \| ∃ F : Fin 11 → Pt, Cover Q F r} R11 ∧ ∀ V : Finset Pt, (∀ v ∈ V, v ∈ Q) → rho 11 (V : Set Pt) < rho 11 Q) ∧ FarFieldW` (`cert/P11Cert/Final.lean`) | **AXIOM-AUDITED** |
| **claim register** (S0013) | `theorem p11_claims` (`cert/P11Cert/Final.lean`): (C0) ∧ (U) ∧ (L) ∧ `rho 11 Q = R11` ∧ `IsLeast …` ∧ (N1) ∧ (N2), statement in §9 | **AXIOM-AUDITED** |
| swapped-label goal (S0013) | `theorem L_of_goodN2 (B) (hroot : rootOKN B = true) (hB : FGoodN NGoal2 B) : LowerBound`; `theorem main_of_goodN2` (`cert/P11Cert/Swap.lean`) | **AXIOM-AUDITED** |

"AXIOM-AUDITED" means: kernel-checked by `lake env lean`, `verify.sh` clean (no errors or warnings), and the axiom
audit passed (`audit_theorem.sh` and an independent raw `#print axioms`). The strict-check record per theorem is in
the journal (`researchctl check`, §7).

Key definitions: `xs` = the root (`Classical.choose C0.exists`), `tStar = xs 5`, `R11 = Real.sqrt tStar`,
`rt = xs 5` (same number, used by the geometry parts). `Fc : Fin 11 → Pt` the candidate centers (anchor labels, §3).
`NB` = center tuples whose 22 coordinates lie within `1/80` of the dyadic (2⁻³⁰) candidate centers, anchor labels.
`NBW` = the same with half-width `1/40` (S0007).
`LCover r G` = covering of `Q` by centers in `Q` with center `k` covering anchor `k` for `k < 9`.

## 3. Candidate and exact root (C0)

Unknowns `a b d e Y t` with `c = a + 1/4`, `X = (e + 1/2)/2`, `t = r²`. Centers in **anchor labels**
(label `k = 3i + j` owns the anchor `(i/2, j/2)`; labels 9, 10 are the free centers):

```
F0 = (a, b)        F1 = (e, 1/2)      F2 = (a, 1-b)
F3 = (c, d)        F4 = (1/2, 1/2)    F5 = (c, 1-d)
F6 = (1-a, b)      F7 = (1-e, 1/2)    F8 = (1-a, 1-b)
F9 = (3/4-a, d)    F10 = (3/4-a, 1-d)
```

Handoff index → anchor label: `0→0, 4→1, 7→2, 1→3, 5→4, 8→5, 3→6, 6→7, 10→8, 2→9, 9→10`.

System (`parts/A_defs.lean`): `f1 = a²+b²-t`, `f2 = d²+(1/4-a)²-t`, `f3 = e²+(1/2-2b)²-t`,
`f4 = ((1/2-e)/2)²+(Y-1/2)²-t`, `f5 = ((e-2a)/2)²+(Y-d)²-t`, and the closure
`g0 = -det ∂(f1…f5)/∂(a,b,d,e,Y) / 4` (stationarity of `t` along the curve `f1 = … = f5 = 0`; the handoff allows
an equivalent documented closure). These are the handoff equations with `c`, `X` eliminated.

Root (80-digit mpmath, `discovery/cand11.py`):
`a = 0.1102892676821023553220274878766`, `b = 0.1816571900593994142464484609417`,
`d = 0.1601373427446825690078629366659`, `e = 0.1627270677663152985399831756969`,
`Y = 0.3706756033775750795331909749340`, `t = 0.04516305726613118840298342452123`.
Isolating box `Bx`: center `mQ` (30 decimals), half-width `10⁻²⁵`. Proof of C0: Banach contraction (Krawczyk-type)
certificate with preconditioner `Bq` (`generators/gen_root.py`), contraction constant ≈ 5.5·10⁻²³, residual
≈ 3.6·10⁻³¹, kernel interval evaluation (`decide +kernel`) — machinery reused from p = 9.

## 4. Geometry: upper bound, stress, near field, finite improvement

**U** (`parts/E_ub.lean`, `generators/gen_ub.py`): clipped Voronoi cells of `Fc` with 24 vertices
(`discovery/sym/cells11.py`): 4 corners, 10 side ties, 4 triple points `(X, Y)`, `(X, 1-Y)`, `(1-X, Y)`,
`(1-X, 1-Y)` — the 18 contact vertices at squared distance exactly `t*` (each a constant linear combination of
`f1…f5`) — and 6 circumcenter vertices strictly inside (slack 0.0063 and 0.0057 in `t`). 142 sign facts
(edges on bisectors/sides, positive fan triangles, slack, centers interior), each by interval evaluation on the
root box; the fan lemma (`parts/D_geom.lean`, reused from p = 9) gives the cover.

**Stress S1** (`parts/F_stress.lean`, `generators/gen_stress.py`; discovery `discovery/sym/stress_sym.py`,
`mu_solve.py`): weights `λ(j,i) = μ_j β(j,i)` on the 32 contacts of the 14 strong witnesses (corners have weight 0:
each corner disk's center is the midpoint of its two side ties). `β` are edge ratios (side ties) or barycentric
coordinates (triple points). Four orbit multipliers, integer polynomials:
`μ_A = 2(4a-1)(4b-1)(2e-1)P` (outer side ties), `μ_B = -8(2e-1)(16Ya²b - 4Ya² - 16Yabe - 4Yab + Ya + 8Ybe²
- 8a²b + 2a² - 8abde + 4abd + 12abe + 2ade - ad - ae - 4be²)` (middle side ties), `μ_C = (4a-1)²(2e-1)P`
(vertical side ties), `μ_D = 16be(4a-1)²` (triple points), `P = 4Ya - Y - 2a - 2de + d + e`; all positive on the
root box. All 18 vertex equations and 18 of the 22 center equations hold identically (`ring`); the remaining four
(y-components of centers 3, 5, 9, 10) equal `∓4(4a-1)(2e-1)·g0` (`linear_combination`). Consequence: any
points `W` with the side coordinates of the side ties and any centers `G` with all 32 contacts `≤ s` give `t* ≤ s`.

**NF** (`parts/G_nf.lean`, `generators/gen_nf.py`): on `NB` (half-width `1/80`), the 14 weighted vertices are
realized as tie points of the moving centers (side bisector points, circumcenters) which lie in `Q` and whose owners
are nearest among all 11 centers: 172 polynomial sign conditions, each certified by interval evaluation of its exact
Taylor expansion around the box center. Covering bounds each weighted contact by `r²`; `S1` gives `t* ≤ r²`.
`NB` lies inside `Q¹¹` (all candidate coordinates are ≥ 0.11 from the sides), and `NF` has no symmetry or
labeling hypothesis on `G` beyond `G ∈ NB`. The Taylor bound certifies half-widths up to `1/80` (fails at `1/64`).

**NFW** (step S0007; `parts/N_gen.lean` hand-written, `parts/N_nfw.lean` generated by `generators/gen_nfw.py`):
the near-field theorem on `NBW`, the box of half-width `1/40` around the same dyadic candidate centers (twice NF's
half-width, 2²² ≈ 4.2·10⁶ times its volume; `NB_sub_NBW : NB ⊆ NBW`). NF's Voronoi tie points are replaced by
witnesses whose *existence* is forced, for any covering with `r² < THI = 0.0451630573` (`rt_lt_THI : t* < THI`):

- *corners*: only disk 0 / 2 / 6 / 8 reaches `(0,0)` / `(0,1)` / `(1,0)` / `(1,1)` (`owner_of_sep`);
- *chord-end chains*: on each side, the right (upper) end `E` of the current disk's chord (`chord_end_h`,
  `chord_end_v`) lies on the side, points just beyond `E` are outside that disk, and the possible range of `E`
  is reached by no disk except the next one; limit coverage (`forced`, adapted from p = 10's `limit_cover`) puts `E`
  in the next disk (`side_witness_h`, `side_witness_v`). Chains `0→3→9→6` (`y = 0`), `2→5→10→8` (`y = 1`),
  `0→1→2` (`x = 0`), `6→7→8` (`x = 1`) give the ten side ties of `S1`;
- *lens tips*: the midpoint of `G1 G4` and of `G4 G7` is reached only by its two disks (`mid_reach`), so the lens
  is nonempty; its tips `M ± μ n` (`lens_tip`, adapted from p = 10's `circ_upper`; `μ ≥ 0`, `μ² ℓ² = r² − ℓ²/4`)
  lie strictly inside `Q`, points beyond a tip leave both lens disks, and only disk 3 / 5 (resp. 9 / 10) reaches the
  tip besides them; limit coverage gives the four triple witnesses (`tip_witness`).

`S1` then gives `t* ≤ r²`. Certificates: 238 kernel interval checks (`pe_pos`, `pe_nn`; single-occurrence forms,
so the interval ranges are exact) and 32 lens-tip separations by a verified bisection checker (`STree`, `chkT`,
`chkT_sound`). Twenty-eight separations are single root boxes. The four separations of a tip from a corner disk
(disk 0 from the lower tip of `(1,4)`, 2 from its upper tip, 6 and 8 from the tips of `(4,7)`) need 617, 617, 700
and 700 leaves (bisection over `G_i, G_j` and `μ ∈ [0, 5/8]`; each leaf certifies either `ℓ²(1/4 + μ²) > THI`,
i.e. `r² > THI`, or `|L − G_m|² > THI`). The generator builds the 2,662 leaves and re-checks them in exact rational
arithmetic with the semantics of `PE.iv`; the kernel checks them again. Sizing (`discovery/nfw_feas.py`,
floating point): `1/40` is close to the largest half-width that needs no case analysis. At `1/32` the corner disks
genuinely reach the lens tips (sampled margin −0.0008), so wider boxes need the disjunction branches of §6.3.

**N1** (`parts/K_fin.lean`, `generators/gen_fin.py`): the handoff rational direction, converted to anchor labels,
`Uc = (1,-1), (-1,1), (1,1), (-1,-1), (-1,1), (1,1), (1,-1), (-803/1000,-1), (1,287/500), (1,-1), (1,1)`
(labels 0–10), moves each center; every contact vertex has an owner moving strictly
towards it (minimum certified margin 0.00602, interval-checked), strictly covered points stay covered, and every
point at distance exactly `R11` from its nearest center is a cell vertex (strict cell lemmas). For finite `V` all
these eventualities hold together, so `rho 11 V < R11`. Perturbation lemmas reused from
`Research/QinghuaExactOptimality/parts/Core.lean.part` via p = 9.

## 5. Reduction of (L) to the far field (`parts/M_reduce.lean`)

For `Cover Q F r` with `r < R11 (< 1/4)`: projection of the centers to `Q`; the nine anchors `(i/2, j/2)` are
pairwise at squared distance `≥ 1/4 > 4r²`, so nine distinct centers own them (labels 0–8) and the two others get
labels 9, 10 (`label`, via `Finset.card_eq_two` on the complement of the anchor owners); the reflections and the
diagonal swap with their relabelings act on labeled coverings (`lcover_map`), so the free center 9 can be put in
`y ≤ x ≤ 1/2` (`normalize`). `FarField` asserts that such a normalized covering, mapped back by `x ↦ 1-x` with
relabeling `pX`, lies in `NB`; then `NF` gives `t* ≤ r²`, contradicting `r < R11`. Conversely (L) makes the
hypotheses of `FarField` unsatisfiable, so `FarField ↔ LowerBound` (`FF_iff_L`): FF is exactly the remaining gap,
in the form of a finite box-exclusion statement over the normalized root box (anchored centers within `R11` of their
anchors, free center 9 in the triangle `0 ≤ y ≤ x ≤ 1/2`, free center 10 in `Q`).

**Weaker far-field statement (S0007, `parts/N_main.lean`).** `FarFieldW` is `FarField` with target box `NBW`
(`N(1/40)`) in place of `NB`. `FFW_of_FF : FarField → FarFieldW` (via `NB_sub_NBW`), `L_of_FFW : FarFieldW →
LowerBound` (the proof of `L_of_FF` with `NFW` in place of `NF`), `FFW_iff_L`, and `main_of_FFW`: the conditional
main theorem under the weaker hypothesis.

Normalization check: among the 16 labeled images of the candidate (D4 × swap of the free labels) exactly one has
free center 9 in the triangle: the `x ↦ 1-x` image (`(c, d)`), which is why `FarField` maps back by `reflX`.

## 6. Gate A: census and far-field sizing (NOT MECHANICALLY VERIFIED)

**Census** (`discovery/run_triage.sh`, tools reused from `Research/ScalingTriage`): 200,000 unrestricted Lloyd /
minimax runs plus basin hopping. Best value 0.2125160164932 = the candidate (difference +5.6·10⁻¹⁷), found in 550 runs
(0.28%). Nearest KKT rivals: +3.575·10⁻⁴, +4.943·10⁻⁴, +6.287·10⁻⁴, +9.939·10⁻⁴, +2.932·10⁻³; 12 hopping clusters,
none below the candidate. No observed rival is not a proof of absence. Candidate structure: D4 stabilizer of order 4,
9 anchors + 2 free centers (10 point anchors impossible, `m₁₀ ≈ 0.42128 < 2R`), 18 active witnesses (14 strong,
4 zero-weight corners), unique multipliers, minimum normalized weight 0.050, critical cone dimension 9, reduced
Hessian eigenvalues in [0.0333, 0.432], legitimacy reach 0.0184 (binding: triple points).

**Far-field sizing** (`discovery/loc11.cpp`, a port of p = 9's `loc9t.cpp`; Knuth tree-size estimator from the
normalized root box, 20,000 random probes; summary `discovery/runs/gate_a.json`):

| run | mean estimate | std. error | note |
|---|---|---|---|
| p = 11, float stress acceptance | 5.05·10⁶ nodes | 2.0·10⁶ | top probe 34% of the mass |
| p = 11, Lean near-field box `1/80` (`nbh=0.0124 nostress`) | 6.28·10⁶ nodes | 3.6·10⁶ | top probe 55% of the mass |
| p = 9 calibration (same estimator) | 6.17·10⁴ nodes | — | true trees: 389,349 (C++) / 399,264 (exact Lean) |

The estimator underestimates the p = 9 tree by a factor 6.3–9.3 (heavy tail). Applying that factor:
**about 4·10⁷–6·10⁷ nodes, 18–26 × the p = 8 certificate (2.24·10⁶ exact nodes, 995 MB, ~37 kernel-hours), i.e.
roughly 18–26 GB of Lean and 650–970 kernel-hours at p = 8 rates** (p = 11 boxes have 22 coordinates, so per-node
cost is likely higher). Even without calibration the estimate is 2.8 × p = 8. The handoff's planning gate (green
≤ ~3 × p = 8) therefore classifies the far field as **red**: resource growth unmanageable without a substantially
better far-field method. No exact far-field pilot was run (no p = 11 box checker exists yet).

**Where the estimate comes from** (`discovery/deep_probe_analysis.py`, `runs/knuth_nb80_deep.txt`,
`runs/deep_probe_analysis.txt`; the same 20,000 deterministic probes, re-run with leaf boxes logged for depth ≥ 22;
the estimate 6.28·10⁶ is reproduced). No probe ended in near-field acceptance. The 332 deep probes carry the bulk
of the estimate (top probe 55%, top 100 probes 95%). Their leaf boxes are still wide (maximum coordinate width
0.05–0.45; one or two centers stay ~0.2 wide while others are cut to ~0.01), every box midpoint has an approximate
covering radius ≥ 0.220 (> R11 = 0.2125), and 86% of the deep mass lies more than 0.06 (max center displacement,
modulo D4 and relabeling) from the candidate and from all 16 known KKT configurations (the rest near a hopping
rival with excess 3.7·10⁻³). Split-rule variants (same probes): restricting the lookahead to coordinates at least
half the widest (`wfrac=0.5`) gives 1.17·10⁷ ± 0.37·10⁷; plain bisection of the widest coordinate (`bisect`) gives
3.7·10⁹ ± 3.5·10⁹. So the engine's lookahead split is already the best of the three and balancing does not help.
Reading (heuristic): the tail is caused by weak exclusion of wide, clearly suboptimal boxes, not by near-optimal
rivals or by the size of the near field.

### 6.1 Step S0004: engine improvement attempts (researcher chose "improve engine first")

All discovery, floating point, NOT MECHANICALLY VERIFIED. Summary data: `discovery/runs/eng/summary.json`
(`discovery/eng_summary.py`); raw runs in `discovery/runs/eng/` and `discovery/calib/`.

**Better estimator, validated on p = 9.** `knuth2` (in `loc11.cpp` and `calib/loc9k.cpp`) counts excluded children
deterministically, descends only into live children and chooses between two live children with probability
`0.25 + 0.5·σ(Δ log-volume)` (`alpha=1 lam=0.5`), dividing the weight by that probability (unbiased). Ground truth:
the exact size of the *same* p = 9 tree (lookahead splits from the root; new option `pre1` for the frontier),
**416,525 nodes** (`calib/truth9_pre1.txt`, 799 s with 8 threads). Estimates of it: old `knuth` 6.17·10⁴ (×6.8 low),
`knuth2` plain 1.54·10⁵ (×2.7 low), `knuth2` importance 2.23·10⁵ ± 0.22·10⁵ on 20,000 probes (×1.87 low).
(The earlier p = 9 reference counts 389,349 / 575,273 were trees with bisection at the top levels, i.e. different
trees; part of the old 6.3–9.3 factor was that mismatch.)

**p = 11 with the validated estimator** (20,000 probes, Lean near-field box, D4):

| engine | mean (nodes) | std. error | median probe | top probe share | calibrated ×1.87 | vs p = 8 |
|---|---|---|---|---|---|---|
| baseline | 5.86·10⁷ | 2.7·10⁷ | 1.18·10⁵ | 45% | 1.1·10⁸ | ≈ 49× |
| + free-center ordering (`ord=1`) | 7.45·10⁷ | 4.1·10⁷ | 8.0·10⁴ | 42% | 1.4·10⁸ | ≈ 62× |

Both means are dominated by one or a few probes, so they are uncertain by a factor of several; the difference
between the two is not significant. The ordering lowers the median and geometric mean of the probe estimates by
about 35–40%, i.e. it helps the bulk of the tree but not the heavy tail that dominates the total.

**Engine variants tried** (2,000-probe pilots with the same seeds, then the 20,000-probe run above):

| change | effect |
|---|---|
| adaptive max–min witnesses (`agrid=40`: grid local maxima of `min_f dist²(p, box_f)`, refined) | none on the dominant paths (identical estimates), +30% time |
| Lagrangian radial leaf allowed up to width 0.15 (`rmaxw=0.15`) | none (2 extra leaves in 2,000 probes) |
| free-center ordering by distance to the middle, `ord=1` / `ord=2` | median −15…−35%; mean not reduced |
| balanced splits (`wfrac=0.5`, `bisect`) (§6) | worse (×2, ×600) |
| full lookahead (`look=22 wfrac=0`) | pathological paths (depth 138) |

**Why** (trace of the most expensive probe, `runs/eng/trace875.txt`, `discovery/holes2.py`): the path has 44
levels; exclusion happens only after all 22 coordinates are cut to widths 0.02–0.15. The best single-point witness
`max_p min_f dist²(p, box_f) / T` rises only slowly (0.06 at depth 1, 0.65 at depth 15, 0.97 at depth 43), and the
nine anchored boxes reach every point of the square until depth 27, so reasoning about which region the two free
disks must cover (pair/hole tests) cannot act early either. With box-based witnesses the tree is intrinsically
deep in 22 dimensions; a substantial reduction needs a different bounding principle, not parameter tuning.

### 6.2 Step S0005: search for a new far-field principle (researcher chose "research new method")

All discovery, floating point, NOT MECHANICALLY VERIFIED. Data in `discovery/runs/eng/` (`segx*_2k.txt`,
`mask_vor_875.txt`, `minrad_875.txt`, `k2is_T*_4k.txt`, `threshold_scan.json`); scripts `discovery/mask_probe.py`,
`discovery/box_minrad.py` (box-constrained copy of the minimax refinement in `Research/ScalingTriage/discovery/pcov.py`).

**Principles tested on the expensive probe path and in the sizing runs.**

| principle | what it checks | result |
|---|---|---|
| exact line cover (`segn=16`, `segn=32 segw`) | every horizontal/vertical line of Q (and lines through the hardest points) must be covered by the chords of the disks; exact 1-D test by a subset DP | 35–60 extra leaves per 2,000 probes; the dominant paths and the estimate are unchanged |
| exact mask relaxation (the principle of p = 10's G3 certificate) on witness grids 9×9 and 21×21 | one disk per center, center in its box (anchored: within r of its anchor), all witnesses covered; maximal masks from candidate points, exact search | every box on the path, down to depth 42 (where the engine excludes at depth 44), still admits a configuration covering all grid witnesses |
| same with ~1,400 witnesses at the box midpoint's Voronoi vertices plus rings | as above | still feasible at depths 24 and 27 |
| free-center hole / two-disk tests (S0004) | region no anchored box reaches | empty until depth 27 |

**Diagnosis.**
- *The expensive path follows near-optimal valleys.* A box-constrained minimax search inside the boxes of the path
  finds coverings only 0.30–0.39% worse than R11 at depths 18–24 and 1.5% worse at depths 30–42 (`minrad_875.txt`;
  local search, so these are upper bounds on the best covering in each box). The values are close to the census
  rival at +0.17% and the hopping rival at +1.4%.
- *Almost all of the cost is in the last 1%.* Same estimator and seed, unbiased probe prefixes: proving "no
  covering of radius < 0.97·R11" ≈ 5·10⁵ nodes (noisy), "< 0.99·R11" ≈ 1.3·10⁶ ± 0.2·10⁶, "< R11"
  ≈ 1.9·10⁷ ± 0.4·10⁷ on the same prefix (`threshold_scan.json`). About 94% of the tree is spent on configurations
  whose covering radius is within 1% of the optimum.
- *The valleys are flat and cross many combinatorial cells.* At the candidate, the smallest eigenvalue of the Hessian
  of covrad² on the critical cone is 0.067 (critical cone dimension 9; `runs/p11/analyze.log`), so the centers can
  move by about 0.165 in Euclidean norm (≈ 0.05 per coordinate over the soft directions) while the radius grows by
  only 1%, whereas the Voronoi combinatorics stay fixed only within ≈ 0.018 (legitimacy reach). A local certificate
  of the S1/NF kind covers one combinatorially stable piece; one valley would need of the order of 3⁹ pieces.
- *The p = 11 landscape is much denser than p ≤ 10.* Census Lloyd endpoints within 5% of the optimum: 11,860 classes
  for p = 11 (200,000 runs) against 595 (p = 10), 1,753 (p = 9) and 2,754 (p = 8) (100,000 runs each,
  `Research/ScalingTriage/discovery/runs/*/census.log`). After refinement the p = 11 classes collapse to 5 KKT optima
  within +10⁻³ (the candidate and four rivals), all with large basins.

**Conclusion.** No tested principle — pointwise, one-dimensional, finite-mask or local-stress — acts before the
boxes resolve the near-optimal valleys to widths 0.02–0.1. The far-field cost is a property of the p = 11 landscape
(several near-tied optima with flat, 9-dimensional valleys in 22 dimensions), not of the engine. A viable method
would need lower bounds that stay valid across many Voronoi combinatorics on whole valleys — in the spirit of
p = 10's analytic profile bound (side chords and Cauchy–Schwarz on large product neighborhoods) — around the
candidate and each rival within about 1.5%. Only then could a box search at the true threshold plausibly approach
the cost of the 0.99·R11 search (≈ 1.3·10⁶ nodes uncalibrated, about p = 8 size). That is a new mathematical
project with an uncertain outcome.

### 6.3 Step S0006: valley bounds by moving witnesses (researcher chose "start valley-bound project")

All discovery, floating point, NOT MECHANICALLY VERIFIED; no Lean file changed. Code: `discovery/mwr_inc.h`
(C++, included by `discovery/loc11.cpp`; options `mwr`, `mwrfix`, `mwrprop`, `mwrr=`, `mwrdis=`, `mwrsol=`,
`mwrsplit=`; commands `mwrtrace`, `mwrcand`), Python prototype `discovery/mwr.py` (its SLSQP solver proved
unreliable; all numbers below are from the C++ code). Data: `discovery/runs/eng/mwr_summary.json` and the
`k2is_mwr*`, `mwr*_trace*`, `mwrc_nbshell.txt` files.

**Principle.** `S1` (§4) holds for *arbitrary* centers `G` and *arbitrary* witness points `W` (only the side
coordinate of each side tie is fixed). So the candidate's bound needs only *some* 14 points with the 32 contacts
`≤ r`; `NF` finds them as Voronoi tie points, certified by Taylor bounds that fail beyond half-width 1/80. The p = 10
profile argument instead obtained its witnesses existentially on large neighborhoods. Generalized to any box of
labeled center tuples and any covering with `r ∈ [r_lo, √T2]`, the following witnesses must exist:

- anchor contacts `|G_k − A_k| ≤ r`;
- side ties: the end `e` of a chord on a side, for a disk known to meet that side; points just beyond `e` lie on
  the side but outside the disk, so by closedness `e` lies in another disk; if only one other disk can reach the
  possible range of `e`, a tie with two contacts is forced (chains start at the anchors on each side);
- pairs that meet: a shared witness, or no third disk reaches the segment between the two centers (connectedness);
- lens tips: for a meeting pair, each circle-intersection point strictly inside `Q` lies in a third disk
  (closedness, as for p = 10's `L_j`); one candidate gives a forced triple, two give a disjunction;
- fixed sample points that only one disk can reach.

The minimax of the forced contacts over the box is a convex program (maximum of convex quadratics), so its value is
a lower bound on `r²`. It is solved by a barrier method. The exclusion test uses a dual bound of the same shape as
`S1`: a weighted sum of squared contact distances with nonnegative weights, bounded below on the box by convexity.
Disjunctions are resolved by a depth-first search that prunes any partial choice whose relaxation already exceeds T2.
I call this the moving-witness relaxation (MWR).

**Results.**

| test | result |
|---|---|
| candidate box ± 1/80 (= NB) | all 14 S1 witnesses forced; value t* (S1 is exact there) |
| the 44 boxes of the ± 1/80 shell just outside NB (width 0.025) | all excluded; minimum 1.0002 · t* |
| candidate boxes ± 0.03 and ± 0.04 (r ≥ 0.204 / 0.200) | 12 disjunctions, 1,024 branches: exactly one (the candidate's own pattern, where S1 applies) has value ≤ t*, the other 1,023 are > t* |
| five heaviest probe paths (engine leaf depth 44, 50, 39, 51, 44) | excluded at depth 29–31, 31, 33–34, 29, 30 |
| tree estimate, same 2,000 probes (seed 11) | 1.79·10⁷ → 2.8·10⁶ (6.4×); top-probe share 16% → 6% |
| variants: bootstrap of `r_lo`, propagation inside branches, chord/tip tests per r-piece, bisection of narrow boxes, near field accepted on ± 0.04 | 2.76–3.0·10⁶ (plateau) |
| threshold 0.99 · R11, same probes | 1.52·10⁶ → 8.5·10⁵ |

So MWR is nearly tight inside valleys. On the probe-875 boxes it proves radius ≥ +1.48%, where local search found
coverings at +1.5%. It removes most of the last-1% penalty: from 0.99 · R11 to R11 the tree now grows 3.5×, not 12×.
What remains is a broad base tree of wide boxes, in which no witness pattern is forced yet. The candidate's
neighborhood is not where the cost lies: accepting ± 0.04 around it changes nothing.

**Assessment.** Calibrated with the p = 9 factor (×1.87), the MWR tree is about 5·10⁶ nodes, about 2.3 × p = 8,
with 35–38% of probe paths ending at MWR leaves (about 10⁶ leaves). Each MWR leaf would need, in Lean:

- reach inequalities;
- interval certificates for the lens-tip regions (adaptive subdivision, up to thousands of pieces per tip);
- one weighted-sum-of-squares certificate per node of its disjunction search;
- generic lemmas, proved once: chord-end tie, meeting pair, lens-tip closedness (p = 10's `parts/D_side.lean`
  has the circle-intersection and closedness ingredients);
- a proved-sound checker.

That is several times p = 8's 995 MB certificate. It is not feasible without a further order-of-magnitude reduction
or much more compact witness certificates. A smaller, separate result is within reach: an analytic near-field
theorem on a box 2.4–3.2 times wider than NB, by S1 plus a case analysis over the 1,023 other branches. It would not
shrink the far field.

### 6.4 Step S0007: wide near field, formalized (researcher chose "Formalize near field")

Goal (option B1 of the roadmap): a self-contained Lean theorem that no covering with `r < R11` has its centers in a
neighborhood of the candidate substantially wider than `NB`, by the existential witness arguments of §6.3 and `S1`.

**Sizing** (`discovery/nfw_feas.py`; scratch tree sizing; floating point, NOT MECHANICALLY VERIFIED). With uniform
half-width `h` around the dyadic candidate centers and only `r² ≤ THI` (no lower bound on `r` needed), all
fourteen S1 witnesses are forced without case analysis for `h ≤ 1/40`: corner owners, the four chord-end chains, the
two lens midpoints and the four lens tips. At `h = 1/32` the corner disks reach the lens tips (sampled margin
−0.0002 to −0.0008 in squared distance), so the analysis branches as in §6.3. The near-field box was therefore set to
`h = 1/40`. With naive interval hulls the tip separations need about 2,000 pieces per tip. Separating the
conditions per disk and bisecting by width, with `μ` weighted ½, leaves only the four corner-disk separations
non-trivial (617–700 leaves each).

**Result (Lean).** `theorem NFW (G : Fin 11 → Pt) (hG : G ∈ NBW) (r : ℝ) (hc : Cover Q G r) : rt ≤ r ^ 2`
(§4), with the weaker far-field statement `FarFieldW` and `main_of_FFW` (§5). Generic layer `parts/N_gen.lean`:
verified bisection checker, limit coverage, chord ends, lens tips, witness lemmas. Certificates `parts/N_nfw.lean`:
238 interval checks plus 2,662 tree leaves. The file grows from 1.74 MB to 2.04 MB; compile time grows from 163 s to
about 310 s.

**Effect on Gate A.** None measurable. On the 2,000 importance-sampled probe paths of the far-field estimator
(seed 11, `nostress`), near-field acceptance at `1/80` and at `1/40` gives the same estimate, 1.79·10⁷ nodes
(`runs/eng/k2is_nostress_nbh0.0124_2k.txt`, `…0.0249_2k.txt`). No path ends in a near-field acceptance (leaf code
`A`). Together with §6.3, where the moving-witness tree was also unchanged with the near field at ± 0.04: the far-field
cost lies in the base tree of wide boxes away from the candidate. `FarFieldW` is formally weaker than `FarField` but
not measurably cheaper to certify.

### 6.5 Step S0008: base-tree discovery (researcher chose "More base-tree discovery")

All discovery, floating point, NOT MECHANICALLY VERIFIED; no Lean file changed. Code: new options and commands in
`discovery/loc11.cpp` and `discovery/mwr_inc.h` (`prof`, `profbox`, `support`, `tsplit`, `msplit=`, `apb=`,
`mwralt=`, `bjtest`), scripts `discovery/s8_prof.py`, `s8_valley.py`, `s8_types.py`, `s8_stats.py`, `s8_bjsum.py`,
`s8_summary.py`. Data: `discovery/runs/eng/s8_*` (summary `s8_summary.json`, inputs `s8_inputs/`). Estimator as
in §6.1 (`knuth2`, seed 11, `d4 alpha=1 lam=0.5 mwrfix`, 30 threads). Build of the final engine (all options):
`nice -n 19 g++ -O2 -march=native -std=c++17 -pthread -o loc11s loc11.cpp`; the binaries `loc11p`/`loc11q`/`loc11r`
used for some runs were built from earlier states of the same file (each later state only adds options).

**Where the S0006 tree spends its nodes.**
- *Depth.* 75% of the node mass is at depths 25–37 (`prof`).
- *Exclusions are global.* For each leaf, the centers were relaxed one at a time to their root ranges while the
  leaf stayed excluded (`support`). Mass-weighted, 7–8 of the 11 centers remain needed. In 76% of the mass the
  remaining set includes centers on the left and on the right side, and on the bottom and on the top. So
  splitting the square into independent left and right subproblems does not apply.
- *Not valleys but weak bounds.* A box-constrained local search on 400 path boxes, drawn with probability
  proportional to node mass (`s8_valley.py`), found coverings within 1% of `R11` in only 13% of the mass. In 54% of
  the mass the best covering in the box is more than 2% worse. After S0006 the base tree is therefore mostly a
  weakness of the lower bounds on wide boxes, not of near-optimal valleys.
- *Types.* The near-minimizers in those boxes cover at most one side with four disks: types `(4,3,3,3)` and
  `(3,3,3,3)` (disks per side). The candidate has four disks on two opposite sides.

**Engine changes** (8,000 probes each, same probes; `runs/eng/s8_*_8k.txt`):

| engine | mean (nodes) | std. error | median | geometric mean | CPU s / probe |
|---|---|---|---|---|---|
| S0006 engine (`mwrfix`) | 3.93·10⁶ | 0.59·10⁶ | 8.7·10⁴ | 1.15·10⁵ | 0.80 |
| + type splits (`tsplit`) | 2.33·10⁶ | 0.62·10⁶ | 3.6·10⁴ | 4.9·10⁴ | 0.69 |
| + relaxation-guided split choice (`msplit=4`) | 1.41·10⁶ | 0.28·10⁶ | 2.7·10⁴ | 3.4·10⁴ | 0.88 |
| same with `msplit=8` | 1.29·10⁶ | 0.38·10⁶ | 2.1·10⁴ | 3.0·10⁴ | 1.19 |
| + free-center order (`ord=1`), with `msplit=4` | **7.7·10⁵** | 1.1·10⁵ | 1.3·10⁴ | 1.9·10⁴ | 0.84 |

- `tsplit`: a free-center coordinate whose range contains `R` or `1 − R` is split there first. Each box then
  decides, for each free disk and side, whether the disk can touch that side. Bisection at midpoints never hits
  these values, so before this change the side chains of the moving-witness relaxation were rarely forced.
- `msplit=K`: among the `K` best splits of the usual lookahead, the one is chosen whose children have the larger
  relaxation values (or are excluded).
- `ord=1`: free center 9 is at least as far from `(1/2, 1/2)` as free center 10. Swapping the free labels
  preserves that distance, so every covering still has a normalized image (`D4` × free swap). Using it in Lean
  needs an extended `normalize` and a correspondingly weaker far-field statement; neither is written.
- The S0004 run of `ord=1` (§6.1) did not lower the mean. Here, on top of the relaxation, it halves it.

**Replay pruning of exact subtrees** (`bjtest`). After the subtree of one child is proved, its splits are replayed
on the unsplit parent box, with the usual box tightening at every node. If every leaf stays excluded, the split is
dropped and the other child is never explored. The resulting tree is still a valid case split of the parent box.
- *Uniform sample.* 60 random path nodes at depths 22–26: 1,970 nodes in total become 990.
- *Weighted.* All 305 depth-24 nodes of 2,000 probe paths, weighted by their path weights: the exact tree below
  depth 24 has 8.4·10⁵ nodes plain and 4.0·10⁵ pruned (×2.09). Small subtrees often shrink to a single split;
  the largest shrink 1.2–2×.

**Combined estimate.** On the same 2,000 probes, the nodes above depth 24 (Knuth, 1.2·10⁵) plus the exact subtrees
below (8.4·10⁵) give 9.6·10⁵ nodes. With pruning below depth 24 that is 5.3·10⁵, or about 4.6·10⁵ if the same
ratio holds above. On the 8,000-probe mean (7.7·10⁵ / 2.09) the estimate is about 3.7·10⁵.
- Range: about 4–5·10⁵ nodes uncalibrated, 8–10× below the S0006 engine on the same estimator.
- Calibrated (×1.87, §6.1): about 0.7–1.0·10⁶ nodes, that is 0.3–0.45 × p = 8's 2.24·10⁶ nodes.
- The estimate is heavy-tailed: in the 8,000-probe run the top 10 probes carry 38% of the mean.

**What does not help.**
- *Adaptive point branching inside the relaxation* (`apb=`): branch on which disk covers the point of `Q` worst
  covered by the relaxation's centers. It excludes some wide boxes, but only after 800–2,000 convex solves each,
  because fixed-point witnesses move the relaxation value up too slowly.
- *Lens-tip disjunctions with three or four candidate third disks* (`mwralt=3,4`). They find up to 10
  disjunctions per box where neither free disk touches a side (35% of the mass), but some branch always stays
  feasible. On those boxes the relaxation reaches 0.92–0.99 t*, while the best coverings inside are at
  1.06–1.22 t*. The forced witnesses do not capture the covering of the interior by disks 4, 9 and 10.

**Certificate weight** (exact subtrees below depth 24). Leaves:

| relaxation (M) | empty after tightening (E) | uncovered point (W) | other |
|---|---|---|---|
| 46% | 24% | 18% | 12% |

- Each relaxation leaf derived about 1,900 lens-tip interval pieces (an upper bound: it includes tips tried but not
  used in the final bound) and solved 11 convex programs.
- That gives about 1–2·10⁵ relaxation leaves for the whole tree, each needing a dual certificate and the interval
  proof of its forced witnesses.
- At p = 8's ~440 bytes per interval fact, the tip pieces alone would be tens of GB unless they are reduced to the
  tips that carry dual weight, or proved analytically rather than by subdivision.
- The node count is now at p = 8 scale; the leaf weight is not. No checker for relaxation leaves exists.

### 6.6 Step S0009: certificate weight of the relaxation leaves (researcher chose "Measure leaf weight (B3)")

All discovery, floating point, NOT MECHANICALLY VERIFIED; no project Lean file changed. Code: `bjtest … audit` with
the options `share`, `tiplean`, `regpad`, `tipla`, `mwrrlo=` in `discovery/loc11.cpp` and `discovery/mwr_inc.h`
(binary `loc11w2`, final state `loc11x`); scripts `discovery/s9_aud.py` (summaries) and `discovery/s9_extrap.py`
(size model). Data: `discovery/runs/eng/s9_*` (`s9_extrap.json`; the weighted runs are
`s9_audD24_full.txt` and `s9_audD24_fullpig.txt`). Sample: the exact replay-pruned subtrees of all 305 depth-24
path nodes of 2,000 probes (§6.5), weighted by their probe-path weights; a uniform sample of 60 path nodes for the
quick tests. Every leaf of the final subtrees was re-tested and its certificate audited.

**What a relaxation leaf has to prove.**
- *Dual certificates.* One per branch of the lens-tip disjunctions: weights on the forced contacts whose weighted
  sum of squared distances, bounded from below on the box (the same linearization as the solver), exceeds `T2`.
- *Witness facts*, each a proof that a point with the stated contacts exists in a stated region:
  - side-chain ends (one range check per radius piece and other disk);
  - lens tips (the lens is nonempty, the tip lies strictly inside `Q` and in its region, and no other disk reaches it);
  - fixed sample points;
  - meets by the segment argument.
- The witnesses a used witness depends on: chain predecessors, and the meets of a tip's pair.

**Reductions measured** (weighted, per relaxation leaf):

| quantity | before | after | how |
|---|---|---|---|
| witnesses needed (with dependencies) | 48 | 15 | keep witnesses with dual weight, re-solve, repeat; then drop contacts of weight < 10⁻ᵏ × max at the final point. No certificate lost (`prunefail` 0). |
| side-chain range checks | 485 | 84 | fewest uniform radius pieces (1, 2, 3 or 6) that still force the same next disk |
| lens-tip region trees (60-box sample) | 201 | 78 | widen each tip region as far as all certificates of the leaf still exclude (mean factor 13) |
| witness checks, sharing with ancestors | 508 | 498 | prove a witness once at the outermost ancestor that derives it, if the leaf's bound survives the wider region (94% of leaves) |
| tip trees, look-ahead split choice (60-box sample) | 416 | 392 | best of three split rules per tree |

- *Sharing* gains little because most of the mass sits in small subtrees. Above depth 24 it was not measured.
- *Look-ahead splitting*: a first version appeared to cut tip trees 3×, but only because it failed on the hard tips,
  which were then left out of the count.

**Lens tips in Lean form.** The discovery code subdivides tips in the radius parametrization with square roots. Lean
needs the formulation of S0007 (`parts/N_nfw.lean`): bisection trees over `(G_i, G_j, μ)`, with naive interval
evaluation of polynomial forms. Each leaf certifies one of the following:
- `ℓ²(1/4 + μ²) > T2` (radius too large);
- `r_lo² > ℓ²(1/4 + μ²)` (radius too small);
- the goal: tip inside `Q`, tip in its region, or `|L − G_m|²` above `T2` or above `r²`.

Per relaxation leaf (weighted) this gives 31 inside-`Q` leaves, 112 region leaves and 219 separation leaves, about
70 per tip. That is more than the discovery code's piece count (148 used pieces per leaf).

**Lower radius.** All witness derivations use a lower bound `r ≥ r_lo`. The engine uses the area bound
`r_lo = (11π)^(-1/2) = 0.1701`, which the Lean development does not have.
- *Pigeonhole bound.* Twelve points `(i/3, y)` with `y` in `{0, 2/5, 4/5}` for even `i` and in `{1/5, 3/5, 1}` for
  odd `i` are pairwise at least `√34/15` apart. This is the optimal 12-point separation: a multistart optimization
  found the same value. So 11 disks of radius `r` cover the square only if `r ≥ √34/30 = 0.19437`, and
  `r² ≥ 34/900`. The bound is stronger than the area bound and easy to formalize (66 squared distances and a pigeonhole).
- *With it* (`mwrrlo=0.194365`), the exact trees below depth 24 shrink 12% (4.03·10⁵ → 3.56·10⁵ nodes,
  1.23·10⁵ → 1.11·10⁵ relaxation leaves). But the witnesses then used are harder, and the leaf cost rises from
  578 to 759 primitives. Overall about the same.

**Unit cost, measured.** One of S0007's tip trees (617 leaves, `wt14a_0`) was checked on its own with copies of
`PE`, `PE.iv` and `chkT` (`runs/eng/s9_unitcost/`, timing fixtures only). `decide +kernel` took about 16–17 s,
about **27 ms per leaf**. The tree term needs **16 bytes per leaf**; parsing it is negligible. Far-field leaves
evaluate somewhat larger expressions, so 20–40 ms per primitive is used below.

**Extrapolation** (`s9_extrap.py`; uncalibrated, then ×1.87; non-relaxation nodes at p = 8 rates):

| configuration | nodes | relaxation leaves | primitives per relaxation leaf | Lean size | kernel time |
|---|---|---|---|---|---|
| area bound `r_lo` (not available in Lean) | 4.9·10⁵ | 1.28·10⁵ | 578 | 2.3–4.1 GB (×1.87: 4.2–7.7 GB) | 420–830 h (×1.87: 780–1,560 h) |
| pigeonhole `r_lo` | 4.5·10⁵ | 1.16·10⁵ | 759 | 2.4–4.6 GB (×1.87: 4.5–8.5 GB) | 500–990 h (×1.87: 930–1,850 h) |

Here a primitive is one tree leaf, one kept dual contact or one certificate.

- Relaxation leaves take 98–99% of the kernel time.
- Against p = 8 (995 MB, about 37 kernel-hours), the far field is 4–8× larger in data and 20–50× in kernel time.
- 15 weighted leaves (0.01%) were not re-excluded by the one-round audit; they are not counted.
- The ×1.87 calibration was measured for node counts at p = 9; applying it to relaxation leaves is an assumption.
- One-time Lean work, not included above: a generic checker for relaxation leaves (side chains, tips, fixed points,
  segment meets, dual bound, disjunction case splits), its soundness proof, and the free-center ordering in `normalize`.

**Assessment.** Node count is no longer the obstacle; kernel time is.
- About 7·10⁷ tip and side primitives, at the measured 27 ms each, is of the order of 10³ kernel-hours.
- The tip trees (about 70 leaves per tip, five tips per leaf) dominate. Neither sharing nor split heuristics
  reduce them materially.
- A further order of magnitude would need a cheaper certificate form for tips. Candidates:
  - a centered (mean-value) interval evaluator in Lean, with its own soundness proof;
  - an analytic tip lemma per disk pair, so that one inequality replaces the separation trees;
  - a relaxation that uses fewer tips.

### 6.7 Step S0010: cheaper lens-tip certificates (researcher chose "Cheaper tip proofs (B4)")

Discovery (floating point, NOT MECHANICALLY VERIFIED) plus one standalone Lean lemma; `P11Main.lean` unchanged.
- *Code:* `bjtest … audit` options `tipform`, `tipslope`, `tipmu0`, `tipmu0s`, `tipdrop=`, `mwralt=`, and the
  `TIPHIST` histogram, in `discovery/loc11.cpp` and `discovery/mwr_inc.h` (binary `loc11z`).
- *Data:* `discovery/runs/eng/s10_*`.
- *Samples:* the same 60-box sample and weighted 305-subtree set as in §6.6. Below, "per leaf" means per relaxation
  leaf, and all runs use the pigeonhole radius `r_lo = √34/30`.

**Better forms for the same trees: no gain.**
- *Bilinear separation form.* With `σ² = 1` and `μ²ℓ² = r² − ℓ²/4`:
  `sqd (tipL σ μ c c') m − r² = (c − m)·(c' − m) + 2σμ · cross(c − m, c' − m)` (checked with sympy). The squares
  and the `ℓ²` product disappear, and the evaluator `PE` can check it with an equality proved by `linear_combination`.
- *Narrower root range for `μ`*, from `r_lo`.
- *Centered (slope) arithmetic:* `f(x) ∈ f(c) + Σ S_k (x_k − c_k)`.
- None changes the tree size on the sample: separation leaves 302 / 303 / 301 per leaf.

**A `μ`-free formulation: fails as built.** Every tip condition is `U + μV > 0`. Here `U` and `V` are polynomials
in the centers:
- inside `Q` or in the region: `U` is the midpoint coordinate, `V` is `±σ·dx` or `±σ·dy`;
- separation from disk `m`: `U = a·b` and `V = 2σ·cross(a, b)`.

Since `μ` is monotone in `r`, positivity for all `r ∈ [r_lo, R]` is equivalent, point by point, to one of three cases:

| case | conditions |
|---|---|
| A | `U > 0` and `V ≥ 0` |
| B | `U > 0` and `U²ℓ² > (T2 − ℓ²/4)V²` |
| C | `V > 0` and `(r_lo² − ℓ²/4)V² > U²ℓ²` |

The trees would then range over `(G_i, G_j)` only. In interval form it fails: 0.5–4 tips per leaf do not close.
`U` and `V` vary with `G_m`, and evaluating them over `G_m`'s box independently makes case B too loose. Splitting
`G_m` and a polynomial far test (`|M − G_m|² > 4·T2 − ℓ²/2`) do not repair this.

**Diagnosis: the cost sits in a few tight pairs** (histogram on the sample, S0009 trees):
- *Separation trees:* 87% are a single leaf. The 2.7% with at least 64 leaves carry 70% of all separation leaves.
- *Region trees:* the 3% with at least 32 leaves carry 41%.
- *Cause:* the expensive cases are pairs of a tip and a disk that nearly reaches it. No evaluator removes that.

**Dropping expensive tips** (`tipdrop=T`). The certificate search is rerun with the most expensive used tip
banned. The ban is kept if the leaf is still excluded and the total cost falls; this repeats for up to 16 rounds.
`T = 4` and `T = 16` give about the same result. Weighted results:

| configuration | nodes | relaxation leaves | tips used per leaf | dual certificates per leaf | primitives per leaf | calibrated size | calibrated kernel time |
|---|---|---|---|---|---|---|---|
| S0009 (pigeonhole `r_lo`) | 4.5·10⁵ | 1.16·10⁵ | 5.0 | 6.4 | 759 | 4.5–8.5 GB | 930–1,850 h |
| drop expensive tips (`tipdrop=4`) | 4.5·10⁵ | 1.16·10⁵ | 2.1 | 2.8 | 337 | 2.1–4.0 GB | 420–830 h |
| + three-way tip alternatives (`mwralt=3`) | 3.3·10⁵ | 0.87·10⁵ | 2.4 | 4.3 | 384 | 1.9–3.5 GB | 350–700 h |

- Same model and units as §6.6 (27 ms per tree leaf measured; 20–40 ms assumed).
- Relaxation leaves remain 98% of the kernel time. Lens tips remain the largest part: 177 separation leaves per
  leaf, about 70 per remaining tip.
- In the three-way run, every leaf of the re-audited trees closed (none failed).

**Lean prototype (AXIOM-AUDITED, standalone).** `proto/PigeonR.lean` (sha256 `4a9e0665…3917b8`) imports only
Mathlib and copies `Pt`, `sqd`, `Q` and `Cover` from `parts/A_defs.lean`. It proves:

`theorem pigeon_r (F : Fin 11 → Pt) (r : ℝ) (h : Cover Q F r) : (34 : ℝ) / 900 ≤ r ^ 2`

- *Twelve points:* `(i/3, y)` with `y ∈ {0, 2/5, 4/5}` for even `i` and `y ∈ {1/5, 3/5, 1}` for odd `i`.
- *Proof:* the points are pairwise at squared distance at least `34/225` (`pts_sep`). Pigeonhole
  (`Fintype.exists_ne_map_eq_of_card_lt`) puts two of them in one disk. `sqd_le_two`, the parallelogram
  inequality, gives `34/225 ≤ 4r²`.
- This is the lower radius a far-field certificate needs (§6.6). It is not yet linked into `P11Main.lean`.

**Assessment.**
- Tip dropping and three-way alternatives cut the projected certificate ×2.6. It is still about 10–20 × p = 8's
  kernel time (37 h).
- Better interval forms do not help, because the cost sits in a few near-tangent tip/disk pairs.
- Untested next levers:
  - replace an expensive separation by an alternative third disk (a case split costing one dual certificate);
  - a checker whose leaves certify a conjunction, which the `μ`-free formulation needs;
  - a lower unit cost (the measured 27 ms is for rationals with denominators `5·2^30·2^k`; far-field boxes are dyadic).

### 6.8 Step S0011: further tip reduction (researcher chose "Further tip reduction (B5)")

Discovery only (floating point, NOT MECHANICALLY VERIFIED), plus timing fixtures for the Lean kernel. No Lean source
of the project changed.
- *Code:* new `bjtest … audit` options `altsep=`, `regq`, `tipbest=`, `opt`, `opttry=` and `altfirst`, in
  `discovery/loc11.cpp` and `discovery/mwr_inc.h` (binary `loc11e`). `s9_aud.py` and `s9_extrap.py` gained the new
  columns and the options `--unit`, `--json` and `--failcost`.
- *Data:* `discovery/runs/eng/s11_*`. Timing fixtures: `discovery/runs/eng/s11_unitcost/` (with README).
- *Samples:* as in §6.6–6.7. Every run uses the pigeonhole radius `r_lo = √34/30` and drops tips costing more than 4.

**Three new moves in the certificate search of a relaxation leaf.** Each move is kept only if the leaf stays
excluded and the total primitives (witness checks + kept dual contacts + one per certificate) fall. Up to 32
rounds, trying 8 candidates per round.
1. *Alternative disk instead of a separation* (`altsep=S`). A separation tree with more than `S` leaves is removed.
   The disk it separated becomes one more alternative: the tip must be covered by the third disk or by this one. The
   witness becomes a disjunction, and the leaf then needs one dual certificate per branch.
   - This is sound for the same reason as the tip witness itself. Points of `Q` just beyond the tip lie outside
     disks `i` and `j`, so by the limit argument (`forced`) the tip is covered by some other disk. The trees show that
     every disk outside the alternative set misses the tip.
   - A tip that loses its single third disk no longer proves that disks meet. Tips that depend on it are dropped.
2. *Regions up to the whole square* (`regq`).
   - The padding of tip regions may grow to all of `Q`. A region bound on a side of `Q` is implied by the inside-`Q`
     tree, so its tree is skipped.
   - A tip used only to prove that two disks meet needs no region at all. Its tip lies within `r` of both disks
     however the region is chosen.
3. *The cheaper of two trees per condition* (`tipbest=2`). For each condition, the `μ`-parametrized tree and the
   `μ`-free tree of §6.7 are built, and the cheaper is used. A `μ`-free leaf checks two conditions, so it is charged
   2 leaves. That weight is assumed, not measured.

Branching first on the converted tips (`altfirst`) did not help (113 vs. 115 primitives on 6 boxes). A total-cost
acceptance rule for tip dropping alone (`opt`) gives the same result as S0010's rule (280 vs. 274).

Sample results (60 boxes, 800 nodes, 234 relaxation leaves; 478 nodes and 155 relaxation leaves with three-way tip
alternatives `mwralt=3`):

| configuration | primitives per relaxation leaf | separation / region tree leaves per relaxation leaf | kernel time (65 ms per node, 27 ms per primitive) |
|---|---|---|---|
| S0010: drop tips | 274 | 135 / 20 | 1,766 s |
| S0010: drop tips, `mwralt=3` | 353 | – | 1,500 s |
| + `altsep=64 / 32 / 16 / 8` | 204 / 195 / 192 / 190 | 63 / 52 / 48 / 46 (region 21–22) | 1,247 s (at 16) |
| + `altsep=16`, `regq` | 176 | 50 / 3 | 1,146 s |
| + `altsep=16`, `regq`, `tipbest=2` | 162 | 40 / 4 | 1,063 s |
| `mwralt=3`, `altsep=16`, `regq`, `tipbest=2` | 216 | 46 / 13 | **923 s** |

**Weighted results** (305 subtrees of depth 24, 2,000 probes; calibrated ×1.87). Two unit costs are used:
- "S0009 unit": 20–40 ms per primitive.
- "dyadic unit": 10–20 ms, for a tagged dyadic checker (below).

| configuration | nodes | relaxation leaves | certificates / kept contacts per leaf | primitives per leaf | size | kernel-hours, S0009 unit | kernel-hours, dyadic unit |
|---|---|---|---|---|---|---|---|
| S0010 best: drop tips, `mwralt=3` | 3.3·10⁵ | 0.87·10⁵ | 4.3 / 43 | 384 | 1.9–3.5 GB | 354–705 | 181–359 |
| S0011, no three-way alternatives | 4.5·10⁵ | 1.16·10⁵ | 3.5 / 33 | 201 | 1.7–2.9 GB | 254–502 | 132–260 |
| **S0011 best: `mwralt=3`, `altsep=16`, `regq`, `tipbest=2`** | 3.3·10⁵ | 0.87·10⁵ | 5.9 / 61 | 235* | 1.8–2.8 GB | 220–436 | **114–224** |

\* In 0.017% of the relaxation leaves one tip tree hits the bisection cap. The audit charges such a tip 100,000
primitives; here it is charged 1,000, about the cost of splitting that leaf once more (`--failcost 1000`). With the
audit's charge the figure is 251 primitives and 235–466 kernel-hours (S0009 unit).

What remains per relaxation leaf in the best configuration:

| item | primitives |
|---|---|
| side checks | 69 |
| dual contacts and certificates | 67 |
| lens-tip trees (inside 13, region 6, separation 38) | 57 |
| segment meets | 26 |
| fixed points | 10 |

The tips are no longer the dominant part.

**Lever 3, kernel unit cost (measured; Lean 4.37.0-rc1).** Fixtures in `runs/eng/s11_unitcost/` are variants of
S0009's 617-leaf tree (`parts/N_nfw.lean`, `wt14a_0`), each run 2–4 times with `nice -n 19 lake env lean`.
- *Dyadic box endpoints alone:* no change. Rounding the box outward to `2^-30`, `2^-20` or `2^-16` gives
  21.0–25.4 s per run, against 20.6–23.1 s for the original box. At `2^-12` the tree no longer closes.
- *Evaluator that shares sub-results:* no change.
- *Leaves tagged with the index of the certifying expression:* one evaluation per leaf instead of trying expressions
  in turn. About 21 ms per leaf, against about 28 ms.
- *Tagged leaves plus a dyadic evaluator:* numbers `m / 2^e` with integer mantissa and no gcd normalization,
  `THI` rounded up. About 12 ms per leaf; about 10 ms when the box holds only the 7 variables used.
- *Reading:* the kernel's cost is the number of reduction steps, not the size of the numbers. A far-field checker
  built this way is about 2.5 × cheaper per tree leaf. It needs its own soundness proof (not written) and far-field
  boxes rounded outward to dyadic endpoints.
- *Dual certificates:* their unit cost was not measured. The "dyadic unit" range of 10–20 ms covers larger
  expressions, but that is an assumption.

**Assessment.**
- Against S0010, the projected certificate is ×1.6 smaller at the same unit cost and ×3.1 smaller with the dyadic
  tagged checker: 114–224 kernel-hours and 1.8–2.8 GB calibrated.
- That is about 3–6 × p = 8 in kernel time and 2–3 × in size.
- From S0009 to here, primitives per relaxation leaf fell from 759 to 235.
- Further tip work has diminishing returns. The remaining cost is spread over side checks, dual certificates and
  tips.
- The main open work is no longer sizing. It is the checker for relaxation leaves (dual certificates, disjunction
  branches, side chains, lens tips with alternative disks, `μ`-free leaves, dyadic evaluation) and its soundness
  proofs, the free-center normalization in `M_reduce`, and a `lakefile.toml` entry.

### 6.9 Step S0012: relaxation-leaf checker (researcher chose "Build leaf checker (A1)")

**Result.** A generic Lean checker for relaxation leaves exists, with a soundness theorem that is KERNEL-CHECKED and
AXIOM-AUDITED. It is a component: it does not prove `FarFieldW`. Fourteen real far-field relaxation leaves were
exported as exact certificates. Each was checked by the Lean kernel and turned into an exclusion theorem.

**Lean: `leaf/LeafCore.lean`.**
- Built by `leaf/build_leaf.sh` (`generators/build.py`) from `parts/A_defs`, `parts/B_iv`, `parts/N_gen` and
  `leaf/parts/L0_pre` … `L6_leaf`. It is not part of `P11Main.lean`.
- `L0_pre` copies, with provenance: `mv`, `envG`, `anchorQ` … `same_disk`, `LCover` (from `K_fin`, `G_nf`,
  `M_reduce`) and `pigeon_r` (from `proto/PigeonR.lean`). The rest is new code.
- Main theorem:

```
theorem leaf_sound (B : List (ℚ × ℚ)) (c : Cert) (h : chkLeaf B c = true) (r : ℝ) (G : Fin 11 → Pt)
    (hG : LCover r G) (hr : r ^ 2 < 451630573 / 10000000000) (hB : InB B (envG G)) : False
```

- Reading: if the Boolean checker accepts certificate `c` for the rational box `B` of the 22 center coordinates,
  then no anchor-labeled covering (`LCover`, the form `M_reduce` produces) with `r² < THq` has its centers in `B`.
- `THq = 0.0451630573` lies above `R11² ≈ 0.045163057266`. Linking the two through `R11_bracket` is part of the
  open far-field glue.

**What the checker checks.** A certificate builds a list of *facts*. A fact is a rational box `X × Y` holding a point
that lies within `r` of every center in a list `cs`, and within `r` of at least one center in a list `alts`. The nine
anchor facts come first (from `LCover`). Four kinds of step each add one fact:

| step | adds | soundness |
|---|---|---|
| `fix` | a point of `Q` covered by one center | box separation (`bsep`) from all other centers |
| `seg` | the disks `i`, `j` meet | `seg_meet`: the segment `G_i G_j` is connected, and the other disks miss it on 8 pieces |
| `side` | a chord end along a side of `Q` | `chord_end_h` / `side_witness_h` after a symmetry `Tr` to the bottom side. Radius pieces run from `34/900` (`pigeon_r`) to `THq` |
| `tip` | the lens tip of disks `i`, `j` is covered by one of `alts` | `tip_witness_alts`. Bisection trees (`chkT`) show the tip is inside `Q` and inside its region, and separate it from every other disk |

Certificates are built from three constructors:
- `Cert.split` branches on a fact with two or more alternatives.
- `Cert.step` adds one fact.
- `Cert.dual` closes a branch. It checks a weighted sum of tangent inequalities of the contact constraints, linear
  in the box variables, which forces `r² > THq` (`dual_sound`).

**Strict check.**
- `P11.leaf_sound` on source sha256 `624e0865…fc5f5`: run-00084 `verify.sh` "RESULT: PASSED (no errors or
  warnings)"; run-00085 `audit_theorem.sh` "RESULT: PASSED (no unauthorized axioms)"; run-00086 raw `#print axioms`
  `[propext, Classical.choice, Quot.sound]`.
- Journal: PASS, `verify=0; audit=0; raw=0`, 2026-12-13 01:07 UTC.
- A toy leaf (`LeafToy`, one dual certificate) passed first.

**Export (discovery; NOT MECHANICALLY VERIFIED except through the Lean check).**
- *Engine:* new options `dumpm=FILE dumpn=K` in `loc11.cpp`/`mwr_inc.h` (binary `loc11f`). For each audited
  relaxation leaf they write:
  - the box and the witnesses;
  - the disjunction choices of each certificate;
  - the dual multipliers re-solved on the final witness regions, and the solve point.
- *Exporter:* `discovery/s12_export.py`. It mirrors each Boolean check exactly in rational arithmetic, only to build
  data that will pass.
  - Witnesses: the dependency-closed set of used and branched witnesses.
  - Side radius pieces: 1, 2, 3 or 6, uniform in `r`; chord bounds are `2⁻⁴⁰` dyadics.
  - Tip regions: rounded outward to `2⁻³⁰`.
  - Tip trees: bisect the widest of `(x_i, y_i, x_j, y_j, μ/2)`. A separation that does not close also bisects the
    separated center.
  - Dual certificates: point rounded to `2⁻²⁴`, multipliers normalized and rounded to `2⁻³⁰`. Small contacts are
    dropped while the exact margin stays positive.
- *Checking:* `leaf/check_leaves.sh FRAGMENT OUT` assembles `LeafCore.lean`, the leaf data, one exclusion corollary
  per leaf (`leaf_sound … L_ok`) and raw `#print axioms`, then runs `lake env lean`.
- *Data:* `discovery/runs/eng/s12_leaves/`. It holds the dumps, the export logs, `stats_*.json`, the fragments in
  `lean/*.lean.in`, and the Lean logs in `logs/`.

**Sample.** Fourteen relaxation leaves, from lines 1–14 of `runs/eng/s8_inputs/s8_bjD24.txt` (depth-24 boxes).
- 2 leaves (A0, A1) come from lines 1–2. The other 12 (B0–B11) are the first 12 leaves the 6-thread run produced from
  lines 3–14.
- This is not a weighted sample.
- Engine options: those of S0011's best configuration (`mwralt=3 altsep=16 regq tipbest=2 tipdrop=4
  mwrrlo=0.194365`), with `d4 tsplit msplit=4 ord=1 audit tiplean regpad`.

| leaf | side / tip / fix / seg steps | dual certs / splits / contacts | primitives (tip) | kernel s | RSS GB |
|---|---|---|---|---|---|
| A0 | 4 / 2 / 0 / 0 | 4 / 3 / 24 | 89 (25) | 1.9 | 6.2* |
| A1 | 6 / 3 / 2 / 0 | 8 / 7 / 63 | 264 (119) | 9.2 | 6.2* |
| B0 | 3 / 2 / 0 / 0 | 3 / 2 / 16 | 84 (38) | 2.8 | 5.3 |
| B1 | 1 / 3 / 0 / 0 | 3 / 2 / 13 | 82 (57) | 3.2 | 5.6 |
| B2 | 2 / 2 / 0 / 1 | 2 / 1 / 12 | 142 (38) | 2.8 | 5.2 |
| B3 | 4 / 1 / 1 / 0 | 2 / 1 / 14 | 438 (376) | 25.5 | 8.1 |
| B4 | 1 / 5 / 1 / 2 | 8 / 7 / 28 | 963 (764) | 52.1 | 10.8 |
| B5 | 8 / 0 / 3 / 0 | 1 / 0 / 19 | 122 (0) | 1.2 | 5.0 |
| B6 | 8 / 3 / 0 / 0 | 6 / 5 / 47 | 168 (43) | 4.2 | 5.4 |
| B7 | 6 / 0 / 0 / 0 | 1 / 0 / 10 | 65 (0) | 0.8 | 5.0 |
| B8 | 8 / 0 / 2 / 0 | 1 / 0 / 18 | 111 (0) | 1.3 | 5.3 |
| B9 | 5 / 3 / 0 / 0 | 5 / 4 / 27 | 140 (63) | 5.0 | 5.6 |
| B10 | 2 / 1 / 2 / 0 | 2 / 1 / 11 | 64 (13) | 1.2 | 5.1 |
| B11 | 7 / 6 / 0 / 1 | 13 / 12 / 63 | 1,537 (1,326) | 70.2 | 13.3 |

How the columns are counted:
- *Primitives* use the S0009 weights: a side step costs 9, a fixed point 10, a segment meet 72 (9 disks × 8
  pieces), and a tip 2 plus its tree leaves. Each dual certificate costs 1 plus its contacts. "(tip)" is the tip
  share.
- *Kernel s* is the "type checking" time of `chkLeaf … = true := by decide +kernel`, with one leaf per file and
  `set_option profiler true`.
- \* A0 and A1 were checked together in one file; the RSS shown is that file's.

**Findings.**
1. **All 14 leaves pass.** The runs are recorded in `logs/` and `logs/e2e_*.txt`.
   - Each `chkLeaf B c = true` closes by `decide +kernel`, with exit 0 and no messages.
   - Each exclusion corollary `…_excl` follows from `leaf_sound`.
   - The raw `#print axioms` of all 28 declarations prints `[propext, Classical.choice, Quot.sound]`.
   - The exported steps reproduce the engine's leaves exactly. No witness had to be dropped or changed.
2. **One separation needed a different split.** In leaf B1, a lens tip of disks 4 and 6 is separated from a disk
   whose box is 0.087 × 0.17 wide.
   - Trees over `(G_i, G_j, μ)` did not close, at depth 40 or at depth 70 with 400,000 nodes. Naive interval values
     of the bilinear forms do not converge over a wide center box.
   - Bisecting that center's coordinates as well closed the tree with a few leaves. `chkT` allows this, so no Lean
     change was needed.
   - No `μ`-free tree was needed in this sample. The engine had used `μ`-free trees for some conditions, and the
     exported `μ` trees are sometimes larger than the trees the engine chose.
3. **Kernel cost per primitive.**
   - Per leaf: 0.8–70.2 s, median 3.0 s, mean 13.0 s. Three tip-heavy leaves take 81% of the time.
   - Fit (least squares in relative error; plain least squares gives 54 / 20 ms):
     - about **57 ms per tip-tree leaf**, about twice S0009's 27 ms. A tip leaf tries up to six large expressions in
       order, starting with the two radius bounds;
     - about **11 ms per other primitive** (side check, dual contact, fixed point, segment piece), cheaper than the
       20–40 ms assumed.
   - Each file also spends about 35 s elaborating `LeafCore.lean` itself.
4. **Projection with this checker.**
   - S0011's mix per relaxation leaf (57 tip and 178 other primitives) gives 5.2 s per leaf, about 22 ms per
     primitive. That is at the low end of S0011's "S0009 unit" (20–40 ms) and above its "dyadic unit" (10–20 ms),
     which assumed the tagged dyadic checker (not built).
   - Relaxation leaves alone: 1.6·10⁵ calibrated (0.87·10⁵ × 1.87) × 5.2 s ≈ **240 kernel-hours**.
   - At this sample's mean, 13 s per leaf, it would be ≈ 590 kernel-hours.
   - The sample is too small and too heavy-tailed to choose between the two.
5. **Memory and layout.**
   - One leaf per file takes 5.0–13.3 GB RSS.
   - Twelve leaves in one file took 13.7 GB and 219 s wall (Lean elaborates the declarations in parallel).
   - A certificate needs `LeafCore` as a compiled library, which is a `lakefile.toml` change and needs the
     researcher's authorization.
6. **Dual certificates:** 59 in total, with 365 contacts and 45 splits. The exact margins after rounding are
   3.3·10⁻⁴ to 1.0·10⁻², with the largest multiplier of each certificate normalized to 1.

**Levers visible now (not done):**
- tag tip-tree leaves with their certifying expression (S0011 measured 28 → 21 ms; tip leaves here try up to six
  expressions, so likely more);
- the dyadic evaluator (S0011: about 2.5×);
- `μ`-free tip trees.

Each needs a small soundness proof in `L5_tip`/`N_gen` style.

**Still missing for `FarFieldW`:**
- the far-field tree checker, which calls `leaf_sound` at relaxation leaves and handles the engine's other leaf kinds;
- the free-center ordering (`ord=1`) in the normalization of `M_reduce`;
- the link `r < R11 → r² < THq`, and `LCover` from the normalization;
- a generator for the whole tree (the exporter covers the leaves);
- the `lakefile.toml` entry;
- the compute.

### 6.10 Step S0013: the far-field certificate (researcher chose A3: "I want this proof done")

The researcher authorized exactly one `lakefile.toml` entry (`[[lean_lib]] name = "P11Cert"`, `srcDir =
"Research/ExactOptimalityP11/cert"`, `globs = ["P11Cert.+"]`) and the full certificate run at niceness 19.

#### 6.10.1 Design (hand-written Lean, `cert/P11Cert/Base.lean`, `Swap.lean`)

- `P11Cert.Base` = the 14 parts of `P11Main.lean` (identical bodies), the relaxation-leaf checker of S0012
  (`leaf/parts/L0`–`L6`, `leaf_sound`) and three new parts:
  - `T1_tree`: a stack machine `runT` over rational boxes of the 22 center coordinates. Instructions: contraction by
    an anchor (`anc`) or by a point of `Q` that only one box can reach (`own`); exclusions `far`, `unc`, `pig`
    (three pairwise far points outside the nine anchored boxes), `emp`; the normalizations `d4` and `ord`; `acc`
    (inside the acceptance box); `rel` (a relaxation leaf, `leaf_sound`); `split`; `reg` (a region proved
    elsewhere). Soundness `runT_sound`: every box of the initial stack is good (`FGood Goal B`).
  - `T2_glue`: `rootOK` (the root box contains every normalized labeled covering at `r² < THq`), the near-field
    image `NBimg` of `NBW`, the normalization `normalizeO` (D4 normalization of `M_reduce` plus the exchange of the
    free labels 9 and 10 so that center 9 is not nearer the center of the square), `FarFieldO`, and
    `L_of_FFO : FarFieldO → LowerBound`.
  - `T3_ntree`: the same machine on scaled-natural boxes (`a / 2^64`; checker `runN`, `runN_sound`, `runN_root`,
    `rootOKN_sound`), because the rational version measured about 54 ms and 8 MB per instruction in the kernel.
- `FGoodN Goal B` (every labeled covering `LCover r G` with `r² < THq = 451630573/10^10`, normalized free centers
  and centers in `B` satisfies `Goal G`) is the per-box statement; `sq_lt_THq` gives `r² < THq` from `r < R11`.
- `P11Cert.Swap` (§6.10.3): `NGoal2`, `fgoodN_up`, `NBimgS`, `nbimgS_good`, `L_of_goodN2`, `main_of_goodN2`,
  `FFO_of_L`.
- `P11Cert.Front` (generated): the root box `sk_root` with `sk_root_ok : rootOKN sk_root = true` (kernel `decide`),
  and the 2,112 frontier boxes `fr<j>` of the skeleton.
- `P11Cert.Final` (generated): the goodness of the skeleton units from the 2,112 task theorems `t<j>_good` (lifted to
  `NGoal2` by `fgoodN_up`, except task 1533 which is proved for `NGoal2` directly), `sk_good : FGoodN NGoal2
  sk_root`, and

  ```
  theorem p11_main : … := main_of_goodN2 sk_root sk_root_ok sk_good
  theorem lowerBound : LowerBound := L_of_FFW p11_main.2
  theorem farFieldO : FarFieldO := FFO_of_L lowerBound
  theorem p11_claims : … := ⟨C0, U, lowerBound, p11_main.1.1, p11_main.1.2.1, N1, p11_main.1.2.2⟩
  ```

Proof of (L) from the certificate (`L_of_goodN2`): a covering at `r < R11` is projected into `Q`, labeled by its
anchors and normalized (`normalizeO`); the normalized covering lies in `sk_root` (`rootOKN_sound`), so by `sk_good`
either it or its relabeling by `sw510` lies (reflected) in `NBW`; in both cases `NFW` (applied to the covering or to
the relabeled covering, which is still a covering) gives `R11 ≤ r`, a contradiction.

#### 6.10.2 Production (discovery tooling; correctness rests only on the kernel check)

- Engine `discovery/loc11.cpp` (float, heuristic; binaries `loc11h`, `loc11i` with `dfsdepth=`, `skelroot=`, `diag`,
  `loc11j` with `nbswap=`). Skeleton `runs/eng/s13/sk14.skel`: the top of the tree with 2,112 frontier boxes; one
  engine stream per frontier box (`runs/eng/s13/emit_all/`).
- `discovery/s13_export.py` replays every instruction exactly (the semantics of `runN` in scaled naturals) and
  exports relaxation leaves exactly (`s12_export.py`); `s13_gen.py` writes the modules (modes `skel`, `wave`,
  `final`, `noncomp`, `usplit`; options `--extra`, `--goal2`, `--mmaxcost`); `s13_fixloop.sh` re-splits leaves the
  exporter rejects (engine option `nomroot`); `s13_compose.py` composes a task stream from a sub-skeleton;
  `s13_install.py` installs modules and writes build plans; `s13_build.py` builds them with `lake build`, one
  memory-capped `systemd-run --user --scope` per driver, re-queueing builds killed for memory.
- Waves (frontier tasks → modules; driver wall time):

  | Wave | Tasks | Modules | Driver wall | Notes |
  |---|---:|---:|---:|---|
  | skeleton | — | 3 (`K00`–`K02`) + `Front` | — | skeleton relaxation leaves and unit data |
  | w00 | 1,143 | 128 | 23,759 s | rebuilt after the `noncomputable` change |
  | w01 | 879 | 634 | 79,987 s | |
  | w02 | 9 | 98 | 25,573 s | |
  | w03 | 14 | 1,022 | 94,785 s | 14 heavy tasks; unit modules above 4 MB cut into chains (`usplit`) |
  | w04 | 1 (981) | 77 | 24,113 s | sub-skeleton + composition (§6.10.4) |
  | w05 | 1 (1533) | 15 + `Swap` | 4,030 s | goal `NGoal2` (§6.10.3) |
  | w06 | 65 | 57 | 8,466 s | tasks missed by the wave lists (§6.10.4) |
  | Final | all 2,112 | 1 | 7.4 s | coverage check: every frontier task exactly once |

- Totals: 2,038 modules (`Base`, `Front`, `Swap`, `Final`, 3 skeleton, 2,031 wave modules), 2,934,719,129 bytes of
  Lean source (largest file 12.1 MB), 17 GB of build output. Estimated kernel time 499 h (`s13_gen.py` cost model);
  the sum of per-module build wall times is 656 h (8–30 builds in parallel). Largest peak RSS of one module build
  66.7 GiB (`W03P843`); longest single module 4.6 h (`W00T000`). Calendar time 2026-12-12 to 2026-12-16.

#### 6.10.3 Finding: the swapped-label optimum

`FGoodN NGoal B` is **false** for every box `B` containing the candidate relabeled by `sw510` (labels 5 and 10
exchanged). At the candidate the anchor `(1/2, 1)` (label 5) is at the same distance from the two top centers, and
the free centers 9 and 10 are at the same distance from `(1/2, 1/2)`; so the relabeled layout is an `LCover` at
`r = R11` (`R11² ≈ 0.04516305726 < THq`) that satisfies `(G 9).1 ≤ 1/2`, `(G 9).2 ≤ (G 9).1` and
`sqd (G 10) ctr ≤ sqd (G 9) ctr`, while its reflection is about 0.24 (sup distance) from `NBW` in the coordinates of
centers 5 and 10. The engine located it: frontier task 1533 was capped, and three levels of sub-skeletons isolated
two core boxes 24 splits deep, one of which contains the relabeled candidate. The theorem is unaffected
(`FarFieldO`, with `r < R11`, is true); only the certificate goal with the threshold `THq > R11²` fails. Fix without
changing `Base` or any built module: `NGoal2 G := NGoal G ∨ NGoal (G ∘ sw510)`, the swapped acceptance box `NBimgS`
(engine option `nbswap=`, instruction `V`, register `NBimgS` with `nbimgS_good`), `fgoodN_up` to lift every
`NGoal` result, and `L_of_goodN2` as above. With the swapped box accepted, the two core boxes closed in 10 s and
task 1533 composed to 4,986 explored nodes, fail 0.

#### 6.10.4 Incidents and their fixes (none affects the result)

- 2026-12-12: systemd-oomd killed the app's process scope under memory pressure. Since then every job runs in its
  own memory-capped user scope.
- Lean code generation hit a recursion limit on the large data definitions: all generated data definitions are
  `noncomputable` (the kernel check is unaffected); wave 0 was regenerated and rebuilt.
- 25 engine tasks had not finished and were rerun. Task 981 had one failed node (depth limit 30 of `emit_dfs`):
  rerun through a 52-task sub-skeleton (`dfsdepth=200`) and composed. Task 1533: §6.10.3.
- A unit module of 36 MB (task 977) would have needed 140–320 GiB: `usplit` cuts unit modules above 4 MB into
  chains (the concatenated chunk bodies were checked equal to the original, 14 of 14).
- 65 frontier tasks had finished in `emit_all` but were in no wave list; found by the coverage check before `Final`
  and generated as wave 6.
- 2026-12-15: two build drivers exceeded their own memory caps (the default `OOMPolicy=stop` stopped each whole
  scope; about 2.5 h of build time lost, nothing damaged). Now `OOMPolicy=continue` and at most 12 parallel builds
  per 200 GiB.
- One relaxation leaf of task 2096 (440 KB, estimated 2,377 kernel-s in a single declaration) was killed three times
  at about 110 GiB: kernel memory grows with the cost of one declaration. `s13_gen.py --mmaxcost 900` re-splits
  such leaves; wave 6 was regenerated (50 of 56 modules byte-identical) and the scan of all 1,680 leaf modules found
  no other leaf above the 900 s budget.

## 7. Verification record

Environment: Lean 4.37.0-rc1 (commit 0b77e12952ad), Mathlib v4.37.0-rc1 (rev 31ce06eaadf4), Lake 5.0.0; git HEAD
`0161d55` (branch `research/p8-p10`, nothing committed by this run); 38 cores, 369 GB RAM. All commands at
`nice -n 19`. `lakefile.toml`: the `P11Cert` library entry authorized by the researcher (§6.10) is the only change.

Commands (exactly as run, from the MathResearch root):

```
nice -n 19 /usr/bin/python3 tools/researchctl.py lean Research/ExactOptimalityP11 --file P11Main.lean --timeout 3000
nice -n 19 /usr/bin/python3 tools/researchctl.py check Research/ExactOptimalityP11 --file P11Main.lean --theorem <T>
nice -n 19 lake env lean <scratch copy of P11Main.lean followed by 15 #print axioms lines>
```

- Compile of the S0003 `P11Main.lean` (sha `6b872123…`): run-00037, PASS, exit 0, 163 s, no warnings.
- Strict checks (`verify.sh` + `audit_theorem.sh` + raw `#print axioms`, all on source sha `6b872123…`), all
  **PASS** with `verify=0; audit=0; raw=0`, 2026-12-11 18:13–19:27 UTC: `P11.main_of_FF`, `P11.FF_iff_L`,
  `P11.NF`, `P11.N1`, `P11.ub_cover`, `P11.S1`, `P11.C0`, `P11.R11_bracket`, `P11.N1_set`, `P11.rho_le`
  (checkpoint S0003, formal; logs in `.autonomy/logs/`). `verify.sh`: "RESULT: PASSED (no errors or warnings)".
- Earlier strict checks: `P11.C0`, `P11.R11_bracket` on `P11A.lean` (checkpoint S0001); `P11.ub_cover`, `P11.S1` on
  the intermediate `P11S.lean` (checkpoint S0002); `P11.NF` on the intermediate `P11Main.lean` (before the reduction
  module was added).
- Independent raw axiom check of the S0003 source (exit 0): each of `C0`,
  `R11_bracket`, `ub_cover`, `S1`, `NF`, `N1`, `N1_set`, `rho_le`, `rho_eq_of_L`, `isLeast_of_L`, `N2_of_L`,
  `L_of_FF`, `FF_of_L`, `FF_iff_L`, `main_of_FF` prints
  `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- **Step S0007** (source sha `c5d04e95…7e51`, 2,039,743 bytes): compile of the rebuilt `P11Main.lean` with no
  output in about 5 minutes (development run). Strict checks, 2026-12-12 UTC, command
  `nice -n 19 /usr/bin/python3 tools/researchctl.py check Research/ExactOptimalityP11 --file P11Main.lean
  --theorem <T> --timeout 3600`, all **PASS** with `verify=0; audit=0; raw=0`: `P11.NFW` (18:52–19:07, runs
  00072–00074), `P11.main_of_FFW` (19:07–19:22, runs 00075–00077), `P11.FFW_iff_L` (19:22–19:37, runs 00078–00080).
  `verify.sh`: "RESULT: PASSED (no errors or warnings)"; `audit_theorem.sh`: "RESULT: PASSED (no unauthorized
  axioms)". An earlier attempt with the unqualified name `NFW` (runs 00068–00070) failed in the audit stage with
  "Unknown constant `NFW`": the audit file does not open the namespace, so the qualified name is required (as in
  S0003). It is recorded in the journal as a failed check. A following `main_of_FFW` attempt (run 00071) was
  stopped by me before it finished. Neither concerns the proof.
- Independent raw axiom check of the S0007 source (`deliverables/raw_axioms_all.txt`, exit 0): a scratch copy of
  `P11Main.lean` followed by 25 `#print axioms` lines. Each of the 15 declarations above and `chkT_sound`,
  `forced`, `lens_tip`, `NFW`, `NB_sub_NBW`, `FFW_of_FF`, `L_of_FFW`, `FFW_of_L`, `FFW_iff_L`, `main_of_FFW`
  prints `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- **Step S0010** (`proto/PigeonR.lean`, sha256 `4a9e0665db48438c1a6d195ccd216d41186969c8454a001031239e136d3917b8`,
  standalone):
  - `nice -n 19 lake env lean Research/ExactOptimalityP11/proto/PigeonR.lean`: exit 0, no output. The first draft
    needed `noncomputable` on `pts` and the non-deprecated `Set.mem_ofPred_eq`.
  - `nice -n 19 ./verify.sh Research/ExactOptimalityP11/proto/PigeonR.lean`: "RESULT: PASSED (no errors or
    warnings)", exit 0.
  - `nice -n 19 ./audit_theorem.sh Research/ExactOptimalityP11/proto/PigeonR.lean pigeon_r`: "'pigeon_r' depends on
    axioms: [propext, Classical.choice, Quot.sound]"; "RESULT: PASSED (no unauthorized axioms)", exit 0.
  - Raw `#print axioms` of `pigeon_r`, `pts_sep` and `sqd_le_two`: `[propext, Classical.choice, Quot.sound]` each.
  - Logs: `proto/logs/`. Journal strict check run 00083: PASS, `verify=0; audit=0; raw=0`.
- **Step S0012** (`leaf/LeafCore.lean`, sha256 `624e0865b9ea8b0412b9d4ef711a3579add00f5b15297e4110a57000006fc5f5`,
  standalone, 2,228 lines):
  - Command: `nice -n 19 /usr/bin/python3 tools/researchctl.py check Research/ExactOptimalityP11 --file
    leaf/LeafCore.lean --theorem P11.leaf_sound`.
  - Result: **PASS**, `verify=0; audit=0; raw=0`, 2026-12-13 01:07 UTC (runs 00084–00086).
  - `verify.sh`: "RESULT: PASSED (no errors or warnings)". `audit_theorem.sh`: "'P11.leaf_sound' depends on axioms:
    [propext, Classical.choice, Quot.sound]", "RESULT: PASSED (no unauthorized axioms)".
  - An earlier attempt passed the file path relative to the MathResearch root instead of the problem directory.
    `researchctl.py` rejected the path before running Lean and wrote no journal entry.
  - Test leaves (development runs, not journal checks): `nice -n 19 leaf/check_leaves.sh
    discovery/runs/eng/s12_leaves/lean/dumpB.lean.in <scratch>/e2eB.lean`, and the same for `dump8.lean.in`.
    Exit 0 and no messages; 219 s and 43 s wall.
  - Raw `#print axioms` of `P11.A0_ok` … `P11.B11_excl` (28 declarations): `[propext, Classical.choice,
    Quot.sound]` each (`discovery/runs/eng/s12_leaves/logs/e2e_*.txt`).
- **Step S0013** (library `P11Cert`, `cert/P11Cert/`, 2,038 modules; manifest `deliverables/P11Cert_MANIFEST.sha256`,
  sha256 `f09228d5a811306c5b784f5e1f830c87e7c0990f47d396019cfdafdb9417106d`):
  - Build: every module by `nice -n 19 lake build P11Cert.<M>:olean` (driver `discovery/s13_build.py`), no errors or
    warnings; `Final`: `nice -n 19 lake build P11Cert.Final:olean`, "Build completed successfully (22365 jobs)",
    7.4 s, 2026-12-16 19:56 UTC (log `discovery/runs/eng/s13/build_final.log`). `nice -n 19 lake build --no-build
    P11Cert`: "All targets up-to-date (22367 jobs)", exit 0.
  - Strict checks, 2026-12-16 19:57–20:02 UTC, command `nice -n 19 /usr/bin/python3 tools/researchctl.py check
    Research/ExactOptimalityP11 --file <F> --theorem <T> --timeout 3600` (each inside its own `systemd-run --user
    --scope`), all **PASS** with `verify=0; audit=0; raw=0; raw-report=yes`:
    `P11.p11_claims` (runs 00087–00089), `P11.p11_main` (00090–00092), `P11.lowerBound` (00093–00095),
    `P11.farFieldO` (00096–00098) on `cert/P11Cert/Final.lean` (sha256
    `1043aea07ffdb59776a3f28dd1e5e77fec8d681a6201c23650a79cba82d9d03f`); `P11.L_of_goodN2` (00099–00101),
    `P11.main_of_goodN2` (00102–00104) on `cert/P11Cert/Swap.lean` (sha256
    `d2b80044143c3c9def9549f2f43cc96eb4e242cfe3ed1e2acff21e78dd1fcbf0`). `verify.sh`: "RESULT: PASSED (no errors or
    warnings)"; `audit_theorem.sh`: "'<T>' depends on axioms: [propext, Classical.choice, Quot.sound]", "RESULT:
    PASSED (no unauthorized axioms)"; raw `#print axioms`: the same list for each.
  - `#print axioms` follows every constant the proof uses, through all imported modules, so the six results above
    rest on the three standard axioms only. The kernel checked each imported module's proofs when that module was
    built; `Final.lean`'s checks reuse those built modules, as Lake does for every library.
  - Fidelity printout (`#check @P11.p11_claims`, `#print` of `Pt`, `sqd`, `Q`, `Cover`, `Feas`, `rho`, `R11`,
    `tStar`, `xs`, `Bx`, `LowerBound`), development run on a scratch file importing `P11Cert.Final`, exit 0: §9.
  - Other key hashes: `cert/P11Cert/Base.lean` `2e649ae42d29c5891f95c78789a5777501baa21aad595a15282b62229573865f`,
    `cert/P11Cert/Front.lean` `724331c07eb1037dee7e6c23751cabd01be6157b2afd34c2ea1607a48a2f8584`, `P11Main.lean`
    unchanged (`c5d04e95…7e51`).
  - `researchctl conclude … --result proved --theorem P11.p11_claims` recorded 2026-12-16 (status
    PROVED_PENDING_RESEARCH_REVIEW). The formal checkpoint snapshot was not taken: `researchctl` caps a snapshot at
    2 GiB of Lean sources and the project holds 5.7 GiB (`cert/P11Cert` 2.73 GiB plus generator copies under
    `discovery/runs/eng/s13/lib/`), see §10.
- Source scan: no `sorry`, `admit`, `axiom` declaration or `native_decide` in `P11Main.lean`,
  `proto/PigeonR.lean`, `leaf/` or `cert/P11Cert/` (the words occur only in docstrings that state their absence;
  `grep -rnE` over all 2,038 certificate modules, 2026-12-16).
- Policy: allowed axioms `propext`, `Classical.choice`, `Quot.sound`; `decide +kernel` (kernel reduction) is used
  for interval certificates, as in p = 8/9/10.

## 8. Files

- `P11Main.lean`: the assembled result (= `build.py` of `parts/A_defs, B_iv, C_rootdata, C_root, D_geom, E_ub,
  F_stress, G_nf, K_fin, K_main, M_reduce, N_gen, N_nfw, N_main`). `P11A.lean`: the root alone (checkpoint S0001).
- `proto/PigeonR.lean`: standalone lemma `pigeon_r` (S0010), with logs in `proto/logs/`. It is not part of
  `P11Main.lean`.
- `leaf/` (S0012): `LeafCore.lean` (relaxation-leaf checker and `leaf_sound`, standalone, not part of
  `P11Main.lean`), assembled by `build_leaf.sh` from `parts/A_defs, B_iv, N_gen` and `leaf/parts/L0_pre` (copies with
  provenance), `L1_dual`, `L2_geo`, `L3_step`, `L4_side`, `L5_tip`, `L6_leaf`. `check_leaves.sh` checks exported leaf
  fragments. `test_dual.lean.in` is the toy dual test.
- `parts/`: hand-written (`A_defs`, `K_main`, `M_reduce`, `N_gen`, `N_main`), reused with provenance (`B_iv`,
  `C_root`, `D_geom` from p = 9; in `N_gen`, lemmas adapted from p = 10's `D_side.lean`/`P10F.lean`) and generated
  (`C_rootdata`, `E_ub`, `F_stress`, `G_nf`, `K_fin`, `N_nfw`).
- `generators/`: `gen_root.py`, `gen_ub.py` (+ `gen_ub_geom.py`), `gen_stress.py`, `gen_nf.py` (`NF_INV=80`),
  `gen_fin.py`, `gen_nfw.py` (S0007; writes `parts/N_nfw.lean` and `nfw_trees.json`), `build.py`, `pe.py`,
  `pex.py`; lint lists `noring*.txt`, `semiring_fin.txt`, `*_lint.json`.
  Python: `~/miniconda3/envs/py311/bin/python -I` (sympy, mpmath).
- `discovery/`: census/triage tools and outputs, `cand11.py`, `export11.py`, `loc11.cpp` (far-field engine with
  `knuth`/`knuth2` sizing commands and the S0004/S0005 options `agrid=`, `ord=`, `rmaxw=`, `only=`, `pre1`, `segn=`, `segw`), `calib/`
  (p = 9 engine `loc9k.cpp` with `knuth2`/`pre1`, exact p = 9 tree count, calibration runs), `sym/` (cells, stress),
  `gate_a_summary.py`, `deep_probe_analysis.py`, `holes2.py`, `eng_summary.py`, `mask_probe.py`, `box_minrad.py`,
  `mwr_inc.h` (S0006 moving-witness relaxation, included by `loc11.cpp`), `mwr.py` and `mwr_nbshell.py` (prototype),
  `nfw_feas.py` (S0007 sizing of the wide near field), `s8_*.py` (S0008 profiling, classification and summaries;
  engine options `prof`, `profbox`, `tsplit`, `msplit=`, `apb=`, `mwralt=` and commands `support`, `bjtest` in
  `loc11.cpp`/`mwr_inc.h`), `s9_aud.py` and `s9_extrap.py` (S0009/S0010 leaf audit and size model; S0010 options `tipform`, `tipslope`,
  `tipmu0`, `tipmu0s`, `tipdrop=`, `mwralt=` and `TIPHIST`; S0009 `bjtest` options
  `audit`, `share`, `tiplean`, `regpad`, `tipla`, `mwrrlo=`, `noprune`; unit-cost fixtures `runs/eng/s9_unitcost/`;
  S0011 options `altsep=`, `regq`, `tipbest=`, `opt`, `opttry=`, `altfirst`, size-model options `--unit`, `--json`,
  `--failcost`, and the checker-design fixtures `runs/eng/s11_unitcost/` with `mkvar.py`; S0012 options `dumpm=`,
  `dumpn=` (binary `loc11f`), exporter `s12_export.py`, leaf data `runs/eng/s12_leaves/`),
  `runs/eng/` (S0004–S0006 runs and
  `summary.json`). Build: `nice -n 19 g++ -O2 -std=c++17 -pthread -o loc11k loc11.cpp`.
- `cert/P11Cert/` (S0013, Lake library `P11Cert`): `Base.lean` (hand-assembled by `leaf/mkbase_module.py` from the
  `P11Main.lean` parts and `leaf/parts/`), `Swap.lean` (hand-written), `Front.lean`, `K00`–`K02.lean`,
  `W00*`–`W06*.lean` and `Final.lean` (generated by `discovery/s13_gen.py`). Build plans and logs:
  `discovery/runs/eng/s13/lib/plan_*_inst.json`, `discovery/runs/eng/s13/build_*`. Rebuild of the library from the
  engine streams: `s13_fixloop.sh` per wave (§6.10.2), `s13_gen.py usplit`, `s13_install.py`, `s13_build.py`, then
  `s13_gen.py final … --goal2 1533`.
- `discovery/` (S0013): `s13_export.py`, `s13_gen.py`, `s13_fixloop.sh`, `s13_compose.py`, `s13_install.py`,
  `s13_build.py`; engine `loc11.cpp` (binaries `loc11h`, `loc11i`, `loc11j`); data `runs/eng/s13/` (skeleton,
  task streams, sub-skeletons, mfix streams, generated waves).
- `deliverables/`: `P11Cert_MANIFEST.sha256` (S0013: sha256 of all 2,038 certificate modules), `raw_axioms_all.txt`,
  `MANIFEST.sha256` (sha256 of every project file except `handoff/` and the
  checkpoint snapshots), `P11_audit_package.tar.gz` (compact audit archive: reports, full Lean source and parts,
  generators, journal and logs, Gate A data; there are no far-field certificate modules to omit) and its `.sha256`.
- Handoff ZIP `P11_ExactOptimality_handoff.zip` (sha256 `b46294f1…f102`), extracted read-only in `handoff/`; its
  scripts were not executed.

Rebuild: run the generators (any order after `gen_root.py`; `gen_nf.py` with `NF_INV=80`; `gen_nfw.py` uses
`~/miniconda3/envs/py311/bin/python -I`), then
`build.py P11Main.lean parts/…` in the order above, then the compile command of §7.

## 9. Fidelity review

**Step S0013, the main result.** Elaborated type of `P11.p11_claims` (`#check`, `pp.fieldNotation false`):

```
(∃! x, x ∈ P11.Bx ∧ P11.sys x = 0) ∧
  (∃ F, (∀ (i : Fin 11), F i ∈ P11.Q) ∧ P11.Cover P11.Q F P11.R11) ∧
    (∀ (F : Fin 11 → P11.Pt) (r : ℝ), P11.Cover P11.Q F r → P11.R11 ≤ r) ∧
      P11.rho 11 P11.Q = P11.R11 ∧
        IsLeast {r | ∃ F, P11.Cover P11.Q F r} P11.R11 ∧
          (∀ (V : Finset P11.Pt), (∀ v ∈ V, v ∈ P11.Q) → P11.rho 11 ↑V < P11.R11) ∧
            ∀ (V : Finset P11.Pt), (∀ v ∈ V, v ∈ P11.Q) → P11.rho 11 ↑V < P11.rho 11 P11.Q
```

Against the frozen claim (§1), line by line: (C0) existence and uniqueness of the root in the closed rational box
`Bx`; the 20-digit bracket and `R11 > 0` are `R11_bracket` and `tStar_pos` (strict-checked on `P11Main.lean`;
identical in `Base`). (U) centers in `Q`, closed disks, non-strict. (L) all `F : Fin 11 → Pt` and all real `r`,
centers unrestricted, no symmetry, labeling or topology hypothesis, non-strict. `rho 11 Q = R11` with `rho` the
infimum over centers in `Q`; `IsLeast` over unrestricted centers. (N1) every `Finset` inside `Q`, including `∅`,
strict. (N2) strict. The printed definitions (`#print`) are those of §1: `Pt = ℝ × ℝ`; `sqd` the squared Euclidean
distance (not Mathlib's sup metric); `Q` the closed unit square; `Cover S F r = 0 ≤ r ∧ ∀ v ∈ S, ∃ i, sqd v (F i) ≤
r²`; `Feas`, `rho` as frozen; `R11 = √tStar`, `tStar = xs 5`, `xs` the chosen root of `C0`. No hypothesis was
added and no quantifier, domain or strictness changed. The statement lives in `P11Cert`, whose `Base` repeats the 14
parts of `P11Main.lean` with byte-identical bodies (compared part by part, 2026-12-16), so `P11.Q`, `P11.Cover`,
`P11.rho`, `P11.R11` are the definitions reviewed in the earlier steps.

`p11_main` additionally gives `FarFieldW`; `lowerBound : LowerBound` is (L) itself; `farFieldO : FarFieldO` is the
far-field statement with the extra order hypothesis (a consequence of (L)). The goal `NGoal2` and the threshold
`THq` are internal to the certificate; they do not appear in any of these statements.

**Earlier steps.**

- `Pt`, `sqd`, `Q`, `Cover`, `Feas`, `rho` are verbatim copies of the p = 9 / `QHMain.lean` conventions and match
  the frozen claim (closed disks, closed square, squared Euclidean distance, repeated centers allowed).
- `LowerBound` quantifies over all `F : Fin 11 → Pt` and all real `r` with no domain, symmetry or topology
  restriction; centers outside `Q` are handled by projection inside the proof of `L_of_FF`.
- `N1` is stated for every `Finset Pt` inside `Q`, including `∅`; strict `<` as in the claim. `N2_of_L` likewise.
- `R11` is defined as the square root of the `t`-coordinate of the unique root in `Bx`; the bracket pins it to 20
  digits; the system equals the handoff system with `c`, `X` substituted and the stationarity closure `g0`.
- `FarField` is a reformulation, not a weakening: `FF_iff_L` proves it equivalent to (L). The same holds for
  `FarFieldW` (`FFW_iff_L`), which differs from `FarField` only in the target box (`NBW ⊇ NB`, `NB_sub_NBW`).
- `NFW` has exactly the shape of `NF`: any `G : Fin 11 → Pt` with all 22 coordinates in the closed box `BBW`
  (center `±1/40`, anchor labels), any `r` with `Cover Q G r` (which includes `0 ≤ r`); conclusion `rt ≤ r²`,
  i.e. `R11 ≤ r`. No symmetry, labeling or centers-in-`Q` hypothesis; the threshold `THI` is internal to the proof
  (`r² ≥ THI` gives the conclusion directly via `rt_lt_THI`).
- Deviations from the handoff: `import Mathlib` (the project's Mathlib; the handoff wrote `MathLib`); namespace `P11`
  and house-style names instead of the proposed `P11Exact.*` (`candidate_exists_unique` → `C0`,
  `candidate_covers` → `ub_cover`/`U`, `near_field` → `NF`, `far_field` → `FarField` (open),
  `exact_p11_global_optimality` → `main_of_FF` (conditional), `p11_finite_nonattainment` → `N1`/`N2_of_L`).

## 10. Limitations and open obligations

**After step S0013 (current).**

1. **Research review pending.** The result is AXIOM-AUDITED, not RESEARCH-REVIEWED. The researcher's review of the
   statement (§9) and of the hand-written parts (§11) is the next step.
2. **Size and trust in the build.** The far field rests on 2,031 generated modules (2.73 GiB of source, 17 GB of
   build output, about 656 module-build hours). Each module was kernel-checked once when Lake built it; the final
   checks reuse those builds (§7). No independent replay of the build output (for example with `lean4checker`) and no
   clean-room rebuild has been done. A full rebuild takes several days on this machine.
3. **Archival size.** The certificate source (2,934,719,129 bytes) exceeds the private-archive helper's limit
   (`max_total_bytes` 2 GiB) and `researchctl`'s checkpoint snapshot limit (2 GiB; the project holds 5.7 GiB of
   `.lean` including generator copies). Neither the formal checkpoint snapshot nor the private archive can be made
   under the current limits; both need the researcher's decision. Private archive attempt, 2026-12-16: evidence
   capture PASS (`20261216T201425Z-7ae2e5`; build 0, audit 0 for `P11.p11_claims`, `P11.p11_main`,
   `P11.lowerBound`); `validate` of the `optimality` record failed with one error only, "total size 2936037350 bytes
   exceeds max_total_bytes 2147483648 (REPRODUCIBILITY_BLOCKED)"; the live `archive` run stopped with `BLOCKED
   SCAN_FAILED` (exit 3) before any remote write and kept a local pending record
   (`~/research-private-archive/pending/area-p-center-p11/20261216T200011Z-optimality-5c0d5ddc14db211b`). The
   `nonattainment` record (`P11.p11_claims`) is written and has the same size; it was not run.
4. The engine (`loc11`) is float and heuristic, and the generators are untrusted tooling: every instruction they
   produce is re-checked by the Lean kernel; they only affect whether the certificate exists, not its correctness.
5. Census and structure figures (§6, §6.1–§6.9) are numerical (NOT MECHANICALLY VERIFIED).

**Before step S0013 (kept for the record).**

1. **(FF)/(FFW)/(L) was open.** No far-field certificate exists. The wide near field (`NFW`, S0007) does not change
   the far-field size measurably (§6.4). After S0008 (§6.5) the estimated node count is about p = 8 scale (0.3–0.45 ×
   calibrated, heavy-tailed), but about half the leaves are moving-witness relaxation leaves that each need a dual
   certificate and interval proofs of forced witnesses; no checker for them exists, and the free-center ordering
   would need an extended normalization in `M_reduce`. S0009 (§6.6) measured these certificates at about 600–750
   interval primitives per relaxation leaf (mostly lens-tip trees), i.e. about 4–8 GB and 800–1,900 kernel-hours
   calibrated (unit cost 27 ms per tree leaf, measured). The engine's lower radius (area bound) is not in Lean; the
   formalizable pigeonhole bound `r ≥ √34/30` (now proved: `pigeon_r`, standalone) gives about the same total.
   S0010 (§6.7) lowered the projection to about 2–3.5 GB and 350–700 kernel-hours calibrated (10–20 × p = 8)
   by dropping expensive tips; better interval forms did not help. S0011 (§6.8) lowered it to about 1.8–2.8 GB
   and 114–224 kernel-hours calibrated (3–6 × p = 8). That figure assumes a tagged dyadic checker, measured at
   10–12 ms per tree leaf, whose soundness proof is not written. Gate A is red (§6, §6.1): about 10⁸ nodes (~50 × p = 8)
   with the S0004 engine; heavy-tailed and uncertain by a factor of several. Five engine changes did not reduce
   the total robustly. The moving-witness relaxation (§6.3) reduces it to about 5·10⁶ nodes calibrated, but its
   leaves need heavy certificates (tip-region interval data, sums-of-squares certificates, witness lemmas) for
   which no checker exists.
2. The far-field engine (`loc11`) is float and heuristic; it is used only for sizing. The relaxation-leaf checker
   `leaf_sound` (S0012, §6.9) is AXIOM-AUDITED and tested on 14 real leaves. Not written yet:
   - the far-field tree checker, which must handle the other leaf kinds and call `leaf_sound`;
   - the free-center ordering in `M_reduce`;
   - the link `r < R11 → r² < THq`;
   - a generator for the whole tree.

   The checker's tip trees use naive rational intervals only. There are no tagged leaves, no dyadic evaluator and no
   `μ`-free trees, so tip-tree leaves cost about 57 ms each.
3. Producing the far-field certificate as a multi-module library needs a `[[lean_lib]]` entry in `lakefile.toml`
   (requires the researcher's authorization) and resources far beyond p = 8.
4. Census and structure figures are numerical (NOT MECHANICALLY VERIFIED).

## 11. Referee checklist

Step S0013 (the unconditional result):

- [ ] `p11_claims` statement against the frozen claim (§9); definitions printed in §9.
- [ ] `Base` = the `P11Main.lean` parts (identical bodies) + `leaf/parts/` + `T1_tree`, `T2_glue`, `T3_ntree`.
- [ ] `runT_sound` / `runN_sound`: each instruction (`anc`, `own`, `far`, `unc`, `pig`, `emp`, `d4`, `ord`, `acc`,
      `rel`, `split`, `reg`); scaled-natural comparisons (`2^64`, `THq` as `TN / (TD · 2^128)`); `toQB`.
- [ ] `rootOKN_sound`: the root box contains every normalized labeled covering at `r² < THq`.
- [ ] `normalizeO`, `label`, `sq_lt_THq`; `L_of_FFO`.
- [ ] `Swap`: `NGoal2`, `fgoodN_up`, `NBimgS` (coordinates of centers 5 and 10 exchanged), `nbimgS_good`,
      `cover_comp`, `L_of_goodN2` (both cases end in `NFW`), `main_of_goodN2`.
- [ ] `Final`: `sk_good` from the skeleton units and the 2,112 task theorems; `p11_main`, `lowerBound`,
      `farFieldO`, `p11_claims` (§6.10.1).
- [ ] Axioms: journal runs 00087–00104; source hashes as in §7; manifest `deliverables/P11Cert_MANIFEST.sha256`.

Earlier steps:

- [ ] `C0`: system = handoff system (§3); box, contraction certificate, uniqueness in `Bx`.
- [ ] `R11_bracket` direction and digits.
- [ ] `ub_cover`: cells cover `Q`; 18 tight vertices at `t*`; 6 circumcenters strictly inside.
- [ ] `S1`: weights positive, vertex/center equations, closing equations multiples of `g0`.
- [ ] `NF`: `NB` definition (half-width `1/80`, anchor labels); tie points in `Q`; owners nearest.
- [ ] `NFW`: `BBW` (half-width `1/40`, same centers as `BBN`); chains and their order along each side; limit
      coverage (`forced`) hypotheses; lens tips (orientation `σ`, `μ ≤ 5/8` via `mu_le`); `chkT_sound`;
      the witness vector given to `S1` (slots and side coordinates).
- [ ] `N_main`: `NB_sub_NBW`; `L_of_FFW` = `L_of_FF` with `NFW`; `main_of_FFW` conditional only.
- [ ] `N1`: direction, owner choice, strict cell lemmas, finite-set argument; `V = ∅` included.
- [ ] `M_reduce`: projection, labeling (injectivity from anchor separation), normalization completeness (all three
      symmetries, free labels fixed), the map back by `reflX`/`pX`, threshold direction `r < R11`.
- [ ] `FF_iff_L`, `main_of_FF`: conditional statements only; nothing unconditional is claimed for (L).
- [ ] Axioms: `deliverables/raw_axioms_all.txt` and the journal's strict checks, source hash as in §2.
- [ ] `leaf_sound` (`leaf/LeafCore.lean`, standalone):
      - facts: box, contacts, alternatives;
      - anchor facts from `LCover`;
      - each step's soundness: `fix`, `seg_meet`, side chains under the symmetries `Tr`, lens tips with
        alternatives;
      - `split` on alternatives;
      - `dual_sound`: tangent inequalities, signs of `μ`, `THq` threshold;
      - `THq > R11²`.
- [ ] `pigeon_r` (standalone): the twelve points lie in `Q` and are pairwise at squared distance at least
      `34/225`; copied definitions identical to `parts/A_defs.lean`.
