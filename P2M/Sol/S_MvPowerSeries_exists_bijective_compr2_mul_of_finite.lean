import P2M.Sol.S_MvPowerSeries_quotient_mk_det_mem_of_ne_bot
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.LinearAlgebra.Dual.Lemmas
import P2M.Util
import Mathlib.RingTheory.Ideal.Cotangent
import Mathlib.RingTheory.Length
import Mathlib.RingTheory.DiscreteValuationRing.Basic
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.AdicCompletion.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Defs
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank

namespace P2MW.S_MvPowerSeries_exists_bijective_compr2_mul_of_finite

universe u

theorem solution {k : Type u} [Field k] {n : ℕ}
    (g : Matrix (Fin n) (Fin n) (MvPowerSeries (Fin n) k)) (f : Fin n → MvPowerSeries (Fin n) k)
    (hf : ∀ i, f i = ∑ j, g i j * MvPowerSeries.X j)
    [Module.Finite k (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f))] :
    ∃ l : (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f)) →ₗ[k] k,
      Function.Bijective ((LinearMap.mul k (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f))).compr₂ l) := by
  obtain ⟨hs0, hsJ⟩ := MvPowerSeries.quotient_mk_det_mem_of_ne_bot g f hf
  obtain ⟨l, hl⟩ := Module.Projective.exists_dual_ne_zero k hs0
  refine ⟨l, ?_⟩
  have hinj : Function.Injective
      ((LinearMap.mul k (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f))).compr₂ l) := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    by_contra ha0
    have hne : Ideal.span {a} ≠ ⊥ := by
      rwa [Ne, Ideal.span_singleton_eq_bot]
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp (hsJ _ hne)
    apply hl
    have h := LinearMap.congr_fun ha b
    rw [LinearMap.compr₂_apply, LinearMap.mul_apply', LinearMap.zero_apply, mul_comm, hb] at h
    exact h
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq).symm).mp hinj⟩

end S_MvPowerSeries_exists_bijective_compr2_mul_of_finite
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_exists_bijective_compr2_mul_of_finite.lean
section
universe u v w x

theorem MvPowerSeries.exists_bijective_compr2_mul_of_finite {k : Type u} [Field k] {n : ℕ}
    (g : Matrix (Fin n) (Fin n) (MvPowerSeries (Fin n) k)) (f : Fin n → MvPowerSeries (Fin n) k)
    (hf : ∀ i, f i = ∑ j, g i j * MvPowerSeries.X j)
    [Module.Finite k (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f))] :
    ∃ l : (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f)) →ₗ[k] k,
      Function.Bijective ((LinearMap.mul k (MvPowerSeries (Fin n) k ⧸ Ideal.span (Set.range f))).compr₂ l) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_bijective_compr2_mul_of_finite.solution

end
