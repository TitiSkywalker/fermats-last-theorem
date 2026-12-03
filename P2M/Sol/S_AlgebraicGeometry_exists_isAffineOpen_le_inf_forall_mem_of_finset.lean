import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isAffineOpen_le_inf_forall_mem_of_finset

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {X : Scheme.{u}} (W : X.Opens) (hW : IsAffineOpen W) (O : X.Opens) (F : Finset X)
    (hFW : ∀ x ∈ F, x ∈ W) (hFO : ∀ x ∈ F, x ∈ O) :
    ∃ W' : X.Opens, IsAffineOpen W' ∧ W' ≤ W ⊓ O ∧ ∀ x ∈ F, x ∈ W' := by
  classical

  have stepA : ∀ (R : Type u) [CommRing R] (O' : TopologicalSpace.Opens (PrimeSpectrum R))
      (F' : Finset (PrimeSpectrum R)), (∀ p ∈ F', p ∈ O') →
      ∃ a : R, PrimeSpectrum.basicOpen a ≤ O' ∧ ∀ p ∈ F', p ∈ PrimeSpectrum.basicOpen a := by
    intro R _ O' F' hF'
    set Z : Set (PrimeSpectrum R) := (O' : Set (PrimeSpectrum R))ᶜ with hZ
    have hZc : IsClosed Z := O'.isOpen.isClosed_compl
    set I : Ideal R := PrimeSpectrum.vanishingIdeal Z with hI
    have hZI : PrimeSpectrum.zeroLocus (I : Set R) = Z := by
      rw [hI, PrimeSpectrum.zeroLocus_vanishingIdeal_eq_closure, hZc.closure_eq]
    rcases F'.eq_empty_or_nonempty with hF0 | ⟨p₀, hp₀⟩
    · refine ⟨0, ?_, by simp [hF0]⟩
      rw [PrimeSpectrum.basicOpen_zero]; exact bot_le
    have hnot : ¬ ((I : Set R) ⊆ ⋃ p ∈ F', ((fun q : PrimeSpectrum R => q.asIdeal) p : Set R)) := by
      intro hsub
      obtain ⟨p, hp, hle⟩ := (Ideal.subset_union_prime p₀ p₀
        (fun (q : PrimeSpectrum R) _ _ _ => q.isPrime) (s := F') (f := fun q : PrimeSpectrum R => q.asIdeal)
        (I := I)).mp hsub
      have : p ∈ Z := by
        rw [← hZI]; exact hle
      exact this (hF' p hp)
    rw [Set.not_subset] at hnot
    obtain ⟨a, haI, ha⟩ := hnot
    simp only [Set.mem_iUnion, not_exists] at ha
    refine ⟨a, fun y hy => ?_, fun p hp => ha p hp⟩
    by_contra hyO
    have hyZ : y ∈ Z := hyO
    rw [← hZI] at hyZ
    exact hy (hyZ haI)

  have hsurj : ∀ x ∈ F, ∃ p : Spec Γ(X, W), hW.fromSpec p = x := fun x hx => by
    have : x ∈ Set.range ⇑hW.fromSpec := by rw [hW.range_fromSpec]; exact hFW x hx
    exact this
  choose p hp using hsurj
  let F' : Finset (PrimeSpectrum Γ(X, W)) := F.attach.image fun x => p x.1 x.2
  obtain ⟨a, haO, haF⟩ := stepA Γ(X, W) (hW.fromSpec ⁻¹ᵁ O) F' (by
    intro q hq
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hq
    change hW.fromSpec (p x.1 x.2) ∈ O
    rw [hp]; exact hFO x.1 x.2)
  refine ⟨X.basicOpen a, hW.basicOpen a, ?_, ?_⟩
  · intro y hy
    refine ⟨X.basicOpen_le a hy, ?_⟩
    have hyW : y ∈ Set.range ⇑hW.fromSpec := by rw [hW.range_fromSpec]; exact X.basicOpen_le a hy
    obtain ⟨q, rfl⟩ := hyW
    have hq : q ∈ PrimeSpectrum.basicOpen a := by
      rw [← hW.fromSpec_preimage_basicOpen a]; exact hy
    exact haO hq
  · intro x hx
    have hq : p x hx ∈ PrimeSpectrum.basicOpen a :=
      haF _ (Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩)
    rw [← hW.fromSpec_preimage_basicOpen a] at hq
    change hW.fromSpec (p x hx) ∈ X.basicOpen a at hq
    rwa [hp] at hq

end S_AlgebraicGeometry_exists_isAffineOpen_le_inf_forall_mem_of_finset
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isAffineOpen_le_inf_forall_mem_of_finset.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_isAffineOpen_le_inf_forall_mem_of_finset
    {X : Scheme.{u}} (W : X.Opens) (hW : IsAffineOpen W) (O : X.Opens) (F : Finset X)
    (hFW : ∀ x ∈ F, x ∈ W) (hFO : ∀ x ∈ F, x ∈ O) :
    ∃ W' : X.Opens, IsAffineOpen W' ∧ W' ≤ W ⊓ O ∧ ∀ x ∈ F, x ∈ W' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isAffineOpen_le_inf_forall_mem_of_finset.solution

end
