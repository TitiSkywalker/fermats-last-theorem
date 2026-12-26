module
public import Mathlib
public import Definitions.Def_ModularCurve_EMD
public import Definitions.Def_AlgebraicCurve_RatFuncPlaces
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_place_eq_of_induces

set_option autoImplicit false

open ModularCurve AlgebraicCurve

namespace S12Q

variable (N : ℕ) [NeZero N]

theorem mem_iff_ord_nonneg (w : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N))
    {x : ↥(modularFunctionFieldBar N)} (hx : x ≠ 0) :
    x ∈ w.toValuationSubring ↔ 0 ≤ w.ord x := by
  rw [Place.mem_iff_adicValuation_le_one, Place.ord, neg_nonneg,
    WithZero.log_le_iff_le_exp (w.adicValuation_ne_zero hx), WithZero.exp_zero]

theorem induces_unique
    {ψ : ↥(modularFunctionFieldBar N) →ₐ[AlgebraicClosure ℚ] HahnSeries ℚ (AlgebraicClosure ℚ)}
    {w w' : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N)}
    (hw : Induces ψ w) (hw' : Induces ψ w') : w = w' := by
  obtain ⟨g, hg, h⟩ := hw
  obtain ⟨g', hg', h'⟩ := hw'
  have key : ∀ x, 0 ≤ w.ord x ↔ 0 ≤ w'.ord x := by
    intro x
    have hx := h x
    rw [← h' x] at hx
    constructor
    · intro h0
      have : 0 ≤ (w'.ord x : ℚ) * g' := by rw [← hx]; positivity
      exact_mod_cast nonneg_of_mul_nonneg_left this hg'
    · intro h0
      have : 0 ≤ (w.ord x : ℚ) * g := by rw [hx]; positivity
      exact_mod_cast nonneg_of_mul_nonneg_left this hg
  apply Place.ext
  ext x
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  · rw [mem_iff_ord_nonneg N w hx, mem_iff_ord_nonneg N w' hx, key]

end S12Q

theorem solution {N : ℕ} [NeZero N]
    {ψ : ↥(modularFunctionFieldBar N) →ₐ[AlgebraicClosure ℚ] HahnSeries ℚ (AlgebraicClosure ℚ)}
    {w w' : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N)}
    (h : Induces ψ w) (h' : Induces ψ w') : w = w' := by
  exact S12Q.induces_unique N h h'
