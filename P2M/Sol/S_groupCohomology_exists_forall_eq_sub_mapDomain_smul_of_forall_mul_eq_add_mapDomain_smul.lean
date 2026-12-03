import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_exists_forall_eq_sub_mapDomain_smul_of_forall_mul_eq_add_mapDomain_smul

set_option autoImplicit false

theorem solution
    {G : Type} [Group G] [Finite G] {X : Type} [MulAction G X]
    (n : G → X →₀ ℤ) (hn : ∀ g h : G, n (g * h) = n g + Finsupp.mapDomain (g • ·) (n h)) :
    ∃ m : X →₀ ℤ, ∀ g : G, n g = m - Finsupp.mapDomain (g • ·) m := by
  classical
  haveI : Fintype G := Fintype.ofFinite G

  have hmd : ∀ (g : G) (φ : X →₀ ℤ) (x : X), Finsupp.mapDomain (g • ·) φ x = φ (g⁻¹ • x) := fun g φ x => by
    conv_lhs => rw [← smul_inv_smul g x]
    exact Finsupp.mapDomain_apply (MulAction.injective g) φ (g⁻¹ • x)

  have hn1 : n 1 = 0 := by
    have := hn 1 1
    rw [one_mul] at this
    have h2 : Finsupp.mapDomain ((1 : G) • ·) (n 1) = n 1 := by
      simp only [one_smul]; exact Finsupp.mapDomain_id
    rw [h2] at this
    simpa using this

  have hstab : ∀ (x₀ : X) (h : G), h • x₀ = x₀ → n h x₀ = 0 := by
    intro x₀ h hh
    have hfix : ∀ k : ℕ, h ^ k • x₀ = x₀ := by
      intro k
      induction k with
      | zero => rw [pow_zero, one_smul]
      | succ k ih => rw [pow_succ, mul_smul, hh, ih]

    have hpow : ∀ k : ℕ, n (h ^ k) x₀ = k * n h x₀ := by
      intro k
      induction k with
      | zero => simp [hn1]
      | succ k ih =>
        rw [pow_succ, hn, Finsupp.add_apply, hmd, ih, inv_smul_eq_iff.2 (hfix k).symm]
        push_cast
        ring
    have hord := hpow (orderOf h)
    rw [pow_orderOf_eq_one, hn1, Finsupp.zero_apply] at hord
    have hpos : (0 : ℤ) < orderOf h := by exact_mod_cast orderOf_pos h
    rcases mul_eq_zero.1 hord.symm with h0 | h0
    · exact absurd h0 (ne_of_gt hpos)
    · exact h0

  let rep : X → X := fun x => (Quotient.mk (MulAction.orbitRel G X) x).out
  have hrep : ∀ x, ∃ t : G, t • rep x = x := fun x => by
    have : rep x ∈ MulAction.orbit G x := Quotient.mk_out (s := MulAction.orbitRel G X) x
    obtain ⟨g, hg⟩ := this
    exact ⟨g⁻¹, by rw [← hg]; simp⟩
  have hrep_smul : ∀ (g : G) (x : X), rep (g • x) = rep x := fun g x => by
    show (Quotient.mk (MulAction.orbitRel G X) (g • x)).out = (Quotient.mk (MulAction.orbitRel G X) x).out
    congr 1
    exact Quotient.sound ⟨g, rfl⟩
  choose t ht using hrep

  have hwd : ∀ (x : X) (s : G), s • rep x = x → n s x = n (t x) x := by
    intro x s hs
    have hst : ((t x)⁻¹ * s) • rep x = rep x := by rw [mul_smul, hs, inv_smul_eq_iff, ht x]
    have : s = t x * ((t x)⁻¹ * s) := by group
    rw [this, hn, Finsupp.add_apply, hmd]
    have hx : (t x)⁻¹ • x = rep x := by rw [inv_smul_eq_iff, ht x]
    rw [hx, hstab (rep x) _ hst, add_zero]

  let mf : X → ℤ := fun x => n (t x) x
  have hmf_supp : ∀ x, mf x ≠ 0 → x ∈ Finset.univ.biUnion fun s : G => (n s).support := fun x hx => by
    rw [Finset.mem_biUnion]
    exact ⟨t x, Finset.mem_univ _, Finsupp.mem_support_iff.2 hx⟩
  let m : X →₀ ℤ := Finsupp.onFinset (Finset.univ.biUnion fun s : G => (n s).support) mf hmf_supp
  have hm : ∀ x, m x = n (t x) x := fun x => rfl
  refine ⟨m, fun g => Finsupp.ext fun x => ?_⟩
  rw [Finsupp.sub_apply, hmd, hm, hm]

  have hdec : n (t x) x = n g x + n (g⁻¹ * t x) (g⁻¹ • x) := by
    conv_lhs => rw [show t x = g * (g⁻¹ * t x) by group, hn]
    rw [Finsupp.add_apply, hmd]
  have htr : (g⁻¹ * t x) • rep (g⁻¹ • x) = g⁻¹ • x := by rw [hrep_smul, mul_smul, ht x]
  rw [hdec, hwd (g⁻¹ • x) _ htr]
  ring

end S_groupCohomology_exists_forall_eq_sub_mapDomain_smul_of_forall_mul_eq_add_mapDomain_smul
end P2MW

-- merged from Theorems/Thm_groupCohomology_exists_forall_eq_sub_mapDomain_smul_of_forall_mul_eq_add_mapDomain_smul.lean
section
set_option autoImplicit false

theorem groupCohomology.exists_forall_eq_sub_mapDomain_smul_of_forall_mul_eq_add_mapDomain_smul
    {G : Type} [Group G] [Finite G] {X : Type} [MulAction G X]
    (n : G → X →₀ ℤ) (hn : ∀ g h : G, n (g * h) = n g + Finsupp.mapDomain (g • ·) (n h)) :
    ∃ m : X →₀ ℤ, ∀ g : G, n g = m - Finsupp.mapDomain (g • ·) m := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_forall_eq_sub_mapDomain_smul_of_forall_mul_eq_add_mapDomain_smul.solution

end
