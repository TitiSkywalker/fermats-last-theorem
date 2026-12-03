import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.GammaSpecAdjunction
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
import Mathlib.CategoryTheory.Monad.Limits
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Sheaves.CommRingCat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Localization_localRingHom_surjective_and_ker_eq_map_of_surjective

set_option autoImplicit false

theorem solution
    {A B : Type} [CommRing A] [CommRing B] (f : A →+* B) (hf : Function.Surjective f)
    (p : Ideal A) [p.IsPrime] (q : Ideal B) [q.IsPrime] (hpq : p = Ideal.comap f q) :
    Function.Surjective (Localization.localRingHom p q f hpq) ∧
      RingHom.ker (Localization.localRingHom p q f hpq) =
        Ideal.map (algebraMap A (Localization.AtPrime p)) (RingHom.ker f) := by
  classical
  have hmemP : ∀ s : A, f s ∉ q → s ∈ p.primeCompl := fun s hs => by
    show s ∉ p
    rw [hpq, Ideal.mem_comap]; exact hs
  constructor
  · intro z
    obtain ⟨⟨b, ⟨t, ht⟩⟩, rfl⟩ := IsLocalization.mk'_surjective q.primeCompl z
    obtain ⟨a, rfl⟩ := hf b
    obtain ⟨s, rfl⟩ := hf t
    refine ⟨IsLocalization.mk' _ a ⟨s, hmemP s ht⟩, ?_⟩
    rw [Localization.localRingHom_mk']
  · ext x
    constructor
    · intro hx
      rw [RingHom.mem_ker] at hx
      obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective p.primeCompl x
      simp only at hx
      rw [Localization.localRingHom_mk', IsLocalization.mk'_eq_zero_iff] at hx
      obtain ⟨⟨m, hm⟩, hma⟩ := hx
      obtain ⟨t', rfl⟩ := hf m
      have ht' : t' ∈ p.primeCompl := hmemP t' hm
      rw [IsLocalization.mem_map_algebraMap_iff p.primeCompl]
      refine ⟨⟨⟨t' * a, ?_⟩, ⟨t' * s, ?_⟩⟩, ?_⟩
      · rw [RingHom.mem_ker, map_mul]; exact hma
      · exact Submonoid.mul_mem _ ht' s.2
      · show IsLocalization.mk' (Localization.AtPrime p) a s * algebraMap A _ (t' * ↑s) = algebraMap A _ (t' * a)
        rw [mul_comm t' (s : A), map_mul, ← mul_assoc, IsLocalization.mk'_spec, map_mul, mul_comm]
    · intro hx
      rw [IsLocalization.mem_map_algebraMap_iff p.primeCompl] at hx
      obtain ⟨⟨⟨i, hi⟩, m⟩, hxm⟩ := hx
      rw [RingHom.mem_ker]
      have h1 : Localization.localRingHom p q f hpq x *
          Localization.localRingHom p q f hpq (algebraMap A (Localization.AtPrime p) ↑m) = 0 := by
        rw [← map_mul]
        erw [hxm]
        rw [Localization.localRingHom_to_map, RingHom.mem_ker.1 hi, map_zero]
      rw [Localization.localRingHom_to_map] at h1
      have hu : IsUnit (algebraMap B (Localization.AtPrime q) (f ↑m)) := by
        refine IsLocalization.map_units (Localization.AtPrime q) (⟨f ↑m, ?_⟩ : q.primeCompl)
        show f ↑m ∉ q
        have hm' : (m : A) ∉ p := m.2
        intro hq; apply hm'
        have hm2 : (m : A) ∈ Ideal.comap f q := Ideal.mem_comap.2 hq
        rw [← hpq] at hm2
        exact hm2
      exact (hu.mul_left_eq_zero).1 h1

end S_Localization_localRingHom_surjective_and_ker_eq_map_of_surjective
end P2MW

-- merged from Theorems/Thm_Localization_localRingHom_surjective_and_ker_eq_map_of_surjective.lean
section
set_option autoImplicit false

theorem Localization.localRingHom_surjective_and_ker_eq_map_of_surjective
    {A B : Type} [CommRing A] [CommRing B] (f : A →+* B) (hf : Function.Surjective f)
    (p : Ideal A) [p.IsPrime] (q : Ideal B) [q.IsPrime] (hpq : p = Ideal.comap f q) :
    Function.Surjective (Localization.localRingHom p q f hpq) ∧
      RingHom.ker (Localization.localRingHom p q f hpq) =
        Ideal.map (algebraMap A (Localization.AtPrime p)) (RingHom.ker f) := by p2m_exact_reverting @_root_.P2MW.S_Localization_localRingHom_surjective_and_ker_eq_map_of_surjective.solution

end
