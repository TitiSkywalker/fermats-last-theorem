import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import P2M.Sol.S_IsLocalRing_isAdicComplete_of_module_finite
import P2M.Sol.S_HenselianLocalRing_of_isAdicComplete_maximalIdeal
import P2M.Sol.S_HenselianLocalRing_exists_algHom_lift_of_etale
import P2M.Sol.S_Algebra_FormallyUnramified_ext_of_isHausdorff

namespace P2MW.S_Algebra_Etale_exists_algEquiv_residue_eq_of_isLocalRing_of_isAdicComplete

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open IsLocalRing

noncomputable section

namespace EtaleLocalIsoAux

open scoped TensorProduct

section Lift

variable (R : Type u) [CommRing R] [IsLocalRing R]
  (A B : Type u) [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
  [Algebra R A] [Algebra R B] [Algebra.Etale R A]
  [IsLocalHom (algebraMap R A)] [IsLocalHom (algebraMap R B)]

theorem exists_algHom_residue_eq [HenselianLocalRing B]
    (φ₀ : ResidueField A →ₐ[ResidueField R] ResidueField B) :
    ∃ f : A →ₐ[R] B, ∀ a : A, residue B (f a) = φ₀ (residue A a) := by

  let gA : A →ₐ[R] ResidueField B :=
    (φ₀.restrictScalars R).comp (IsScalarTower.toAlgHom R A (ResidueField A))
  have hgA : ∀ a : A, gA a = φ₀ (residue A a) := fun a => rfl

  let φ : B ⊗[R] A →ₐ[B] ResidueField B :=
    Algebra.TensorProduct.lift (Algebra.ofId B (ResidueField B)) gA (fun x y => Commute.all _ _)
  obtain ⟨ψ, hψ⟩ := HenselianLocalRing.exists_algHom_lift_of_etale (B ⊗[R] A) φ
  refine ⟨(ψ.restrictScalars R).comp Algebra.TensorProduct.includeRight, fun a => ?_⟩
  show residue B (ψ (1 ⊗ₜ[R] a)) = _
  have h := hψ (1 ⊗ₜ[R] a)
  rw [ResidueField.algebraMap_eq] at h
  rw [h]
  show Algebra.TensorProduct.lift (Algebra.ofId B (ResidueField B)) gA _ (1 ⊗ₜ[R] a) = _
  rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul, hgA]

end Lift

section Iso

variable (R : Type u) [CommRing R] [IsLocalRing R]
  (A B : Type u) [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
  [Algebra R A] [Algebra R B] [Algebra.Etale R A] [Algebra.Etale R B]
  [IsLocalHom (algebraMap R A)] [IsLocalHom (algebraMap R B)]

theorem algHom_eq_id_of_residue_eq [IsHausdorff (maximalIdeal A) A] (h : A →ₐ[R] A)
    (hh : ∀ a : A, residue A (h a) = residue A a) : h = AlgHom.id R A := by
  apply Algebra.FormallyUnramified.ext_of_isHausdorff R A A (maximalIdeal A)
  ext a
  exact hh a

theorem exists_algEquiv_residue_eq_of_henselian [HenselianLocalRing A] [HenselianLocalRing B]
    [IsHausdorff (maximalIdeal A) A] [IsHausdorff (maximalIdeal B) B]
    (e₀ : ResidueField A ≃ₐ[ResidueField R] ResidueField B) :
    ∃ e : A ≃ₐ[R] B, ∀ a : A, residue B (e a) = e₀ (residue A a) := by
  obtain ⟨f, hf⟩ := exists_algHom_residue_eq R A B (e₀ : ResidueField A →ₐ[ResidueField R] ResidueField B)
  obtain ⟨g, hg⟩ := exists_algHom_residue_eq R B A (e₀.symm : ResidueField B →ₐ[ResidueField R] ResidueField A)
  have hgf : g.comp f = AlgHom.id R A := algHom_eq_id_of_residue_eq R A _ fun a => by
    show residue A (g (f a)) = residue A a
    rw [hg, hf]
    exact e₀.symm_apply_apply _
  have hfg : f.comp g = AlgHom.id R B := algHom_eq_id_of_residue_eq R B _ fun b => by
    show residue B (f (g b)) = residue B b
    rw [hf, hg]
    exact e₀.apply_symm_apply _
  exact ⟨AlgEquiv.ofAlgHom f g hfg hgf, hf⟩

end Iso

end EtaleLocalIsoAux

end

open EtaleLocalIsoAux IsLocalRing in
theorem solution
    (R : Type u) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [IsAdicComplete (maximalIdeal R) R]
    (A B : Type u) [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    [Algebra R A] [Algebra R B] [Module.Finite R A] [Module.Finite R B]
    [Algebra.Etale R A] [Algebra.Etale R B]
    [IsLocalHom (algebraMap R A)] [IsLocalHom (algebraMap R B)]
    (e₀ : ResidueField A ≃ₐ[ResidueField R] ResidueField B) :
    ∃ e : A ≃ₐ[R] B, ∀ a : A, residue B (e a) = e₀ (residue A a) := by
  haveI : IsAdicComplete (maximalIdeal A) A := IsLocalRing.isAdicComplete_of_module_finite (𝒪 := R)
  haveI : IsAdicComplete (maximalIdeal B) B := IsLocalRing.isAdicComplete_of_module_finite (𝒪 := R)
  haveI : HenselianLocalRing A := HenselianLocalRing.of_isAdicComplete_maximalIdeal A
  haveI : HenselianLocalRing B := HenselianLocalRing.of_isAdicComplete_maximalIdeal B
  exact exists_algEquiv_residue_eq_of_henselian R A B e₀

end S_Algebra_Etale_exists_algEquiv_residue_eq_of_isLocalRing_of_isAdicComplete
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_exists_algEquiv_residue_eq_of_isLocalRing_of_isAdicComplete.lean
section
set_option autoImplicit false

universe u

p2m_open "IsLocalRing~isAdicComplete_of_module_finite"

theorem Algebra.Etale.exists_algEquiv_residue_eq_of_isLocalRing_of_isAdicComplete
    (R : Type u) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [IsAdicComplete (maximalIdeal R) R]
    (A B : Type u) [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    [Algebra R A] [Algebra R B] [Module.Finite R A] [Module.Finite R B]
    [Algebra.Etale R A] [Algebra.Etale R B]
    [IsLocalHom (algebraMap R A)] [IsLocalHom (algebraMap R B)]
    (e₀ : ResidueField A ≃ₐ[ResidueField R] ResidueField B) :
    ∃ e : A ≃ₐ[R] B, ∀ a : A, residue B (e a) = e₀ (residue A a) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_exists_algEquiv_residue_eq_of_isLocalRing_of_isAdicComplete.solution

end
