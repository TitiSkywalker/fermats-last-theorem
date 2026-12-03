import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.FinPartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Submodule_finrank_baseChange_eq_finrank_of_isCompl_of_eq_span_image

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {S : Type} [CommRing S] {K : Type} [Field K] [Algebra S K]
    (L₀ L₁ : Submodule S (Fin 2 → S)) (hL : IsCompl L₀ L₁)
    (M₀ M₁ : Submodule K (Fin 2 → K)) (hM : IsCompl M₀ M₁)
    (h₀ : M₀ = Submodule.span K ((fun v : Fin 2 → S => ⇑(algebraMap S K) ∘ v) '' (L₀ : Set (Fin 2 → S))))
    (h₁ : M₁ = Submodule.span K ((fun v : Fin 2 → S => ⇑(algebraMap S K) ∘ v) '' (L₁ : Set (Fin 2 → S)))) :
    Module.finrank K (K ⊗[S] ↥L₀) = Module.finrank K ↥M₀ ∧ Module.finrank K (K ⊗[S] ↥L₁) = Module.finrank K ↥M₁ := by
  classical

  have hfin : ∀ (P Q : Submodule S (Fin 2 → S)), IsCompl P Q → Module.Finite S ↥P := by
    intro P Q h
    exact Module.Finite.of_surjective
      ((LinearMap.fst S ↥P ↥Q).comp (Submodule.prodEquivOfIsCompl P Q h).symm.toLinearMap)
      (Prod.fst_surjective.comp (Submodule.prodEquivOfIsCompl P Q h).symm.surjective)
  haveI := hfin L₀ L₁ hL
  haveI := hfin L₁ L₀ hL.symm
  haveI : Module.Free K (K ⊗[S] ↥L₀) := Module.Free.of_divisionRing K _
  haveI : Module.Free K (K ⊗[S] ↥L₁) := Module.Free.of_divisionRing K _
  haveI : Module.Finite K (K ⊗[S] ↥L₀) := inferInstance
  haveI : Module.Finite K (K ⊗[S] ↥L₁) := inferInstance

  let φ : ∀ P : Submodule S (Fin 2 → S), K ⊗[S] ↥P →ₗ[K] (Fin 2 → K) := fun P =>
    (TensorProduct.piScalarRight S K K (Fin 2)).toLinearMap ∘ₗ (P.subtype.baseChange K)
  have hle : ∀ (P : Submodule S (Fin 2 → S)) [Module.Finite S ↥P] (M : Submodule K (Fin 2 → K)),
      M = Submodule.span K ((fun v : Fin 2 → S => ⇑(algebraMap S K) ∘ v) '' (P : Set (Fin 2 → S))) →
      Module.finrank K ↥M ≤ Module.finrank K (K ⊗[S] ↥P) := by
    intro P _ M hMP
    have hMle : M ≤ LinearMap.range (φ P) := by
      rw [hMP, Submodule.span_le]
      rintro _ ⟨v, hv, rfl⟩
      refine ⟨(1 : K) ⊗ₜ[S] ⟨v, hv⟩, ?_⟩
      show TensorProduct.piScalarRight S K K (Fin 2) (P.subtype.baseChange K ((1 : K) ⊗ₜ[S] ⟨v, hv⟩)) = _
      rw [LinearMap.baseChange_tmul, Submodule.subtype_apply, TensorProduct.piScalarRight_apply,
        TensorProduct.piScalarRightHom_tmul]
      funext j
      show v j • (1 : K) = algebraMap S K (v j)
      rw [Algebra.smul_def, mul_one]
    exact (Submodule.finrank_mono hMle).trans (LinearMap.finrank_range_le (φ P))

  have hsumL : Module.finrank K (K ⊗[S] ↥L₀) + Module.finrank K (K ⊗[S] ↥L₁) = 2 := by
    let e : ((K ⊗[S] ↥L₀) × (K ⊗[S] ↥L₁)) ≃ₗ[K] (Fin 2 → K) :=
      (TensorProduct.prodRight S K K ↥L₀ ↥L₁).symm ≪≫ₗ
        (TensorProduct.AlgebraTensorModule.congr (LinearEquiv.refl K K) (Submodule.prodEquivOfIsCompl L₀ L₁ hL)) ≪≫ₗ
        TensorProduct.piScalarRight S K K (Fin 2)
    rw [← Module.finrank_prod, e.finrank_eq, Module.finrank_fin_fun]
  have hsumM : Module.finrank K ↥M₀ + Module.finrank K ↥M₁ = 2 := by
    rw [← Module.finrank_prod, (Submodule.prodEquivOfIsCompl M₀ M₁ hM).finrank_eq, Module.finrank_fin_fun]
  have h0 := hle L₀ M₀ h₀
  have h1 := hle L₁ M₁ h₁
  omega

end S_Submodule_finrank_baseChange_eq_finrank_of_isCompl_of_eq_span_image
end P2MW

-- merged from Theorems/Thm_Submodule_finrank_baseChange_eq_finrank_of_isCompl_of_eq_span_image.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Submodule.finrank_baseChange_eq_finrank_of_isCompl_of_eq_span_image
    {S : Type} [CommRing S] {K : Type} [Field K] [Algebra S K]
    (L₀ L₁ : Submodule S (Fin 2 → S)) (hL : IsCompl L₀ L₁)
    (M₀ M₁ : Submodule K (Fin 2 → K)) (hM : IsCompl M₀ M₁)
    (h₀ : M₀ = Submodule.span K ((fun v : Fin 2 → S => ⇑(algebraMap S K) ∘ v) '' (L₀ : Set (Fin 2 → S))))
    (h₁ : M₁ = Submodule.span K ((fun v : Fin 2 → S => ⇑(algebraMap S K) ∘ v) '' (L₁ : Set (Fin 2 → S)))) :
    Module.finrank K (K ⊗[S] ↥L₀) = Module.finrank K ↥M₀ ∧ Module.finrank K (K ⊗[S] ↥L₁) = Module.finrank K ↥M₁ := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finrank_baseChange_eq_finrank_of_isCompl_of_eq_span_image.solution

end
