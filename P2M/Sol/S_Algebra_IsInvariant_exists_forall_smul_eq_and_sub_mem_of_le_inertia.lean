import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Invariant.Galois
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
import Mathlib.Tactic.Polynomial.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_IsInvariant_exists_forall_smul_eq_and_sub_mem_of_le_inertia

set_option autoImplicit false

open scoped Pointwise

attribute [local instance] Ideal.Quotient.field

theorem residueFixed_algebraMap_quotient_surjective_of_forall_smul_sub_mem
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
    [Algebra.IsInvariant A B G]
    (P : Ideal A) (Q : Ideal B) [P.IsMaximal] [Q.IsMaximal] [Q.LiesOver P]
    [Algebra.IsSeparable (A ⧸ P) (B ⧸ Q)]
    (hG : ∀ (g : G) (b : B), g • b - b ∈ Q) :
    Function.Surjective (algebraMap (A ⧸ P) (B ⧸ Q)) := by
  haveI : IsGalois (A ⧸ P) (B ⧸ Q) := { __ := Ideal.Quotient.normal (A := A) G P Q }
  haveI : FiniteDimensional (A ⧸ P) (B ⧸ Q) := Ideal.Quotient.finite_of_isInvariant G P Q
  intro x
  have hx : x ∈ Set.range (algebraMap (A ⧸ P) (B ⧸ Q)) := by
    rw [IsGalois.mem_range_algebraMap_iff_fixed]
    intro f
    obtain ⟨g, rfl⟩ := Ideal.Quotient.stabilizerHom_surjective G P Q f
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective x
    exact Ideal.Quotient.eq.mpr (hG g b)
  exact hx

theorem solution
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
    [Algebra.IsInvariant A B G]
    (P : Ideal A) (Q : Ideal B) [P.IsMaximal] [Q.IsMaximal] [Q.LiesOver P]
    [Algebra.IsSeparable (A ⧸ P) (B ⧸ Q)]
    (H : Subgroup G) (hH : H ≤ Q.inertia G) (b : B) :
    ∃ b' : B, (∀ h ∈ H, h • b' = b') ∧ b - b' ∈ Q := by
  let B' : Subalgebra A B := FixedPoints.subalgebra A B H
  haveI : SMulCommClass H B' B := ⟨fun h x y => by
    rw [Algebra.smul_def, Algebra.smul_def, smul_mul']
    exact congrArg (· * h • y) (x.2 h)⟩
  haveI : Algebra.IsInvariant B' B H := ⟨fun x hx => ⟨⟨x, hx⟩, rfl⟩⟩
  haveI : Algebra.IsIntegral B' B := Algebra.IsInvariant.isIntegral B' B H
  haveI : (Q.under B').IsMaximal := Ideal.IsMaximal.under B' Q
  haveI : IsScalarTower (A ⧸ P) (B' ⧸ Q.under B') (B ⧸ Q) :=
    IsScalarTower.of_algebraMap_eq (Quotient.ind fun x ↦ rfl)
  haveI : Algebra.IsSeparable (B' ⧸ Q.under B') (B ⧸ Q) :=
    Algebra.isSeparable_tower_top_of_isSeparable (A ⧸ P) (B' ⧸ Q.under B') (B ⧸ Q)
  have hH' : ∀ (h : H) (x : B), h • x - x ∈ Q := fun h x => hH h.2 x
  obtain ⟨y, hy⟩ := residueFixed_algebraMap_quotient_surjective_of_forall_smul_sub_mem
    (Q.under B') Q hH' (Ideal.Quotient.mk Q b)
  obtain ⟨b', rfl⟩ := Ideal.Quotient.mk_surjective y
  refine ⟨b', fun h hh => b'.2 ⟨h, hh⟩, ?_⟩
  rw [Ideal.Quotient.algebraMap_mk_of_liesOver] at hy
  exact Ideal.Quotient.eq.mp hy.symm

end S_Algebra_IsInvariant_exists_forall_smul_eq_and_sub_mem_of_le_inertia
end P2MW

-- merged from Theorems/Thm_Algebra_IsInvariant_exists_forall_smul_eq_and_sub_mem_of_le_inertia.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem Algebra.IsInvariant.exists_forall_smul_eq_and_sub_mem_of_le_inertia
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
    [Algebra.IsInvariant A B G]
    (P : Ideal A) (Q : Ideal B) [P.IsMaximal] [Q.IsMaximal] [Q.LiesOver P]
    [Algebra.IsSeparable (A ⧸ P) (B ⧸ Q)]
    (H : Subgroup G) (hH : H ≤ Q.inertia G) (b : B) :
    ∃ b' : B, (∀ h ∈ H, h • b' = b') ∧ b - b' ∈ Q := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsInvariant_exists_forall_smul_eq_and_sub_mem_of_le_inertia.solution

end
