import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_of_isUnit_of_charZero

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (n : ℕ) (hn : IsUnit ((n : ℕ) : 𝒪)) :
    ∃ (B₀ : Type) (_ : CommRing B₀) (_ : IsDedekindDomain B₀) (i : B₀ →+* 𝒪),
      Flat (Spec.map (CommRingCat.ofHom i)) ∧ IsUnit ((n : ℕ) : B₀) := by
  classical
  have hn0' : n ≠ 0 := by rintro rfl; simp at hn
  have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast hn0'

  let B₀ := Localization.Away (n : ℤ)
  have hM : Submonoid.powers (n : ℤ) ≤ nonZeroDivisors ℤ := powers_le_nonZeroDivisors_of_noZeroDivisors hn0
  haveI : IsDomain B₀ := IsLocalization.isDomain_localization hM
  haveI : IsDedekindDomain B₀ := IsLocalization.isDedekindDomain ℤ hM B₀
  have hnO : IsUnit (Int.castRingHom 𝒪 (n : ℤ)) := by simpa using hn
  let i : B₀ →+* 𝒪 := Localization.awayLift (Int.castRingHom 𝒪) (n : ℤ) hnO
  have hi_alg : ∀ z : ℤ, i (algebraMap ℤ B₀ z) = (z : 𝒪) := fun z => by
    simp [i, Localization.awayLift, IsLocalization.Away.lift, IsLocalization.lift_eq]

  have hinj : Function.Injective i := by
    intro x y hxy
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers (n : ℤ)) x
    obtain ⟨⟨b, t⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers (n : ℤ)) y
    rw [IsLocalization.mk'_eq_iff_eq]

    have ha := congrArg (fun w => w * i (algebraMap ℤ B₀ s) * i (algebraMap ℤ B₀ t)) hxy
    simp only at ha
    have e1 : i (IsLocalization.mk' B₀ a s) * i (algebraMap ℤ B₀ ↑s) = i (algebraMap ℤ B₀ a) := by
      rw [← map_mul, IsLocalization.mk'_spec]
    have e2 : i (IsLocalization.mk' B₀ b t) * i (algebraMap ℤ B₀ ↑t) = i (algebraMap ℤ B₀ b) := by
      rw [← map_mul, IsLocalization.mk'_spec]
    have : i (algebraMap ℤ B₀ a) * i (algebraMap ℤ B₀ ↑t) = i (algebraMap ℤ B₀ b) * i (algebraMap ℤ B₀ ↑s) := by
      calc i (algebraMap ℤ B₀ a) * i (algebraMap ℤ B₀ ↑t)
          = i (IsLocalization.mk' B₀ a s) * i (algebraMap ℤ B₀ ↑s) * i (algebraMap ℤ B₀ ↑t) := by rw [e1]
        _ = i (IsLocalization.mk' B₀ b t) * i (algebraMap ℤ B₀ ↑t) * i (algebraMap ℤ B₀ ↑s) := by rw [ha]; ring
        _ = i (algebraMap ℤ B₀ b) * i (algebraMap ℤ B₀ ↑s) := by rw [e2]
    rw [hi_alg, hi_alg, hi_alg, hi_alg] at this
    have : ((a * (t : ℤ) : ℤ) : 𝒪) = ((b * (s : ℤ) : ℤ) : 𝒪) := by push_cast; exact this
    have hab := Int.cast_injective this
    congr 1
    linear_combination hab

  letI : Algebra B₀ 𝒪 := i.toAlgebra
  have hflat : Module.Flat B₀ 𝒪 := by
    rw [IsDedekindDomain.flat_iff_torsion_eq_bot, Submodule.eq_bot_iff]
    intro x hx
    obtain ⟨⟨a, ha⟩, hax⟩ := (Submodule.mem_torsion_iff x).1 hx
    change (a : B₀) • x = 0 at hax
    rw [Algebra.smul_def, mul_eq_zero] at hax
    rcases hax with h | h
    · exfalso
      have : (a : B₀) = 0 := hinj (by rw [map_zero]; exact h)
      exact nonZeroDivisors.ne_zero ha this
    · exact h
  refine ⟨B₀, inferInstance, inferInstance, i, ?_, ?_⟩
  · rw [HasRingHomProperty.Spec_iff (P := @Flat)]
    exact hflat
  · have : ((n : ℕ) : B₀) = algebraMap ℤ B₀ (n : ℤ) := by simp
    rw [this]; exact IsLocalization.Away.algebraMap_isUnit (n : ℤ)

end S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_of_isUnit_of_charZero
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_of_isUnit_of_charZero.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_isDedekindDomain_ringHom_flat_of_isUnit_of_charZero
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (n : ℕ) (hn : IsUnit ((n : ℕ) : 𝒪)) :
    ∃ (B₀ : Type) (_ : CommRing B₀) (_ : IsDedekindDomain B₀) (i : B₀ →+* 𝒪),
      Flat (Spec.map (CommRingCat.ofHom i)) ∧ IsUnit ((n : ℕ) : B₀) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_of_isUnit_of_charZero.solution

end
