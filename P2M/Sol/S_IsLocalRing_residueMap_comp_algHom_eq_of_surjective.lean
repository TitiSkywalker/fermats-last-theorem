import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_residueMap_comp_algHom_eq_of_surjective

set_option autoImplicit false

open IsLocalRing

theorem solution
    (Λ : Type) [CommRing Λ] (k : Type) [Field k] (res₀ : Λ →+* k) (hres₀ : Function.Surjective res₀)
    (A : Type) [CommRing A] [IsLocalRing A] [Algebra Λ A]
    (rA : A →+* k) (hkerA : RingHom.ker rA = maximalIdeal A) (hrA : ∀ w : Λ, rA (algebraMap Λ A w) = res₀ w)
    (B : Type) [CommRing B] [Algebra Λ B] (rB : B →+* k) (hrB : ∀ w : Λ, rB (algebraMap Λ B w) = res₀ w)
    (Φ : A →ₐ[Λ] B) : ∀ a : A, rB (Φ a) = rA a := by
  intro a
  let r' : A →+* k := rB.comp Φ.toRingHom
  have hr'w : ∀ w, r' (algebraMap Λ A w) = res₀ w := fun w => by
    show rB (Φ (algebraMap Λ A w)) = res₀ w
    rw [Φ.commutes, hrB]
  have hsurj : Function.Surjective r' := fun x => by
    obtain ⟨w, hw⟩ := hres₀ x
    exact ⟨algebraMap Λ A w, (hr'w w).trans hw⟩
  have hker' : RingHom.ker r' = maximalIdeal A :=
    IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective r' hsurj)
  obtain ⟨w, hw⟩ := hres₀ (rA a)
  have hm : a - algebraMap Λ A w ∈ maximalIdeal A := by
    rw [← hkerA, RingHom.mem_ker, map_sub, hrA, hw, sub_self]
  have hm' : a - algebraMap Λ A w ∈ RingHom.ker r' := by rw [hker']; exact hm
  rw [RingHom.mem_ker, map_sub, hr'w, sub_eq_zero] at hm'
  show r' a = rA a
  rw [hm', hw]

end S_IsLocalRing_residueMap_comp_algHom_eq_of_surjective
end P2MW

-- merged from Theorems/Thm_IsLocalRing_residueMap_comp_algHom_eq_of_surjective.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsLocalRing.residueMap_comp_algHom_eq_of_surjective
    (Λ : Type) [CommRing Λ] (k : Type) [Field k] (res₀ : Λ →+* k) (hres₀ : Function.Surjective res₀)
    (A : Type) [CommRing A] [IsLocalRing A] [Algebra Λ A]
    (rA : A →+* k) (hkerA : RingHom.ker rA = maximalIdeal A) (hrA : ∀ w : Λ, rA (algebraMap Λ A w) = res₀ w)
    (B : Type) [CommRing B] [Algebra Λ B] (rB : B →+* k) (hrB : ∀ w : Λ, rB (algebraMap Λ B w) = res₀ w)
    (Φ : A →ₐ[Λ] B) : ∀ a : A, rB (Φ a) = rA a := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_residueMap_comp_algHom_eq_of_surjective.solution

end
