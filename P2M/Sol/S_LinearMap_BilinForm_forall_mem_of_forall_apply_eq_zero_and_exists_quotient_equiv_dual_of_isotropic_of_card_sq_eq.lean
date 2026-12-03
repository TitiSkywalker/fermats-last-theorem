import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_BilinForm_forall_mem_of_forall_apply_eq_zero_and_exists_quotient_equiv_dual_of_isotropic_of_card_sq_eq

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] [Finite V]
    (b : LinearMap.BilinForm (ZMod p) V)
    (hleft : ∀ x : V, (∀ y : V, b x y = 0) → x = 0) (hright : ∀ y : V, (∀ x : V, b x y = 0) → y = 0)
    (A : Submodule (ZMod p) V) (hiso : ∀ x ∈ A, ∀ y ∈ A, b x y = 0)
    (hcard : Nat.card A ^ 2 = Nat.card V) :
    (∀ y : V, (∀ a ∈ A, b a y = 0) → y ∈ A) ∧
    ∃ φ : (V ⧸ A) ≃ₗ[ZMod p] (A →ₗ[ZMod p] ZMod p),
      ∀ (y : V) (a : A), φ (Submodule.Quotient.mk y) a = b a y := by
  classical
  haveI : Module.Finite (ZMod p) V := Module.Finite.of_finite

  let ρ : V →ₗ[ZMod p] (↥A →ₗ[ZMod p] ZMod p) := A.subtype.dualMap ∘ₗ b.flip
  have hρ : ∀ (y : V) (a : A), ρ y a = b a y := fun y a => rfl

  have hflip : Function.Injective b.flip := by
    intro y y' h
    rw [← sub_eq_zero]
    apply hright
    intro x
    have := LinearMap.congr_fun h x
    change b x y = b x y' at this
    rw [map_sub, this, sub_self]
  have hflip' : Function.Surjective b.flip := by
    have hbij := LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ZMod p) (V := V)).symm |>.1 hflip
    exact hbij
  have hsurj : Function.Surjective ρ :=
    (LinearMap.dualMap_surjective_of_injective A.injective_subtype).comp hflip'

  have hdim : 2 * Module.finrank (ZMod p) A = Module.finrank (ZMod p) V := by
    have hp : 1 < p := (Fact.out : p.Prime).one_lt
    have hA : Nat.card A = p ^ Module.finrank (ZMod p) A := by
      rw [Module.natCard_eq_pow_finrank (K := ZMod p), Nat.card_zmod]
    have hV : Nat.card V = p ^ Module.finrank (ZMod p) V := by
      rw [Module.natCard_eq_pow_finrank (K := ZMod p), Nat.card_zmod]
    rw [hA, hV, ← pow_mul, mul_comm] at hcard
    exact Nat.pow_right_injective hp hcard

  have hAle : A ≤ LinearMap.ker ρ := by
    intro x hx
    rw [LinearMap.mem_ker]
    apply LinearMap.ext
    intro a
    rw [hρ, LinearMap.zero_apply]
    exact hiso a a.2 x hx
  have hker : Module.finrank (ZMod p) (LinearMap.ker ρ) = Module.finrank (ZMod p) A := by
    have h1 := LinearMap.finrank_range_add_finrank_ker ρ
    rw [LinearMap.range_eq_top.2 hsurj, finrank_top, Subspace.dual_finrank_eq] at h1
    omega
  have hAeq : A = LinearMap.ker ρ := Submodule.eq_of_le_of_finrank_eq hAle hker.symm
  refine ⟨fun y hy => ?_, ⟨(Submodule.quotEquivOfEq A (LinearMap.ker ρ) hAeq).trans
    (ρ.quotKerEquivOfSurjective hsurj), fun y a => ?_⟩⟩
  · rw [hAeq, LinearMap.mem_ker]
    apply LinearMap.ext
    intro a
    rw [hρ, LinearMap.zero_apply]
    exact hy a a.2
  · rw [LinearEquiv.trans_apply, Submodule.quotEquivOfEq_mk, LinearMap.quotKerEquivOfSurjective_apply_mk, hρ]

end S_LinearMap_BilinForm_forall_mem_of_forall_apply_eq_zero_and_exists_quotient_equiv_dual_of_isotropic_of_card_sq_eq
end P2MW

-- merged from Theorems/Thm_LinearMap_BilinForm_forall_mem_of_forall_apply_eq_zero_and_exists_quotient_equiv_dual_of_isotropic_of_card_sq_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem LinearMap.BilinForm.forall_mem_of_forall_apply_eq_zero_and_exists_quotient_equiv_dual_of_isotropic_of_card_sq_eq
    {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] [Finite V]
    (b : LinearMap.BilinForm (ZMod p) V)
    (hleft : ∀ x : V, (∀ y : V, b x y = 0) → x = 0) (hright : ∀ y : V, (∀ x : V, b x y = 0) → y = 0)
    (A : Submodule (ZMod p) V) (hiso : ∀ x ∈ A, ∀ y ∈ A, b x y = 0)
    (hcard : Nat.card A ^ 2 = Nat.card V) :
    (∀ y : V, (∀ a ∈ A, b a y = 0) → y ∈ A) ∧
    ∃ φ : (V ⧸ A) ≃ₗ[ZMod p] (A →ₗ[ZMod p] ZMod p),
      ∀ (y : V) (a : A), φ (Submodule.Quotient.mk y) a = b a y := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_BilinForm_forall_mem_of_forall_apply_eq_zero_and_exists_quotient_equiv_dual_of_isotropic_of_card_sq_eq.solution

end
