import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_eval_eq_zero_and_residue_eq

open Polynomial

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (q : Polynomial A) (hq : IsUnit q.leadingCoeff)
    (a₀ : IsLocalRing.ResidueField A)
    (hroot : (q.map (IsLocalRing.residue A)).eval a₀ = 0) :
    ∃ α : A, q.eval α = 0 ∧ IsLocalRing.residue A α = a₀ := by
  classical
  set u : (↥A)ˣ := hq.unit with hu
  set qm : Polynomial ↥A := C ((↑u⁻¹ : ↥A)) * q with hqm
  have hqmq : q = C (↑u : ↥A) * qm := by
    rw [hqm, ← mul_assoc, ← C_mul]
    have : ((u : ↥A) * (↑u⁻¹ : ↥A)) = 1 := by
      simp
    rw [this, C_1, one_mul]
  have hqu : q.leadingCoeff = u := (IsUnit.unit_spec hq).symm
  have hlc : qm.Monic := by
    show qm.leadingCoeff = 1
    rw [hqm, leadingCoeff_mul, leadingCoeff_C, hqu]
    simp
  have hspl : (qm.map (algebraMap ↥A L)).Splits := IsAlgClosed.splits _
  have hinj : Function.Injective (algebraMap ↥A L) := Subtype.val_injective
  have hrange : ∀ a ∈ (qm.map (algebraMap ↥A L)).roots, a ∈ (algebraMap ↥A L).range := by
    intro a ha
    have hne : qm.map (algebraMap ↥A L) ≠ 0 := (hlc.map _).ne_zero
    have hev : (qm.map (algebraMap ↥A L)).eval a = 0 := (mem_roots hne).mp ha
    have hint : IsIntegral ↥A a :=
      ⟨qm, hlc, by rwa [eval_map] at hev⟩
    obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (K := L)).mp hint
    exact ⟨y, hy⟩
  have hsA : qm.Splits := Splits.of_splits_map_of_injective hinj hspl hrange
  have hfac : qm = (qm.roots.map fun a => X - C a).prod := hsA.eq_prod_roots_of_monic hlc
  have hres_qm : (qm.map (IsLocalRing.residue ↥A)).eval a₀ = 0 := by
    have : qm.map (IsLocalRing.residue ↥A)
        = C (IsLocalRing.residue ↥A (↑u⁻¹ : ↥A)) * q.map (IsLocalRing.residue ↥A) := by
      rw [hqm, Polynomial.map_mul, Polynomial.map_C]
    rw [this, eval_mul, hroot, mul_zero]
  have hprod : ((qm.roots.map fun a => a₀ - IsLocalRing.residue ↥A a)).prod = 0 := by
    have h1 : (qm.map (IsLocalRing.residue ↥A)).eval a₀ = 0 := hres_qm
    rw [hfac, Polynomial.map_multiset_prod, eval_multiset_prod, Multiset.map_map,
      Multiset.map_map] at h1
    convert h1 using 3
    · rfl
    simp [Polynomial.map_sub, eval_sub]
  obtain ⟨a, ha, hza⟩ : ∃ a ∈ qm.roots, a₀ - IsLocalRing.residue ↥A a = 0 := by
    have h0 : (0 : IsLocalRing.ResidueField ↥A)
        ∈ (qm.roots.map fun a => a₀ - IsLocalRing.residue ↥A a) :=
      Multiset.prod_eq_zero_iff.mp hprod
    obtain ⟨a, ha, hzero⟩ := Multiset.mem_map.mp h0
    exact ⟨a, ha, hzero⟩
  refine ⟨a, ?_, ?_⟩
  · have hne : qm ≠ 0 := hlc.ne_zero
    have hroota : qm.eval a = 0 := (mem_roots hne).mp ha
    rw [hqmq, eval_mul, hroota, mul_zero]
  · exact (sub_eq_zero.mp hza).symm

end S_ValuationSubring_exists_eval_eq_zero_and_residue_eq
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_eval_eq_zero_and_residue_eq.lean
section
theorem ValuationSubring.exists_eval_eq_zero_and_residue_eq
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (q : Polynomial A) (hq : IsUnit q.leadingCoeff)
    (a₀ : IsLocalRing.ResidueField A)
    (hroot : (q.map (IsLocalRing.residue A)).eval a₀ = 0) :
    ∃ α : A, q.eval α = 0 ∧ IsLocalRing.residue A α = a₀ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_eval_eq_zero_and_residue_eq.solution

end
