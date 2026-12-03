import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_forall_mem_iff_of_forall_eq_of_agree

set_option autoImplicit false

open IsLocalRing

theorem solution
    {K₁ K T F : Type*} [Field K₁] [Field K] [Field T] [Field F]
    [Algebra K₁ K] [Algebra K₁ T] [Algebra K F] [Algebra T F] [Algebra K₁ F]
    [IsScalarTower K₁ K F] [IsScalarTower K₁ T F]
    (A : ValuationSubring K) (V : ValuationSubring T)
    (hagree : ∀ x : K₁, algebraMap K₁ K x ∈ A ↔ algebraMap K₁ T x ∈ V)
    (hU : ∀ A' : ValuationSubring K, (∀ x : K₁, algebraMap K₁ K x ∈ A' ↔ algebraMap K₁ K x ∈ A) → A' = A) :
    ∃ O : ValuationSubring F,
      (∀ t : T, algebraMap T F t ∈ O ↔ t ∈ V) ∧ (∀ k : K, algebraMap K F k ∈ O ↔ k ∈ A) := by
  classical

  let Vloc : LocalSubring F := LocalSubring.map (algebraMap T F) V.toLocalSubring
  have hVloc : Vloc.toSubring = V.toSubring.map (algebraMap T F) := LocalSubring.map_toSubring _ _
  obtain ⟨O, hO⟩ := Vloc.exists_le_valuationSubring
  obtain ⟨hle, hloc⟩ := hO
  have hmemloc : ∀ v : T, v ∈ V → algebraMap T F v ∈ Vloc.toSubring := fun v hv => by
    rw [hVloc]; exact Subring.mem_map.2 ⟨v, hv, rfl⟩
  have hVF : ∀ v : T, v ∈ V → algebraMap T F v ∈ O := fun v hv => hle (hmemloc v hv)

  have hunitV : ∀ (v : T) (hv : v ∈ V), IsUnit (⟨algebraMap T F v, hmemloc v hv⟩ : ↥Vloc.toSubring) →
      IsUnit (⟨v, hv⟩ : ↥V) := by
    intro v hv hu
    obtain ⟨w, hw⟩ := isUnit_iff_exists_inv.1 hu
    have hw2 : (w : F) ∈ V.toSubring.map (algebraMap T F) := by rw [← hVloc]; exact w.2
    obtain ⟨w', hw'V, hw'⟩ := Subring.mem_map.1 hw2
    refine isUnit_iff_exists_inv.2 ⟨⟨w', hw'V⟩, Subtype.ext ?_⟩
    apply (algebraMap T F).injective
    have h := congrArg Subtype.val hw
    change algebraMap T F v * (w : F) = 1 at h
    change algebraMap T F (v * w') = algebraMap T F 1
    rw [map_mul, map_one, hw']
    exact h

  have hT : ∀ t : T, algebraMap T F t ∈ O ↔ t ∈ V := by
    intro t
    refine ⟨fun ht => ?_, fun ht => hVF t ht⟩
    by_contra htV
    have ht0 : t ≠ 0 := fun h => htV (h ▸ V.zero_mem)
    have hinv : t⁻¹ ∈ V := (V.mem_or_inv_mem t).resolve_left htV

    have hnu : ¬ IsUnit (⟨t⁻¹, hinv⟩ : ↥V) := by
      intro hu
      apply htV
      obtain ⟨w, hw⟩ := isUnit_iff_exists_inv.1 hu
      have h := congrArg Subtype.val hw
      change t⁻¹ * (w : T) = 1 at h
      have : (w : T) = t := by
        rw [← mul_inv_cancel₀ (inv_ne_zero ht0)] at h
        have := mul_left_cancel₀ (inv_ne_zero ht0) h
        rw [this, inv_inv]
      rw [← this]; exact w.2

    have hnuO : ¬ IsUnit (Subring.inclusion hle ⟨algebraMap T F t⁻¹, hmemloc _ hinv⟩) :=
      fun hu => hnu (hunitV _ hinv (IsLocalHom.map_nonunit _ hu))
    apply hnuO
    refine isUnit_iff_exists_inv.2 ⟨⟨algebraMap T F t, ht⟩, Subtype.ext ?_⟩
    change algebraMap T F t⁻¹ * algebraMap T F t = 1
    rw [← map_mul, inv_mul_cancel₀ ht0, map_one]

  have hK : O.comap (algebraMap K F) = A := by
    apply hU
    intro x
    rw [ValuationSubring.mem_comap, ← IsScalarTower.algebraMap_apply K₁ K F,
      IsScalarTower.algebraMap_apply K₁ T F, hT, hagree]
  refine ⟨O, hT, fun k => ?_⟩
  rw [← ValuationSubring.mem_comap (A := O) (f := algebraMap K F), hK]

end S_ValuationSubring_exists_forall_mem_iff_of_forall_eq_of_agree
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_forall_mem_iff_of_forall_eq_of_agree.lean
section
set_option autoImplicit false

open IsLocalRing

theorem ValuationSubring.exists_forall_mem_iff_of_forall_eq_of_agree
    {K₁ K T F : Type*} [Field K₁] [Field K] [Field T] [Field F]
    [Algebra K₁ K] [Algebra K₁ T] [Algebra K F] [Algebra T F] [Algebra K₁ F]
    [IsScalarTower K₁ K F] [IsScalarTower K₁ T F]
    (A : ValuationSubring K) (V : ValuationSubring T)
    (hagree : ∀ x : K₁, algebraMap K₁ K x ∈ A ↔ algebraMap K₁ T x ∈ V)
    (hU : ∀ A' : ValuationSubring K, (∀ x : K₁, algebraMap K₁ K x ∈ A' ↔ algebraMap K₁ K x ∈ A) → A' = A) :
    ∃ O : ValuationSubring F,
      (∀ t : T, algebraMap T F t ∈ O ↔ t ∈ V) ∧ (∀ k : K, algebraMap K F k ∈ O ↔ k ∈ A) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_forall_mem_iff_of_forall_eq_of_agree.solution

end
