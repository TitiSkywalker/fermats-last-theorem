import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_BialgHom_exists_comp_eq_comp_of_surjective_of_ker_le

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

universe u v

theorem solution
    {R : Type u} [CommRing R]
    {H₁ H₂ H₁' H₂' : Type v} [CommRing H₁] [Bialgebra R H₁] [CommRing H₂] [Bialgebra R H₂]
    [CommRing H₁'] [Bialgebra R H₁'] [CommRing H₂'] [Bialgebra R H₂']
    (π₁ : H₁ →ₐc[R] H₁') (π₂ : H₂ →ₐc[R] H₂') (hπ₂ : Function.Surjective π₂)
    (r : H₂ →ₐc[R] H₁) (hker : ∀ x : H₂, π₂ x = 0 → π₁ (r x) = 0) :
    ∃ r' : H₂' →ₐc[R] H₁', r'.comp π₂ = π₁.comp r ∧
      (Function.Surjective π₁ → Function.Surjective r → Function.Surjective r') := by
  classical

  have hker' : RingHom.ker (π₂ : H₂ →+* H₂') ≤ RingHom.ker ((π₁ : H₁ →+* H₁').comp (r : H₂ →+* H₁)) := by
    intro x hx
    rw [RingHom.mem_ker] at hx ⊢
    exact hker x hx
  let f : H₂' →+* H₁' := RingHom.liftOfSurjective (π₂ : H₂ →+* H₂') hπ₂ ⟨(π₁ : H₁ →+* H₁').comp (r : H₂ →+* H₁), hker'⟩
  have hf : ∀ x : H₂, f (π₂ x) = π₁ (r x) := by
    intro x
    exact RingHom.liftOfRightInverse_comp_apply (π₂ : H₂ →+* H₂') _ _ _ x

  let fa : H₂' →ₐ[R] H₁' :=
    { f with
      commutes' := fun c => by
        have h := hf (algebraMap R H₂ c)
        rw [AlgHomClass.commutes π₂, AlgHomClass.commutes r, AlgHomClass.commutes π₁] at h
        exact h }
  have hfa : ∀ x : H₂, fa (π₂ x) = π₁ (r x) := hf

  have hcounit : (Bialgebra.counitAlgHom R H₁').comp fa = Bialgebra.counitAlgHom R H₂' := by
    apply AlgHom.ext
    intro y
    obtain ⟨x, rfl⟩ := hπ₂ y
    change Coalgebra.counit (fa (π₂ x)) = Coalgebra.counit (π₂ x)
    rw [hfa, CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply,
      CoalgHomClass.counit_comp_apply]

  have hcomul : (Algebra.TensorProduct.map fa fa).comp (Bialgebra.comulAlgHom R H₂') =
      (Bialgebra.comulAlgHom R H₁').comp fa := by
    apply AlgHom.ext
    intro y
    obtain ⟨x, rfl⟩ := hπ₂ y
    change Algebra.TensorProduct.map fa fa (Coalgebra.comul (π₂ x)) = Coalgebra.comul (fa (π₂ x))
    rw [hfa, ← CoalgHomClass.map_comp_comul_apply, ← CoalgHomClass.map_comp_comul_apply,
      ← CoalgHomClass.map_comp_comul_apply]

    have key : (Algebra.TensorProduct.map fa fa).toLinearMap ∘ₗ
        TensorProduct.map (π₂ : H₂ →ₗ[R] H₂') (π₂ : H₂ →ₗ[R] H₂') =
        TensorProduct.map (π₁ : H₁ →ₗ[R] H₁') (π₁ : H₁ →ₗ[R] H₁') ∘ₗ
          TensorProduct.map (r : H₂ →ₗ[R] H₁) (r : H₂ →ₗ[R] H₁) := by
      apply TensorProduct.ext'
      intro a b
      simp [hfa]
    exact congrArg (fun g => g (Coalgebra.comul (R := R) x)) key
  refine ⟨BialgHom.ofAlgHom fa hcounit hcomul, ?_, ?_⟩
  · apply BialgHom.coe_algHom_injective
    apply AlgHom.ext
    intro x
    exact hfa x
  · intro hπ₁ hr z
    obtain ⟨y, rfl⟩ := hπ₁ z
    obtain ⟨x, rfl⟩ := hr y
    exact ⟨π₂ x, hfa x⟩

end S_BialgHom_exists_comp_eq_comp_of_surjective_of_ker_le
end P2MW

-- merged from Theorems/Thm_BialgHom_exists_comp_eq_comp_of_surjective_of_ker_le.lean
section
set_option autoImplicit false

universe u v

theorem BialgHom.exists_comp_eq_comp_of_surjective_of_ker_le
    {R : Type u} [CommRing R]
    {H₁ H₂ H₁' H₂' : Type v} [CommRing H₁] [Bialgebra R H₁] [CommRing H₂] [Bialgebra R H₂]
    [CommRing H₁'] [Bialgebra R H₁'] [CommRing H₂'] [Bialgebra R H₂']
    (π₁ : H₁ →ₐc[R] H₁') (π₂ : H₂ →ₐc[R] H₂') (hπ₂ : Function.Surjective π₂)
    (r : H₂ →ₐc[R] H₁) (hker : ∀ x : H₂, π₂ x = 0 → π₁ (r x) = 0) :
    ∃ r' : H₂' →ₐc[R] H₁', r'.comp π₂ = π₁.comp r ∧
      (Function.Surjective π₁ → Function.Surjective r → Function.Surjective r') := by p2m_exact_reverting @_root_.P2MW.S_BialgHom_exists_comp_eq_comp_of_surjective_of_ker_le.solution

end
