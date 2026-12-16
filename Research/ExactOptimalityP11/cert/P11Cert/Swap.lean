module

public import P11Cert.Base

/-! # P11Cert.Swap

The far-field goal with both labelings of the optimum (step S0013, 2026-12-15).

At the candidate, the anchor `(1/2, 1)` (label 5) is at the same distance from the two top centers
`(c, 1 - d)` and `(1 - c, 1 - d)`, and the free centers 9 and 10 are at the same distance from the
center of the square.  So the candidate relabeled by `sw510` (labels 5 and 10 exchanged) is a
labeled covering at `r = R11` (`r² < THq`) that satisfies every normalization of `FGoodN` (`(G 9).1
≤ 1/2`, `(G 9).2 ≤ (G 9).1`, `sqd (G 10) ctr ≤ sqd (G 9) ctr`), but it does not lie, reflected, in
`NBW`.  Hence `FGoodN NGoal B` is false for every box `B` containing it (the engine found it in
frontier box 1533), and the far-field certificate uses the goal `NGoal2`: `NGoal` for `G` or for `G`
relabeled by `sw510`.  Both cases give `R11 ≤ r` by `NFW`, because a covering stays a covering under
a relabeling.  The acceptance box of the relabeled case is `NBimgS` (`NBimgN` with the coordinates
of centers 5 and 10 exchanged); every box inside it is good (`nbimgS_good`).  Goodness for `NGoal`
implies goodness for `NGoal2` (`fgoodN_up`), so every certificate module built for `NGoal` is used
unchanged.

Own code.  No `sorry`, no `admit`, no `axiom`, no `native_decide`. -/

set_option linter.mathlibStandardSet false

@[expose] public section

namespace P11

/-- Relabeling that exchanges labels 5 and 10. -/
def sw510 : Fin 11 → Fin 11 := ![0, 1, 2, 3, 4, 10, 6, 7, 8, 9, 5]

theorem sw510_inv : ∀ i, sw510 (sw510 i) = i := by decide

/-- The far-field goal for both labelings of the optimum. -/
def NGoal2 (G : Fin 11 → Pt) : Prop := NGoal G ∨ NGoal (fun i => G (sw510 i))

theorem ngoal_le2 (G : Fin 11 → Pt) (h : NGoal G) : NGoal2 G := Or.inl h

theorem fgoodN_goal_mono {A B : (Fin 11 → Pt) → Prop} (h : ∀ G, A G → B G) {R : List (ℕ × ℕ)}
    (hR : FGoodN A R) : FGoodN B R :=
  fun r G hG hr h1 h2 h3 hB => h G (hR r G hG hr h1 h2 h3 hB)

/-- Goodness for `NGoal` gives goodness for `NGoal2`. -/
theorem fgoodN_up {R : List (ℕ × ℕ)} (hR : FGoodN NGoal R) : FGoodN NGoal2 R :=
  fgoodN_goal_mono ngoal_le2 hR

theorem nbimgN_goal2 (G : Fin 11 → Pt) (h : InNB NBimgN (envG G)) : NGoal2 G := Or.inl (nbimgN_goal G h)

/-- `NBimgN` with the coordinates of centers 5 and 10 exchanged. -/
def NBimgS : List (ℕ × ℕ) := [(1573309285458876826, 2495646489144354406), (2889815099254086042, 3812152302939563622), (2540615978708474266, 3462953182393951846), (8762203435012037018, 9684540638697514598), (1573309285458876826, 2495646489144354406), (14634591770769987994, 15556928974455465574), (11339411566137809306, 12261748769823286886), (2492843968008133018, 3415181171693610598), (8762203435012037018, 9684540638697514598), (8762203435012037018, 9684540638697514598), (6184995303886264730, 7107332507571742310), (15031562902015941018, 15953900105701418598), (15951097584565197210, 16873434788250674790), (2889815099254086042, 3812152302939563622), (14983790891315599770, 15906128095001077350), (8762203435012037018, 9684540638697514598), (15951097584565197210, 16873434788250674790), (14634591770769987994, 15556928974455465574), (6184995303886264730, 7107332507571742310), (2492843968008133018, 3415181171693610598), (11339411566137809306, 12261748769823286886), (15031562902015941018, 15953900105701418598)]

/-- The coordinate index map of `sw510`. -/
def tau (i : ℕ) : ℕ := if i = 10 then 20 else if i = 11 then 21 else if i = 20 then 10 else if i = 21 then 11 else i

theorem gN_S (i : ℕ) : gN NBimgN i = gN NBimgS (tau i) := by
  rcases lt_or_ge i 22 with h | h
  · interval_cases i <;> rfl
  · have e : tau i = i := by unfold tau; split_ifs <;> omega
    rw [e]
    unfold gN
    rw [List.getD_eq_default _ _ (by simp [NBimgN]; omega), List.getD_eq_default _ _ (by simp [NBimgS]; omega)]

theorem envG_S (G : Fin 11 → Pt) (i : ℕ) : envG (fun j => G (sw510 j)) i = envG G (tau i) := by
  rcases lt_or_ge i 22 with h | h
  · interval_cases i <;> rfl
  · have e : tau i = i := by unfold tau; split_ifs <;> omega
    rw [e]
    unfold envG
    rw [List.getD_eq_default _ _ (by simp; omega), List.getD_eq_default _ _ (by simp; omega)]

theorem nbimgS_goal2 (G : Fin 11 → Pt) (h : InNB NBimgS (envG G)) : NGoal2 G := by
  refine Or.inr (nbimgN_goal _ ?_)
  intro i
  rw [gN_S i, envG_S G i]
  exact h (tau i)

/-- Every box inside `NBimgS` is good for `NGoal2` (the register of the relabeled acceptance box). -/
theorem nbimgS_good : FGoodN NGoal2 NBimgS := fun _ G _ _ _ _ _ hB => nbimgS_goal2 G hB

/-- A covering relabeled by an involution is a covering. -/
theorem cover_comp {F : Fin 11 → Pt} {r : ℝ} (h : Cover Q F r) (σ : Fin 11 → Fin 11) (hσ : ∀ i, σ (σ i) = i) :
    Cover Q (fun i => F (σ i)) r :=
  ⟨h.1, fun x hx => by
    obtain ⟨i, hi⟩ := h.2 x hx
    exact ⟨σ i, by simpa [hσ] using hi⟩⟩

/-- **(L) from a good root box for `NGoal2`.** -/
theorem L_of_goodN2 (B : List (ℕ × ℕ)) (hroot : rootOKN B = true) (hB : FGoodN NGoal2 B) : LowerBound := by
  intro F r hc
  by_contra hlt0
  have hlt : r < R11 := not_le.mp hlt0
  have hr0 : 0 ≤ r := hc.1
  have hR := R11_bracket.2
  have hr : 4 * r ^ 2 < 1 / 4 := by nlinarith
  obtain ⟨G, hG⟩ := label F r hr hc
  obtain ⟨G', hG', h1, h2, h3⟩ := normalizeO r G hG
  have hr2 := sq_lt_THq hG'.nonneg hlt
  have hg := hB r G' hG' hr2 h1 h2 h3 (rootOKN_sound B hroot hG' (by rw [THq_eq]; exact hr2) h1 h2)
  have hcov : Cover Q (fun i => reflX (G' (pX i))) r := (lcover_reflX r G' hG').cover
  have hrt : rt ≤ r ^ 2 := by
    rcases hg with h | h
    · exact NFW _ h r hcov
    · have hc2 := cover_comp hcov (fun i => pX (sw510 (pX i))) (by decide)
      have e : (fun i => reflX (G' (pX (pX (sw510 (pX i)))))) =
          (fun i => reflX ((fun j => G' (sw510 j)) (pX i))) := by
        funext i
        rw [pX_inv]
      exact NFW _ h r (e ▸ hc2)
  have hle : R11 ≤ r := by
    have e : R11 = Real.sqrt rt := rfl
    rw [e, ← Real.sqrt_sq hr0]
    exact Real.sqrt_le_sqrt hrt
  linarith

/-- (L) gives (FFO): there is no covering at `r < R11`. -/
theorem FFO_of_L (hL : LowerBound) : FarFieldO :=
  fun r G hG hr _ _ _ => absurd (hL G r hG.cover) (not_le.mpr hr)

/-- **Main theorem from a good scaled root box for `NGoal2`** (as `main_of_goodN`). -/
theorem main_of_goodN2 (B : List (ℕ × ℕ)) (hroot : rootOKN B = true) (hB : FGoodN NGoal2 B) :
    (rho 11 Q = R11 ∧ IsLeast {r : ℝ | ∃ F : Fin 11 → Pt, Cover Q F r} R11 ∧
      ∀ V : Finset Pt, (∀ v ∈ V, v ∈ Q) → rho 11 (V : Set Pt) < rho 11 Q) ∧ FarFieldW :=
  ⟨main_of_FFW (FFW_of_L (L_of_goodN2 B hroot hB)), FFW_of_L (L_of_goodN2 B hroot hB)⟩

end P11

end
