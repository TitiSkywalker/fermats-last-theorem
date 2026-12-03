import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_exists_monoidHom_generalLinearGroup_eq_ofAdd_iff_of_irreducible

set_option autoImplicit false

namespace Blk407V

def Rep {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] (x : K₀) (n : ℤ) : Prop :=
  ∃ u : 𝒪ˣ, x = algebraMap 𝒪 K₀ (u : 𝒪) * (algebraMap 𝒪 K₀ π) ^ n

theorem rep_exists {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {π : 𝒪}
    {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀] (hπ : Irreducible π) (x : K₀) (hx : x ≠ 0) : ∃ n : ℤ, Rep π K₀ x n := by
  have hAinj : Function.Injective (algebraMap 𝒪 K₀) := IsFractionRing.injective 𝒪 K₀
  have hπ0 : algebraMap 𝒪 K₀ π ≠ 0 := (map_ne_zero_iff _ hAinj).mpr hπ.ne_zero
  obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := 𝒪) x
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
  have ha : a ≠ 0 := by
    rintro rfl; exact hx (by simp)
  obtain ⟨i, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible ha hπ
  obtain ⟨j, w, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hb0 hπ
  refine ⟨(i : ℤ) - j, u * w⁻¹, ?_⟩
  have hw0 : algebraMap 𝒪 K₀ (w : 𝒪) ≠ 0 := (map_ne_zero_iff _ hAinj).mpr w.ne_zero
  have hwinv : algebraMap 𝒪 K₀ ((w⁻¹ : 𝒪ˣ) : 𝒪) = (algebraMap 𝒪 K₀ (w : 𝒪))⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    rw [← map_mul, Units.inv_mul, map_one]
  rw [map_mul, map_mul, map_pow, map_pow, Units.val_mul, map_mul, hwinv, zpow_sub₀ hπ0, zpow_natCast, zpow_natCast]
  field_simp

theorem rep_unique {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {π : 𝒪}
    {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀] (hπ : Irreducible π) {x : K₀} {n n' : ℤ} (h : Rep π K₀ x n) (h' : Rep π K₀ x n') : n = n' := by
  have hAinj : Function.Injective (algebraMap 𝒪 K₀) := IsFractionRing.injective 𝒪 K₀
  have hπ0 : algebraMap 𝒪 K₀ π ≠ 0 := (map_ne_zero_iff _ hAinj).mpr hπ.ne_zero
  obtain ⟨u, hu⟩ := h
  obtain ⟨u', hu'⟩ := h'

  obtain ⟨k, hk, hk'⟩ : ∃ k : ℤ, 0 ≤ n + k ∧ 0 ≤ n' + k := ⟨|n| + |n'|, by
    constructor <;> cases abs_cases n <;> cases abs_cases n' <;> omega⟩
  have key : algebraMap 𝒪 K₀ (u : 𝒪) * (algebraMap 𝒪 K₀ π) ^ (n + k) =
      algebraMap 𝒪 K₀ (u' : 𝒪) * (algebraMap 𝒪 K₀ π) ^ (n' + k) := by
    rw [zpow_add₀ hπ0, zpow_add₀ hπ0, ← mul_assoc, ← mul_assoc, ← hu, ← hu']
  lift n + k to ℕ using hk with a ha
  lift n' + k to ℕ using hk' with a' ha'
  rw [zpow_natCast, zpow_natCast, ← map_pow, ← map_pow, ← map_mul, ← map_mul] at key
  have := IsDiscreteValuationRing.unit_mul_pow_congr_pow hπ hπ u u' a a' (hAinj key)
  omega

theorem rep_mul {𝒪 : Type} [CommRing 𝒪] {π : 𝒪} {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] [IsDomain 𝒪] [IsFractionRing 𝒪 K₀] {x y : K₀} {n n' : ℤ} (hπ : Irreducible π) (h : Rep π K₀ x n) (h' : Rep π K₀ y n') :
    Rep π K₀ (x * y) (n + n') := by
  have hAinj : Function.Injective (algebraMap 𝒪 K₀) := IsFractionRing.injective 𝒪 K₀
  have hπ0 : algebraMap 𝒪 K₀ π ≠ 0 := (map_ne_zero_iff _ hAinj).mpr hπ.ne_zero
  obtain ⟨u, rfl⟩ := h
  obtain ⟨u', rfl⟩ := h'
  refine ⟨u * u', ?_⟩
  rw [Units.val_mul, map_mul, zpow_add₀ hπ0]; ring

theorem rep_one {𝒪 : Type} [CommRing 𝒪] {π : 𝒪} {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] : Rep π K₀ (1 : K₀) 0 := ⟨1, by simp⟩

end Blk407V

open Blk407V in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (m : Type) [Fintype m] [DecidableEq m] :
    ∃ vdet : Matrix.GeneralLinearGroup m K₀ →* Multiplicative ℤ,
      ∀ (g : Matrix.GeneralLinearGroup m K₀) (n : ℤ), vdet g = Multiplicative.ofAdd n ↔
        ∃ u : 𝒪ˣ, (Matrix.GeneralLinearGroup.det g : K₀) = algebraMap 𝒪 K₀ (u : 𝒪) * (algebraMap 𝒪 K₀ π) ^ n := by
  classical
  haveI := hdvr

  have hex : ∀ x : K₀ˣ, ∃ n : ℤ, Rep π K₀ (x : K₀) n := fun x => rep_exists hπ (x : K₀) x.ne_zero
  let v : K₀ˣ → ℤ := fun x => (hex x).choose
  have hv : ∀ x : K₀ˣ, Rep π K₀ (x : K₀) (v x) := fun x => (hex x).choose_spec
  have hv_iff : ∀ (x : K₀ˣ) (n : ℤ), v x = n ↔ Rep π K₀ (x : K₀) n :=
    fun x n => ⟨fun h => h ▸ hv x, fun h => rep_unique hπ (hv x) h⟩
  let vK : K₀ˣ →* Multiplicative ℤ :=
    { toFun := fun x => Multiplicative.ofAdd (v x)
      map_one' := by
        show Multiplicative.ofAdd (v 1) = Multiplicative.ofAdd 0
        rw [(hv_iff 1 0).mpr (by simpa using (rep_one : Rep π K₀ (1 : K₀) 0))]
      map_mul' := fun x y => by
        show Multiplicative.ofAdd (v (x * y)) = Multiplicative.ofAdd (v x) * Multiplicative.ofAdd (v y)
        rw [← ofAdd_add, (hv_iff (x * y) (v x + v y)).mpr (by simpa using rep_mul hπ (hv x) (hv y))] }
  refine ⟨vK.comp Matrix.GeneralLinearGroup.det, fun g n => ?_⟩
  show Multiplicative.ofAdd (v (Matrix.GeneralLinearGroup.det g)) = Multiplicative.ofAdd n ↔ _
  rw [Multiplicative.ofAdd.injective.eq_iff]
  exact hv_iff _ n

end S_CerednikDrinfeld_exists_monoidHom_generalLinearGroup_eq_ofAdd_iff_of_irreducible
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_exists_monoidHom_generalLinearGroup_eq_ofAdd_iff_of_irreducible.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.exists_monoidHom_generalLinearGroup_eq_ofAdd_iff_of_irreducible
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (m : Type) [Fintype m] [DecidableEq m] :
    ∃ vdet : Matrix.GeneralLinearGroup m K₀ →* Multiplicative ℤ,
      ∀ (g : Matrix.GeneralLinearGroup m K₀) (n : ℤ), vdet g = Multiplicative.ofAdd n ↔
        ∃ u : 𝒪ˣ, (Matrix.GeneralLinearGroup.det g : K₀) = algebraMap 𝒪 K₀ (u : 𝒪) * (algebraMap 𝒪 K₀ π) ^ n := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_exists_monoidHom_generalLinearGroup_eq_ofAdd_iff_of_irreducible.solution

end
