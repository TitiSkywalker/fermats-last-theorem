import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.Category.Ring.Basic
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.Algebra.Torsor.Defs
import Mathlib.RingTheory.Ideal.Over
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.RingTheory.Nakayama
import Mathlib.RingTheory.QuotSMulTop
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.ContinuousFunctionalCalculus
import Lean.Elab.Declaration
import Mathlib.Algebra.Category.Grp.Preadditive
import Mathlib.Algebra.Category.ModuleCat.Semi
import Mathlib.Algebra.EuclideanDomain.Defs
import Mathlib.Algebra.Module.ZMod
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.GroupTheory.Torsion
import Mathlib.LinearAlgebra.TensorProduct.Quotient
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.RingTheory.Coprime.Ideal
import Mathlib.RingTheory.Finiteness.Nakayama
import Mathlib.RingTheory.Ideal.Pointwise
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Defs
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Spectrum.Maximal.Defs
import Mathlib.Tactic.Continuity.Init
import P2M.Util

namespace P2MW.S_QuotSMulTop_span_eq_top_of_span_quotientMk_eq_top

open scoped Pointwise

theorem solution {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] [IsLocalRing R] [Module.Finite R M] (x : R) (hx : x ∈ IsLocalRing.maximalIdeal R) {ι : Type*} (m : ι → M) (hspan : Submodule.span (R ⧸ Ideal.span {x}) (Set.range fun i => (Submodule.Quotient.mk (m i) : QuotSMulTop x M)) = ⊤) :
    Submodule.span R (Set.range m) = ⊤ := by
  have h1 : Submodule.span R
      (Set.range fun i => (Submodule.Quotient.mk (m i) : QuotSMulTop x M)) = ⊤ := by
    rw [← Submodule.restrictScalars_span R (R ⧸ Ideal.span {x}) Ideal.Quotient.mk_surjective,
      hspan, Submodule.restrictScalars_top]
  have h2 : (Submodule.span R (Set.range m)).map
      (Submodule.mkQ (x • ⊤ : Submodule R M)) = ⊤ := by
    rw [Submodule.map_span, ← Set.range_comp]
    exact h1
  rw [Submodule.map_mkQ_eq_top] at h2
  have hjac : Ideal.span {x} ≤ Ideal.jacobson ⊥ :=
    le_trans (Ideal.span_le.mpr (Set.singleton_subset_iff.mpr hx))
      (IsLocalRing.maximalIdeal_le_jacobson ⊥)
  refine top_le_iff.mp (Submodule.le_of_le_smul_of_le_jacobson_bot Module.Finite.fg_top hjac ?_)
  rw [Submodule.ideal_span_singleton_smul, sup_comm, h2]

end S_QuotSMulTop_span_eq_top_of_span_quotientMk_eq_top
end P2MW

-- merged from Theorems/Thm_QuotSMulTop_span_eq_top_of_span_quotientMk_eq_top.lean
section
open scoped Pointwise
theorem QuotSMulTop.span_eq_top_of_span_quotientMk_eq_top {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] [IsLocalRing R] [Module.Finite R M] (x : R) (hx : x ∈ IsLocalRing.maximalIdeal R) {ι : Type*} (m : ι → M) (hspan : Submodule.span (R ⧸ Ideal.span {x}) (Set.range fun i => (Submodule.Quotient.mk (m i) : QuotSMulTop x M)) = ⊤) :
    Submodule.span R (Set.range m) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_QuotSMulTop_span_eq_top_of_span_quotientMk_eq_top.solution

end
