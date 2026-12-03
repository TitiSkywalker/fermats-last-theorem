import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Maschke
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Semisimple
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_norm_eq_norm_fst_mul_norm_snd_of_injective

set_option autoImplicit false

open TensorProduct

namespace LinearMap p2m_export "LinearMap" "det_baseChange rank ext comp_assoc baseChange linearEquivOfInjective det_conj baseChange_comp det_prodMap id_comp conjugate" end LinearMap
p2m_open_scoped "LinearMap" in

theorem LinearMap.det_eq_det_of_injective_of_comp_eq
    {A M N : Type*} [CommRing A] [IsDomain A] [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
    [Module.Free A M] [Module.Finite A M] [Module.Free A N] [Module.Finite A N]
    (f : M →ₗ[A] N) (hf : Function.Injective f) (hrank : Module.finrank A M = Module.finrank A N)
    (u : M →ₗ[A] M) (v : N →ₗ[A] N) (h : f ∘ₗ u = v ∘ₗ f) :
    LinearMap.det u = LinearMap.det v := by
  let K := FractionRing A
  apply IsFractionRing.injective A K
  rw [← LinearMap.det_baseChange, ← LinearMap.det_baseChange]
  have hinj : Function.Injective (f.baseChange K) := Module.Flat.lTensor_preserves_injective_linearMap _ hf
  have hdim : Module.finrank K (K ⊗[A] M) = Module.finrank K (K ⊗[A] N) := by
    rw [Module.finrank_baseChange, Module.finrank_baseChange, hrank]
  let e : K ⊗[A] M ≃ₗ[K] K ⊗[A] N := LinearMap.linearEquivOfInjective _ hinj hdim
  have he : (e : K ⊗[A] M →ₗ[K] K ⊗[A] N) = f.baseChange K := rfl
  have h1 : (e : K ⊗[A] M →ₗ[K] K ⊗[A] N) ∘ₗ u.baseChange K = v.baseChange K ∘ₗ (e : K ⊗[A] M →ₗ[K] K ⊗[A] N) := by
    rw [he, ← LinearMap.baseChange_comp, ← LinearMap.baseChange_comp, h]
  have h2 : u.baseChange K = (e.symm : K ⊗[A] N →ₗ[K] K ⊗[A] M) ∘ₗ v.baseChange K ∘ₗ (e.symm.symm : _ →ₗ[K] _) := by
    rw [LinearEquiv.symm_symm, ← h1, ← LinearMap.comp_assoc, LinearEquiv.symm_comp, LinearMap.id_comp]
  rw [h2, LinearMap.det_conj]

theorem solution
    {A B B₀ B₁ : Type*} [CommRing A] [IsDomain A] [CommRing B] [CommRing B₀] [CommRing B₁]
    [Algebra A B] [Algebra A B₀] [Algebra A B₁]
    [Module.Free A B] [Module.Finite A B] [Module.Free A B₀] [Module.Finite A B₀]
    [Module.Free A B₁] [Module.Finite A B₁]
    (φ : B →ₐ[A] B₀ × B₁) (hφ : Function.Injective φ)
    (hrank : Module.finrank A B = Module.finrank A B₀ + Module.finrank A B₁) (b : B) :
    Algebra.norm A b = Algebra.norm A (φ b).1 * Algebra.norm A (φ b).2 := by
  rw [Algebra.norm_apply, Algebra.norm_apply, Algebra.norm_apply, ← LinearMap.det_prodMap]
  refine LinearMap.det_eq_det_of_injective_of_comp_eq φ.toLinearMap hφ (by rw [Module.finrank_prod, hrank]) _ _ ?_
  refine LinearMap.ext fun x => Prod.ext ?_ ?_
  · simp [map_mul]
  · simp [map_mul]

end S_Algebra_norm_eq_norm_fst_mul_norm_snd_of_injective
end P2MW

-- merged from Theorems/Thm_Algebra_norm_eq_norm_fst_mul_norm_snd_of_injective.lean
section
set_option autoImplicit false

theorem Algebra.norm_eq_norm_fst_mul_norm_snd_of_injective
    {A B B₀ B₁ : Type*} [CommRing A] [IsDomain A] [CommRing B] [CommRing B₀] [CommRing B₁]
    [Algebra A B] [Algebra A B₀] [Algebra A B₁]
    [Module.Free A B] [Module.Finite A B] [Module.Free A B₀] [Module.Finite A B₀]
    [Module.Free A B₁] [Module.Finite A B₁]
    (φ : B →ₐ[A] B₀ × B₁) (hφ : Function.Injective φ)
    (hrank : Module.finrank A B = Module.finrank A B₀ + Module.finrank A B₁) (b : B) :
    Algebra.norm A b = Algebra.norm A (φ b).1 * Algebra.norm A (φ b).2 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_norm_eq_norm_fst_mul_norm_snd_of_injective.solution

end
