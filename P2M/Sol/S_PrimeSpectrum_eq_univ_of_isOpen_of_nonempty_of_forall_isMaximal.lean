import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PrimeSpectrum_eq_univ_of_isOpen_of_nonempty_of_forall_isMaximal

set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem solution
    {A : Type u} [CommRing A] [IsJacobsonRing A]
    (U : Set (PrimeSpectrum A)) (hU : IsOpen U) (hne : U.Nonempty)
    (htrans : ∀ P Q : PrimeSpectrum A, P.asIdeal.IsMaximal → Q.asIdeal.IsMaximal → P ∈ U → Q ∈ U) :
    U = Set.univ := by
  classical
  obtain ⟨P, hP⟩ := hne
  obtain ⟨s, hs⟩ := (PrimeSpectrum.isClosed_iff_zeroLocus _).mp (isClosed_compl_iff.mpr hU)

  have hPnot : ¬ (s ⊆ (P.asIdeal : Set A)) := by
    intro h
    have : P ∈ Uᶜ := by rw [hs]; exact (PrimeSpectrum.mem_zeroLocus _ _).mpr h
    exact this hP
  rw [Set.not_subset] at hPnot
  obtain ⟨f, hfs, hfP⟩ := hPnot

  have hfrad : f ∉ (⊥ : Ideal A).radical := fun h => hfP (by
    have h' : f ∈ nilradical A := h
    exact nilradical_le_prime P.asIdeal h')
  rw [Ideal.radical_eq_jacobson, Ideal.jacobson, Submodule.mem_sInf] at hfrad
  push_neg at hfrad
  obtain ⟨M, ⟨-, hM⟩, hfM⟩ := hfrad
  have hMU : (⟨M, hM.isPrime⟩ : PrimeSpectrum A) ∈ U := by
    by_contra h
    have h' : (⟨M, hM.isPrime⟩ : PrimeSpectrum A) ∈ Uᶜ := h
    rw [hs, PrimeSpectrum.mem_zeroLocus] at h'
    exact hfM (h' hfs)

  apply Set.eq_univ_of_forall
  intro Q
  by_contra hQ
  have hQz : s ⊆ (Q.asIdeal : Set A) := by
    have h' : Q ∈ Uᶜ := hQ
    rw [hs, PrimeSpectrum.mem_zeroLocus] at h'
    exact h'
  obtain ⟨M', hM', hQM'⟩ := Q.asIdeal.exists_le_maximal Q.isPrime.ne_top
  have hM'U : (⟨M', hM'.isPrime⟩ : PrimeSpectrum A) ∈ U :=
    htrans ⟨M, hM.isPrime⟩ ⟨M', hM'.isPrime⟩ hM hM' hMU
  have hM'c : (⟨M', hM'.isPrime⟩ : PrimeSpectrum A) ∈ Uᶜ := by
    rw [hs, PrimeSpectrum.mem_zeroLocus]
    intro a ha
    exact hQM' (hQz ha)
  exact hM'c hM'U

end S_PrimeSpectrum_eq_univ_of_isOpen_of_nonempty_of_forall_isMaximal
end P2MW

-- merged from Theorems/Thm_PrimeSpectrum_eq_univ_of_isOpen_of_nonempty_of_forall_isMaximal.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem PrimeSpectrum.eq_univ_of_isOpen_of_nonempty_of_forall_isMaximal
    {A : Type u} [CommRing A] [IsJacobsonRing A]
    (U : Set (PrimeSpectrum A)) (hU : IsOpen U) (hne : U.Nonempty)
    (htrans : ∀ P Q : PrimeSpectrum A, P.asIdeal.IsMaximal → Q.asIdeal.IsMaximal → P ∈ U → Q ∈ U) :
    U = Set.univ := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_eq_univ_of_isOpen_of_nonempty_of_forall_isMaximal.solution

end
