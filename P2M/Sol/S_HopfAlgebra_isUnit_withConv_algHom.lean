import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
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
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Monoidal.Comon_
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_isUnit_withConv_algHom

p2m_open "Coalgebra HopfAlgebra P2MW.S_HopfAlgebra_isUnit_withConv_algHom.HopfAlgebra"
p2m_open_scoped "TensorProduct Coalgebra.TensorProduct"

namespace HopfAlgebra
p2m_export "HopfAlgebra" "sum_mul_antipode_eq_algebraMap_counit antipode_one antipode_mul sum_antipode_mul_eq_algebraMap_counit"
p2m_open "HopfAlgebra"

section
variable {R : Type*} [CommSemiring R] {A : Type*} [CommSemiring A] [HopfAlgebra R A]

private noncomputable def antipodeAlgHom' : A →ₐ[R] A where
  toFun := antipode R
  map_one' := antipode_one
  map_mul' a b := by rw [antipode_mul]; exact mul_comm _ _
  map_zero' := map_zero _
  map_add' := map_add _
  commutes' r := by rw [Algebra.algebraMap_eq_smul_one, map_smul, antipode_one]

@[scoped simp] private lemma antipodeAlgHom'_apply (a : A) :
    antipodeAlgHom' (R := R) a = antipode R a := rfl

variable {L : Type*} [CommSemiring L] [Algebra R L]

private theorem convMul_comp_antipode_right (φ : A →ₐ[R] L) :
    WithConv.toConv φ * WithConv.toConv (φ.comp antipodeAlgHom') = 1 := by
  refine WithConv.ext (AlgHom.ext fun a => ?_)
  simp only [AlgHom.convMul_def, AlgHom.convOne_def, WithConv.ofConv_toConv,
    AlgHom.coe_comp, Function.comp_apply,
    Bialgebra.comulAlgHom_apply, Bialgebra.counitAlgHom_apply, Algebra.ofId_apply]
  rw [← (ℛ R a).eq]
  simp only [map_sum, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.lmul'_apply_tmul,
    antipodeAlgHom'_apply]
  calc ∑ i ∈ (ℛ R a).index, φ ((ℛ R a).left i) * φ (antipode R ((ℛ R a).right i))
      = φ (∑ i ∈ (ℛ R a).index, (ℛ R a).left i * antipode R ((ℛ R a).right i)) := by
        rw [map_sum]; exact Finset.sum_congr rfl fun i _ => (φ.map_mul _ _).symm
    _ = φ (algebraMap R A (counit (R := R) a)) := by
        rw [sum_mul_antipode_eq_algebraMap_counit (ℛ R a)]
    _ = algebraMap R L (counit (R := R) a) := φ.commutes _

private theorem convMul_comp_antipode_left (φ : A →ₐ[R] L) :
    WithConv.toConv (φ.comp antipodeAlgHom') * WithConv.toConv φ = 1 := by
  refine WithConv.ext (AlgHom.ext fun a => ?_)
  simp only [AlgHom.convMul_def, AlgHom.convOne_def, WithConv.ofConv_toConv,
    AlgHom.coe_comp, Function.comp_apply,
    Bialgebra.comulAlgHom_apply, Bialgebra.counitAlgHom_apply, Algebra.ofId_apply]
  rw [← (ℛ R a).eq]
  simp only [map_sum, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.lmul'_apply_tmul,
    antipodeAlgHom'_apply]
  calc ∑ i ∈ (ℛ R a).index, φ (antipode R ((ℛ R a).left i)) * φ ((ℛ R a).right i)
      = φ (∑ i ∈ (ℛ R a).index, antipode R ((ℛ R a).left i) * (ℛ R a).right i) := by
        rw [map_sum]; exact Finset.sum_congr rfl fun i _ => (φ.map_mul _ _).symm
    _ = φ (algebraMap R A (counit (R := R) a)) := by
        rw [sum_antipode_mul_eq_algebraMap_counit (ℛ R a)]
    _ = algebraMap R L (counit (R := R) a) := φ.commutes _

end
end HopfAlgebra
p2m_reactivate "P2MW.S_HopfAlgebra_isUnit_withConv_algHom.HopfAlgebra"

theorem solution
    {R : Type*} [CommSemiring R] {A : Type*} [CommSemiring A] [HopfAlgebra R A]
    {L : Type*} [CommSemiring L] [Algebra R L]
    (φ : WithConv (A →ₐ[R] L)) : IsUnit φ := by
  refine ⟨⟨φ, WithConv.toConv ((WithConv.ofConv φ).comp HopfAlgebra.antipodeAlgHom'), ?_, ?_⟩, rfl⟩
  · have h := HopfAlgebra.convMul_comp_antipode_right (R := R) (WithConv.ofConv φ)
    rwa [WithConv.toConv_ofConv] at h
  · have h := HopfAlgebra.convMul_comp_antipode_left (R := R) (WithConv.ofConv φ)
    rwa [WithConv.toConv_ofConv] at h

end S_HopfAlgebra_isUnit_withConv_algHom
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_isUnit_withConv_algHom.lean
section
theorem HopfAlgebra.isUnit_withConv_algHom
    {R : Type*} [CommSemiring R] {A : Type*} [CommSemiring A] [HopfAlgebra R A]
    {L : Type*} [CommSemiring L] [Algebra R L]
    (φ : WithConv (A →ₐ[R] L)) : IsUnit φ := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_isUnit_withConv_algHom.solution

end
