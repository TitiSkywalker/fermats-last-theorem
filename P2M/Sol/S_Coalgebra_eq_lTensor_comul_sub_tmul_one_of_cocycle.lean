import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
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
import Mathlib.NumberTheory.Padics.Complex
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Coalgebra_eq_lTensor_comul_sub_tmul_one_of_cocycle

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option linter.unusedSectionVars false

open scoped TensorProduct

namespace COFREEH1

variable {R : Type*} [CommRing R] {C : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
  {N : Type*} [AddCommGroup N] [Module R N]

noncomputable def M' : (N ⊗[R] C) ⊗[R] C →ₗ[R] N ⊗[R] C :=
  _root_.TensorProduct.map (_root_.TensorProduct.rid R N ∘ₗ LinearMap.lTensor N Coalgebra.counit) LinearMap.id

theorem M'_tmul (x : N ⊗[R] C) (c : C) :
    M' (R := R) (x ⊗ₜ[R] c) = (_root_.TensorProduct.rid R N (LinearMap.lTensor N Coalgebra.counit x)) ⊗ₜ[R] c := rfl

theorem M'_tmul_tmul (n : N) (c c' : C) :
    M' (R := R) ((n ⊗ₜ[R] c) ⊗ₜ[R] c') = (Coalgebra.counit (R := R) c • n) ⊗ₜ[R] c' := by
  rw [M'_tmul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul]

noncomputable def Phi : ((N ⊗[R] C) ⊗[R] C) ⊗[R] C →ₗ[R] (N ⊗[R] C) ⊗[R] C :=
  LinearMap.rTensor C (M' (R := R) (C := C) (N := N))

theorem Phi_tmul (y : (N ⊗[R] C) ⊗[R] C) (c : C) : Phi (R := R) (y ⊗ₜ[R] c) = M' y ⊗ₜ[R] c := rfl

theorem Phi_A (e : (N ⊗[R] C) ⊗[R] C) :
    Phi ((_root_.TensorProduct.assoc R (N ⊗[R] C) C C).symm (LinearMap.lTensor (N ⊗[R] C) Coalgebra.comul e)) =
      (_root_.TensorProduct.assoc R N C C).symm (LinearMap.lTensor N Coalgebra.comul (M' e)) := by
  induction e using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x c' =>
    rw [LinearMap.lTensor_tmul, M'_tmul, LinearMap.lTensor_tmul]
    generalize Coalgebra.comul (R := R) c' = w
    induction w using TensorProduct.induction_on with
    | zero => simp only [TensorProduct.tmul_zero, map_zero]
    | tmul u v =>
      rw [TensorProduct.assoc_symm_tmul, TensorProduct.assoc_symm_tmul, Phi_tmul, M'_tmul]
    | add w₁ w₂ h₁ h₂ => rw [TensorProduct.tmul_add, TensorProduct.tmul_add, map_add, map_add, map_add, h₁, h₂]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem Phi_B (e : (N ⊗[R] C) ⊗[R] C) :
    Phi (_root_.TensorProduct.map (_root_.TensorProduct.assoc R N C C).symm.toLinearMap LinearMap.id
      (LinearMap.rTensor C (LinearMap.lTensor N Coalgebra.comul) e)) = e := by
  classical
  induction e using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x c' =>
    rw [LinearMap.rTensor_tmul, TensorProduct.map_tmul, LinearMap.id_apply, Phi_tmul]
    congr 1
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul n c =>
      rw [LinearMap.lTensor_tmul]
      let 𝓡 := Coalgebra.Repr.arbitrary R c
      conv_lhs => rw [← 𝓡.eq]
      rw [TensorProduct.tmul_sum, map_sum, map_sum]
      simp only [LinearEquiv.coe_coe, TensorProduct.assoc_symm_tmul, M'_tmul_tmul]
      rw [show (∑ x ∈ 𝓡.index, (Coalgebra.counit (R := R) (𝓡.left x) • n) ⊗ₜ[R] 𝓡.right x) =
          ∑ x ∈ 𝓡.index, n ⊗ₜ[R] (Coalgebra.counit (R := R) (𝓡.left x) • 𝓡.right x) from
          Finset.sum_congr rfl fun i _ => by rw [TensorProduct.smul_tmul, TensorProduct.tmul_smul],
        ← TensorProduct.tmul_sum, Coalgebra.sum_counit_smul 𝓡]
    | add x y hx hy => simp only [map_add, hx, hy]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem Phi_tmul_c (e : (N ⊗[R] C) ⊗[R] C) (c₀ : C) : Phi (R := R) (e ⊗ₜ[R] c₀) = M' e ⊗ₜ[R] c₀ := rfl

end COFREEH1

namespace COFREEH1

variable {R : Type} [CommRing R] {L : Type} [CommRing L] [Bialgebra R L] {N : Type} [AddCommGroup N] [Module R N]

theorem Phi_B' (e : (N ⊗[R] L) ⊗[R] L) :
    Phi (((_root_.TensorProduct.assoc R N L L).symm.toLinearMap.rTensor L)
      (((Coalgebra.comul (R := R) (A := L)).lTensor N).rTensor L e)) = e :=
  Phi_B e

theorem m_eq (e : (N ⊗[R] L) ⊗[R] L) :
    ((_root_.TensorProduct.rid R N).toLinearMap.rTensor L (((Coalgebra.counit (R := R) (A := L)).lTensor N).rTensor L e)) =
      M' e := by
  rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp]
  rfl

end COFREEH1

open COFREEH1 in
theorem solution
    {R : Type} [CommRing R] {L : Type} [CommRing L] [Bialgebra R L]
    {N : Type} [AddCommGroup N] [Module R N]
    (e : (N ⊗[R] L) ⊗[R] L)
    (he : (_root_.TensorProduct.assoc R (N ⊗[R] L) L L).symm ((Coalgebra.comul (R := R) (A := L)).lTensor (N ⊗[R] L) e) =
      ((_root_.TensorProduct.assoc R N L L).symm.toLinearMap.rTensor L)
          (((Coalgebra.comul (R := R) (A := L)).lTensor N).rTensor L e) +
        e ⊗ₜ[R] (1 : L)) :
    e = (_root_.TensorProduct.assoc R N L L).symm
          ((Coalgebra.comul (R := R) (A := L)).lTensor N
            ((_root_.TensorProduct.rid R N).toLinearMap.rTensor L
              (((Coalgebra.counit (R := R) (A := L)).lTensor N).rTensor L e))) -
        ((_root_.TensorProduct.rid R N).toLinearMap.rTensor L
              (((Coalgebra.counit (R := R) (A := L)).lTensor N).rTensor L e)) ⊗ₜ[R] (1 : L) := by
  rw [COFREEH1.m_eq]
  have h := congrArg (COFREEH1.Phi (R := R) (C := L) (N := N)) he
  rw [map_add, COFREEH1.Phi_A, COFREEH1.Phi_B', COFREEH1.Phi_tmul_c] at h
  exact eq_sub_of_add_eq h.symm

end S_Coalgebra_eq_lTensor_comul_sub_tmul_one_of_cocycle
end P2MW

-- merged from Theorems/Thm_Coalgebra_eq_lTensor_comul_sub_tmul_one_of_cocycle.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Coalgebra.eq_lTensor_comul_sub_tmul_one_of_cocycle
    {R : Type} [CommRing R] {L : Type} [CommRing L] [Bialgebra R L]
    {N : Type} [AddCommGroup N] [Module R N]
    (e : (N ⊗[R] L) ⊗[R] L)
    (he : (_root_.TensorProduct.assoc R (N ⊗[R] L) L L).symm ((Coalgebra.comul (R := R) (A := L)).lTensor (N ⊗[R] L) e) =
      ((_root_.TensorProduct.assoc R N L L).symm.toLinearMap.rTensor L)
          (((Coalgebra.comul (R := R) (A := L)).lTensor N).rTensor L e) +
        e ⊗ₜ[R] (1 : L)) :
    e = (_root_.TensorProduct.assoc R N L L).symm
          ((Coalgebra.comul (R := R) (A := L)).lTensor N
            ((_root_.TensorProduct.rid R N).toLinearMap.rTensor L
              (((Coalgebra.counit (R := R) (A := L)).lTensor N).rTensor L e))) -
        ((_root_.TensorProduct.rid R N).toLinearMap.rTensor L
              (((Coalgebra.counit (R := R) (A := L)).lTensor N).rTensor L e)) ⊗ₜ[R] (1 : L) := by p2m_exact_reverting @_root_.P2MW.S_Coalgebra_eq_lTensor_comul_sub_tmul_one_of_cocycle.solution

end
