import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Coalgebra.GroupLike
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
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_bijective_convMul_comp_includeRight_baseChange

set_option autoImplicit false

open scoped TensorProduct

open Algebra.TensorProduct WithConv Coalgebra

namespace AlgHom p2m_export "AlgHom" "ext convOne_apply restrictScalars liftEquiv comp coe_restrictScalars' coe_comp comp_apply convMul_apply" end AlgHom
p2m_open_scoped "AlgHom" in

theorem AlgHom.convMul_apply_of_repr {R : Type*} [CommRing R] {C : Type*} [Ring C] [Bialgebra R C]
    {S : Type*} [CommRing S] [Algebra R S] {a : C} {ι𝓡 : Type*} (𝓡 : Coalgebra.Repr R a ι𝓡)
    (f g : WithConv (C →ₐ[R] S)) :
    (f * g) a = ∑ i ∈ 𝓡.index, f (𝓡.left i) * g (𝓡.right i) := by
  rw [AlgHom.convMul_apply, ← 𝓡.eq, map_sum]
  simp [Algebra.TensorProduct.lift_tmul]

theorem solution
    (A : Type*) [CommRing A] (B : Type*) [CommRing B] [Algebra A B]
    (H : Type*) [Ring H] [Bialgebra A H]
    (T : Type*) [CommRing T] [Algebra A T] [Algebra B T] [IsScalarTower A B T] :
    Function.Bijective (fun f : WithConv (B ⊗[A] H →ₐ[B] T) =>
        WithConv.toConv ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) ∧
      (∀ f g : WithConv (B ⊗[A] H →ₐ[B] T),
        WithConv.toConv (((f * g).ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)
          = WithConv.toConv ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight) *
            WithConv.toConv ((g.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) ∧
      WithConv.toConv (((1 : WithConv (B ⊗[A] H →ₐ[B] T)).ofConv.restrictScalars A).comp
          Algebra.TensorProduct.includeRight) = (1 : WithConv (H →ₐ[A] T)) ∧
      ∀ (T' : Type*) [CommRing T'] [Algebra A T'] [Algebra B T'] [IsScalarTower A B T']
        (u : T →ₐ[B] T') (f : WithConv (B ⊗[A] H →ₐ[B] T)),
        WithConv.toConv (((u.comp f.ofConv).restrictScalars A).comp Algebra.TensorProduct.includeRight)
          = WithConv.toConv ((u.restrictScalars A).comp
              ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro f g h
    exact WithConv.ext ((AlgHom.liftEquiv A B H T).symm.injective (WithConv.toConv_injective h))
  · intro h
    exact ⟨WithConv.toConv (AlgHom.liftEquiv A B H T h.ofConv),
      congrArg WithConv.toConv ((AlgHom.liftEquiv A B H T).symm_apply_apply h.ofConv)⟩
  · intro f g
    apply WithConv.ext
    apply AlgHom.ext
    intro c
    let 𝓡 := Coalgebra.Repr.arbitrary A c
    let 𝓡' : Coalgebra.Repr B ((1 : B) ⊗ₜ[A] c) _ :=
      { index := 𝓡.index
        left := fun i => (1 : B) ⊗ₜ[A] 𝓡.left i
        right := fun i => (1 : B) ⊗ₜ[A] 𝓡.right i
        eq := by
          rw [TensorProduct.comul_tmul, CommSemiring.comul_apply, ← 𝓡.eq]
          simp [TensorProduct.tmul_sum, map_sum] }
    have lhs := AlgHom.convMul_apply_of_repr 𝓡' f g
    have rhs := AlgHom.convMul_apply_of_repr 𝓡 (WithConv.toConv ((f.ofConv.restrictScalars A).comp includeRight))
      (WithConv.toConv ((g.ofConv.restrictScalars A).comp includeRight))
    simp only [AlgHom.coe_comp, AlgHom.coe_restrictScalars', Function.comp_apply,
      Algebra.TensorProduct.includeRight_apply] at rhs ⊢
    rw [rhs]
    exact lhs
  · apply WithConv.ext
    apply AlgHom.ext
    intro c
    simp [AlgHom.convOne_apply, Algebra.algebraMap_eq_smul_one]
  · intro T' _ _ _ _ u f
    rfl

end S_Bialgebra_bijective_convMul_comp_includeRight_baseChange
end P2MW

-- merged from Theorems/Thm_Bialgebra_bijective_convMul_comp_includeRight_baseChange.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Bialgebra.bijective_convMul_comp_includeRight_baseChange
    (A : Type*) [CommRing A] (B : Type*) [CommRing B] [Algebra A B]
    (H : Type*) [Ring H] [Bialgebra A H]
    (T : Type*) [CommRing T] [Algebra A T] [Algebra B T] [IsScalarTower A B T] :
    Function.Bijective (fun f : WithConv (B ⊗[A] H →ₐ[B] T) =>
        WithConv.toConv ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) ∧
      (∀ f g : WithConv (B ⊗[A] H →ₐ[B] T),
        WithConv.toConv (((f * g).ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)
          = WithConv.toConv ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight) *
            WithConv.toConv ((g.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) ∧
      WithConv.toConv (((1 : WithConv (B ⊗[A] H →ₐ[B] T)).ofConv.restrictScalars A).comp
          Algebra.TensorProduct.includeRight) = (1 : WithConv (H →ₐ[A] T)) ∧
      ∀ (T' : Type*) [CommRing T'] [Algebra A T'] [Algebra B T'] [IsScalarTower A B T']
        (u : T →ₐ[B] T') (f : WithConv (B ⊗[A] H →ₐ[B] T)),
        WithConv.toConv (((u.comp f.ofConv).restrictScalars A).comp Algebra.TensorProduct.includeRight)
          = WithConv.toConv ((u.restrictScalars A).comp
              ((f.ofConv.restrictScalars A).comp Algebra.TensorProduct.includeRight)) := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_bijective_convMul_comp_includeRight_baseChange.solution

end
