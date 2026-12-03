import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_counit_comp_algEquiv_of_comul_compat

open scoped TensorProduct

theorem solution
    (K : Type*) [CommRing K]
    (B₁ : Type*) [CommRing B₁] [Bialgebra K B₁]
    (B₂ : Type*) [CommRing B₂] [Bialgebra K B₂]
    (φ : B₁ ≃ₐ[K] B₂)
    (hφcomul : ∀ x, Coalgebra.comul (R := K) (φ x) =
        (_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul (R := K) x)) :
    ∀ x, Coalgebra.counit (R := K) (φ x) = Coalgebra.counit (R := K) x := by
  intro x

  let η : B₁ →ₗ[K] K := (Coalgebra.counit (R := K) (A := B₂)).comp φ.toLinearMap
  have hηx : η x = Coalgebra.counit (R := K) (φ x) := rfl
  rw [← hηx]

  have key : ∀ y : B₁,
      (TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) y)) = y := by
    intro y
    apply φ.injective
    have hnat : ∀ z : K ⊗[K] B₁,
        φ ((TensorProduct.lid K B₁) z) = (TensorProduct.lid K B₂) (φ.toLinearMap.lTensor K z) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul r b => simp [TensorProduct.lid_tmul, map_smul]
      | add u v hu hv => simp [map_add, hu, hv]
    rw [hnat]
    have hcomp2 : φ.toLinearMap.lTensor K ∘ₗ η.rTensor B₁
        = (Coalgebra.counit (R := K) (A := B₂)).rTensor B₂
          ∘ₗ _root_.TensorProduct.map φ.toLinearMap φ.toLinearMap := by
      ext a b
      simp [η, TensorProduct.map_tmul, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul]
    rw [show φ.toLinearMap.lTensor K (η.rTensor B₁ (Coalgebra.comul y))
          = (Coalgebra.counit (R := K) (A := B₂)).rTensor B₂
              ((_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul y)) from
        congrFun (congrArg DFunLike.coe hcomp2) _]
    rw [← hφcomul y]
    have hax := Coalgebra.rTensor_counit_comp_comul (R := K) (A := B₂)
    have hax' := congrFun (congrArg DFunLike.coe hax) (φ y)
    simp only [LinearMap.comp_apply] at hax'
    rw [hax']
    simp [TensorProduct.lid_tmul]

  have A' : Coalgebra.counit (R := K)
      ((TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) x)))
      = Coalgebra.counit (R := K) x := by rw [key x]
  have hG_eq : Coalgebra.counit (R := K)
      ((TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) x)))
      = η x := by
    have hnat2 : ∀ z : K ⊗[K] B₁,
        Coalgebra.counit (R := K) ((TensorProduct.lid K B₁) z)
          = (TensorProduct.lid K K) ((Coalgebra.counit (R := K) (A := B₁)).lTensor K z) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul r b => simp [TensorProduct.lid_tmul, map_smul]
      | add u v hu hv => simp [map_add, hu, hv]
    rw [hnat2]
    have hswap : (Coalgebra.counit (R := K) (A := B₁)).lTensor K ∘ₗ η.rTensor B₁
        = η.rTensor K ∘ₗ (Coalgebra.counit (R := K) (A := B₁)).lTensor B₁ := by
      ext a b; simp [LinearMap.lTensor_tmul, LinearMap.rTensor_tmul]
    rw [show (Coalgebra.counit (R := K) (A := B₁)).lTensor K (η.rTensor B₁ (Coalgebra.comul x))
          = η.rTensor K ((Coalgebra.counit (R := K) (A := B₁)).lTensor B₁ (Coalgebra.comul x)) from
        congrFun (congrArg DFunLike.coe hswap) _]
    have hax1 := Coalgebra.lTensor_counit_comp_comul (R := K) (A := B₁)
    have hax1' := congrFun (congrArg DFunLike.coe hax1) x
    simp only [LinearMap.comp_apply] at hax1'
    rw [hax1']
    simp [LinearMap.rTensor_tmul, TensorProduct.lid_tmul]
  rw [← hG_eq]; exact A'

end S_Bialgebra_counit_comp_algEquiv_of_comul_compat
end P2MW

-- merged from Theorems/Thm_Bialgebra_counit_comp_algEquiv_of_comul_compat.lean
section
open scoped TensorProduct in
theorem Bialgebra.counit_comp_algEquiv_of_comul_compat
    (K : Type*) [CommRing K]
    (B₁ : Type*) [CommRing B₁] [Bialgebra K B₁]
    (B₂ : Type*) [CommRing B₂] [Bialgebra K B₂]
    (φ : B₁ ≃ₐ[K] B₂)
    (hφcomul : ∀ x, Coalgebra.comul (R := K) (φ x) =
        (_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul (R := K) x)) :
    ∀ x, Coalgebra.counit (R := K) (φ x) = Coalgebra.counit (R := K) x := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_counit_comp_algEquiv_of_comul_compat.solution

end
