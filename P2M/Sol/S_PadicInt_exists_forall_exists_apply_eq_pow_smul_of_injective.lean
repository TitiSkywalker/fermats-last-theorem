import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Quandle
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Convex.Contractible
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import P2M.Sol.S_PadicInt_addMonoidHom_map_smul_of_free

namespace P2MW.S_PadicInt_exists_forall_exists_apply_eq_pow_smul_of_injective

set_option autoImplicit false

open scoped PadicInt

theorem solution
    (p : ℕ) [Fact p.Prime] {n : ℕ} (f : (Fin n → ℤ_[p]) →+ (Fin n → ℤ_[p])) (hf : Function.Injective f) :
    ∃ N : ℕ, ∀ v : Fin n → ℤ_[p], ∃ w : Fin n → ℤ_[p], f w = (p : ℤ_[p]) ^ N • v := by
  classical

  let fl : (Fin n → ℤ_[p]) →ₗ[ℤ_[p]] (Fin n → ℤ_[p]) :=
    { toFun := f, map_add' := f.map_add, map_smul' := fun c x => PadicInt.addMonoidHom_map_smul_of_free p f c x }
  have hfl : ∀ v, fl v = f v := fun v => rfl
  set M : Matrix (Fin n) (Fin n) ℤ_[p] := LinearMap.toMatrix' fl with hM
  have hMv : ∀ v, M.mulVec v = f v := fun v => by rw [hM, LinearMap.toMatrix'_mulVec]; rfl

  have hdet : M.det ≠ 0 := by
    intro h0
    obtain ⟨v, hv, hv0⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [hMv] at hv0
    exact hv (hf (by rw [hv0, map_zero]))

  refine ⟨(M.det).valuation, fun v => ⟨M.adjugate.mulVec (((PadicInt.unitCoeff hdet)⁻¹ : ℤ_[p]ˣ) • v), ?_⟩⟩
  have hsc : ∀ (c : ℤ_[p]) (u : Fin n → ℤ_[p]), (c • (1 : Matrix (Fin n) (Fin n) ℤ_[p])).mulVec u = c • u := by
    intro c u; ext i
    simp [Matrix.mulVec, dotProduct, Matrix.one_apply, Matrix.smul_apply, Finset.sum_ite_eq]
  rw [← hMv, Matrix.mulVec_mulVec, Matrix.mul_adjugate, hsc, Units.smul_def, smul_smul]
  congr 1
  have hspec := PadicInt.unitCoeff_spec hdet
  nth_rw 1 [hspec]
  rw [mul_assoc, mul_comm ((p : ℤ_[p]) ^ _), ← mul_assoc, Units.mul_inv, one_mul]

end S_PadicInt_exists_forall_exists_apply_eq_pow_smul_of_injective
end P2MW

-- merged from Theorems/Thm_PadicInt_exists_forall_exists_apply_eq_pow_smul_of_injective.lean
section
set_option autoImplicit false

p2m_open "scoped PadicInt~addMonoidHom_map_smul_of_free"

theorem PadicInt.exists_forall_exists_apply_eq_pow_smul_of_injective
    (p : ℕ) [Fact p.Prime] {n : ℕ} (f : (Fin n → ℤ_[p]) →+ (Fin n → ℤ_[p])) (hf : Function.Injective f) :
    ∃ N : ℕ, ∀ v : Fin n → ℤ_[p], ∃ w : Fin n → ℤ_[p], f w = (p : ℤ_[p]) ^ N • v := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_exists_forall_exists_apply_eq_pow_smul_of_injective.solution

end
