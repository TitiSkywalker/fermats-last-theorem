import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_residueMap_of_surjective_residue_comp_algebraMap

set_option autoImplicit false

open IsLocalRing

theorem solution
    (Λ : Type) [CommRing Λ] [IsLocalRing Λ] (k : Type) [Field k]
    (res₀ : Λ →+* k) (hres₀ : Function.Surjective res₀) (hker₀ : RingHom.ker res₀ = maximalIdeal Λ)
    (T : Type) [CommRing T] [IsLocalRing T] [Algebra Λ T]
    (hT : Function.Surjective (⇑(residue T) ∘ ⇑(algebraMap Λ T))) :
    ∃ resT : T →+* k, Function.Surjective resT ∧ RingHom.ker resT = maximalIdeal T ∧
      ∀ w : Λ, resT (algebraMap Λ T w) = res₀ w := by
  classical
  let g : Λ →+* ResidueField T := (residue T).comp (algebraMap Λ T)
  have hg : Function.Surjective g := hT
  have hkerg : RingHom.ker g = maximalIdeal Λ :=
    IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective g hg)
  let φ : Λ ⧸ RingHom.ker g →+* k := Ideal.Quotient.lift (RingHom.ker g) res₀ (by
    intro a ha
    rw [hkerg, ← hker₀] at ha
    exact ha)
  have hφ : ∀ w, φ (Ideal.Quotient.mk _ w) = res₀ w := fun w => Ideal.Quotient.lift_mk _ _ _
  let e : Λ ⧸ RingHom.ker g ≃+* ResidueField T := RingHom.quotientKerEquivOfSurjective hg
  have he : ∀ w, e (Ideal.Quotient.mk _ w) = g w := fun w => RingHom.kerLift_mk g w
  let resT : T →+* k := (φ.comp e.symm.toRingHom).comp (residue T)
  have hcomp : ∀ w : Λ, resT (algebraMap Λ T w) = res₀ w := by
    intro w
    show φ (e.symm (residue T (algebraMap Λ T w))) = res₀ w
    have h1 : residue T (algebraMap Λ T w) = g w := rfl
    rw [h1, ← he w, e.symm_apply_apply, hφ]
  have hsurj : Function.Surjective resT := by
    intro x
    obtain ⟨w, hw⟩ := hres₀ x
    exact ⟨algebraMap Λ T w, (hcomp w).trans hw⟩
  exact ⟨resT, hsurj, IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective resT hsurj), hcomp⟩

end S_IsLocalRing_exists_residueMap_of_surjective_residue_comp_algebraMap
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_residueMap_of_surjective_residue_comp_algebraMap.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsLocalRing.exists_residueMap_of_surjective_residue_comp_algebraMap
    (Λ : Type) [CommRing Λ] [IsLocalRing Λ] (k : Type) [Field k]
    (res₀ : Λ →+* k) (hres₀ : Function.Surjective res₀) (hker₀ : RingHom.ker res₀ = maximalIdeal Λ)
    (T : Type) [CommRing T] [IsLocalRing T] [Algebra Λ T]
    (hT : Function.Surjective (⇑(residue T) ∘ ⇑(algebraMap Λ T))) :
    ∃ resT : T →+* k, Function.Surjective resT ∧ RingHom.ker resT = maximalIdeal T ∧
      ∀ w : Λ, resT (algebraMap Λ T w) = res₀ w := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_residueMap_of_surjective_residue_comp_algebraMap.solution

end
