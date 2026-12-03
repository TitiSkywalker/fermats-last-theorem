import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.IntegralClosure.IsIntegral.AlmostIntegral
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_X0
import Definitions.Def_GaloisRep_Flat
import Theorems.Thm_ModularCurve_transcendental_jq
import Theorems.Thm_GaloisRep_isDiscreteValuationRing_ratLocalizedAt
import Theorems.Thm_GaloisRep_isFractionRing_ratLocalizedAt
namespace P2MW.S_ModularCurve_mem_adjoin_jq_inv_of_isIntegral_and_exists_mul_eq

set_option linter.unusedSectionVars false
set_option autoImplicit false

noncomputable section

open Polynomial ModularCurve IntermediateField

namespace LevelOnePoleChart

local notation "Λ" => LaurentSeries ℚ

variable (p : ℕ) [hp : Fact p.Prime]

abbrev Zp : Type := ↥(GaloisRep.ratLocalizedAt p)

scoped instance : IsDiscreteValuationRing (Zp p) := GaloisRep.isDiscreteValuationRing_ratLocalizedAt p hp.out
scoped instance : IsFractionRing (Zp p) ℚ := GaloisRep.isFractionRing_ratLocalizedAt p

local notation "uΛ" => ((jq : LaurentSeries ℚ)⁻¹)

theorem uΛ_ne_zero : uΛ ≠ 0 := inv_ne_zero jq_ne_zero
theorem uΛ_mul_jq : uΛ * jq = 1 := inv_mul_cancel₀ jq_ne_zero

theorem algebraMap_Zp_eq (c : Zp p) : algebraMap (Zp p) Λ c = algebraMap ℚ Λ (c : ℚ) := by
  rw [HahnSeries.algebraMap_apply', HahnSeries.algebraMap_apply', PowerSeries.algebraMap_apply,
    PowerSeries.algebraMap_eq]
  rfl

theorem intCast_ne_zero_Λ {D : ℤ} (hD : D ≠ 0) : (D : Λ) ≠ 0 := by
  rw [show (D : Λ) = algebraMap ℚ Λ (D : ℚ) by rw [map_intCast]]
  exact (_root_.map_ne_zero _).mpr (by exact_mod_cast hD)

theorem coe_ratHom_eq (K : IntermediateField ℚ Λ) (f : ℚ →+* ↥K) (q : ℚ) :
    ((f q : ↥K) : Λ) = algebraMap ℚ Λ q := by
  rw [eq_ratCast f q, SubfieldClass.coe_ratCast, ← eq_ratCast (algebraMap ℚ Λ) q]

theorem exists_bivariate_of_isIntegral_adjoin {S : Type*} [CommRing S] [Algebra (Zp p) S] {s b : S}
    (h : IsIntegral ↥(Algebra.adjoin (Zp p) ({s} : Set S)) b) :
    ∃ P : Polynomial (Polynomial (Zp p)), P.Monic ∧ P.eval₂ (aeval (R := Zp p) s).toRingHom b = 0 := by
  obtain ⟨Q, hQm, hQ⟩ := h
  set Q' : Polynomial S := Q.map (algebraMap ↥(Algebra.adjoin (Zp p) ({s} : Set S)) S) with hQ'
  have hQ'm : Q'.Monic := hQm.map _
  have hlifts : Q' ∈ Polynomial.lifts (aeval (R := Zp p) s).toRingHom := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    rw [hQ', Polynomial.coeff_map]
    have hmem : ((Q.coeff n : ↥(Algebra.adjoin (Zp p) ({s} : Set S))) : S)
        ∈ (aeval (R := Zp p) s).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact (Q.coeff n).2
    obtain ⟨q, hq⟩ := hmem
    exact ⟨q, hq⟩
  obtain ⟨P, hPmap, -, hPm⟩ := Polynomial.lifts_and_natDegree_eq_and_monic hlifts hQ'm
  refine ⟨P, hPm, ?_⟩
  rw [Polynomial.eval₂_eq_eval_map, hPmap, hQ', Polynomial.eval_map, hQ]

theorem exists_clear (r : ℚ[X]) : ∃ D : ℤ, D ≠ 0 ∧ ∃ g : (Zp p)[X],
    aeval uΛ g = (D : Λ) * uΛ ^ r.natDegree * aeval jq r := by
  set n := r.natDegree with hn
  set D : ℤ := ∏ i ∈ Finset.range (n + 1), ((r.coeff i).den : ℤ) with hD
  have hD0 : D ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => by exact_mod_cast (r.coeff i).den_ne_zero
  have hint : ∀ i ∈ Finset.range (n + 1), ∃ z : ℤ, (D : ℚ) * r.coeff i = z := by
    intro i hi
    obtain ⟨D', hD'⟩ : ((r.coeff i).den : ℤ) ∣ D := Finset.dvd_prod_of_mem _ hi
    refine ⟨D' * (r.coeff i).num, ?_⟩
    rw [hD']
    push_cast
    rw [← Rat.mul_den_eq_num (r.coeff i)]
    ring
  choose! z hz using hint
  refine ⟨D, hD0, ∑ i ∈ Finset.range (n + 1), Polynomial.C ((z i : ℤ) : Zp p) * X ^ (n - i), ?_⟩
  have hju : ∀ i ≤ n, uΛ ^ n * jq ^ i = uΛ ^ (n - i) := by
    intro i hi
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hi
    rw [hk, Nat.add_sub_cancel_left, pow_add, mul_assoc, mul_comm (uΛ ^ k), ← mul_assoc, ← mul_pow,
      uΛ_mul_jq, one_pow, one_mul]
  rw [map_sum, aeval_eq_sum_range (p := r), Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  rw [map_mul, map_pow, aeval_X, aeval_C, Algebra.smul_def,
    show (D : Λ) * uΛ ^ n * (algebraMap ℚ Λ (r.coeff i) * jq ^ i)
      = ((D : Λ) * algebraMap ℚ Λ (r.coeff i)) * (uΛ ^ n * jq ^ i) by ring, hju i hi']
  congr 1
  rw [algebraMap_Zp_eq, show (D : Λ) = algebraMap ℚ Λ (D : ℚ) by rw [map_intCast], ← map_mul, hz i hi]
  simp

theorem jq_mem_K1 : jq ∈ ℚ⟮jq⟯ := IntermediateField.mem_adjoin_simple_self ℚ jq
theorem uΛ_mem_K1 : uΛ ∈ ℚ⟮jq⟯ := (ℚ⟮jq⟯).inv_mem jq_mem_K1

theorem transcendental_uΛ : Transcendental ℚ uΛ := by
  intro h
  have : IsAlgebraic ℚ jq := by
    have h2 := h.inv
    rwa [inv_inv] at h2
  exact ModularCurve.transcendental_jq this

theorem aeval_uΛ_injective : Function.Injective (aeval (R := Zp p) uΛ) := by
  intro f g hfg
  have hinjQ : Function.Injective (aeval (R := ℚ) uΛ) := transcendental_iff_injective.mp transcendental_uΛ
  have hmap : ∀ f : (Zp p)[X], aeval uΛ (f.map (algebraMap (Zp p) ℚ)) = aeval uΛ f := fun f => by
    rw [aeval_def, eval₂_map, aeval_def]
    exact congrArg (fun φ => eval₂ φ uΛ f) (RingHom.ext fun c => (algebraMap_Zp_eq p c).symm)
  have h1 : aeval uΛ (f.map (algebraMap (Zp p) ℚ)) = aeval uΛ (g.map (algebraMap (Zp p) ℚ)) := by
    rw [hmap, hmap]; exact hfg
  exact Polynomial.map_injective _ Subtype.coe_injective (hinjQ h1)

def uK1 : ↥ℚ⟮jq⟯ := ⟨uΛ, uΛ_mem_K1⟩

theorem coe_aeval_uK1 (f : (Zp p)[X]) : ((aeval uK1 f : ↥ℚ⟮jq⟯) : Λ) = aeval uΛ f := by
  rw [aeval_def, aeval_def, show ((eval₂ (algebraMap (Zp p) ↥ℚ⟮jq⟯) uK1 f : ↥ℚ⟮jq⟯) : Λ)
    = (algebraMap ↥ℚ⟮jq⟯ Λ) (eval₂ (algebraMap (Zp p) ↥ℚ⟮jq⟯) uK1 f) from rfl, hom_eval₂]
  congr 1
  refine RingHom.ext fun r => ?_
  rw [RingHom.comp_apply, algebraMap_Zp_eq]
  change ((algebraMap ℚ ↥ℚ⟮jq⟯ (r : ℚ) : ↥ℚ⟮jq⟯) : Λ) = algebraMap ℚ Λ (r : ℚ)
  exact coe_ratHom_eq _ _ _

theorem isFractionRing_K1 :
    @IsFractionRing (Zp p)[X] _ ↥ℚ⟮jq⟯ _ (aeval (R := Zp p) uK1).toRingHom.toAlgebra := by
  letI : Algebra (Zp p)[X] ↥ℚ⟮jq⟯ := (aeval (R := Zp p) uK1).toRingHom.toAlgebra
  have halg : ∀ f : (Zp p)[X], ((algebraMap (Zp p)[X] ↥ℚ⟮jq⟯ f : ↥ℚ⟮jq⟯) : Λ) = aeval uΛ f :=
    fun f => by change ((aeval uK1 f : ↥ℚ⟮jq⟯) : Λ) = _; exact coe_aeval_uK1 p f
  have hinj : Function.Injective (algebraMap (Zp p)[X] ↥ℚ⟮jq⟯) := by
    intro f g hfg
    apply aeval_uΛ_injective p
    rw [← halg, ← halg, hfg]
  haveI : FaithfulSMul (Zp p)[X] ↥ℚ⟮jq⟯ := (faithfulSMul_iff_algebraMap_injective _ _).mpr hinj
  refine IsFractionRing.of_field _ _ fun x => ?_
  obtain ⟨r, r', hxr⟩ := (IntermediateField.mem_adjoin_simple_iff ℚ (x : Λ)).mp x.2
  by_cases h0 : aeval jq r' = 0
  · refine ⟨0, 1, Subtype.ext ?_⟩
    rw [map_zero, map_one, div_one, ZeroMemClass.coe_zero, hxr, h0, div_zero]
  obtain ⟨D, hD, g, hg⟩ := exists_clear p r
  obtain ⟨D', hD', g', hg'⟩ := exists_clear p r'
  refine ⟨g * (Polynomial.C (D' : Zp p) * X ^ r'.natDegree), Polynomial.C (D : Zp p) * X ^ r.natDegree * g',
    Subtype.ext ?_⟩
  rw [IntermediateField.coe_div, halg, halg]
  simp only [map_mul, map_pow, aeval_X, map_intCast, hg, hg']
  have h1 : (D : Λ) ≠ 0 := intCast_ne_zero_Λ hD
  have h2 : (D' : Λ) ≠ 0 := intCast_ne_zero_Λ hD'
  have h3 : jq ≠ 0 := jq_ne_zero
  rw [hxr]
  field_simp

theorem exists_eq_aeval_of_isIntegral {x : Λ} (hxK : x ∈ ℚ⟮jq⟯)
    (hx : IsIntegral ↥(Algebra.adjoin (Zp p) ({uΛ} : Set Λ)) x) :
    ∃ f : (Zp p)[X], x = aeval uΛ f := by
  letI : Algebra (Zp p)[X] ↥ℚ⟮jq⟯ := (aeval (R := Zp p) uK1).toRingHom.toAlgebra
  haveI : IsFractionRing (Zp p)[X] ↥ℚ⟮jq⟯ := isFractionRing_K1 p
  have halg : ∀ f : (Zp p)[X], ((algebraMap (Zp p)[X] ↥ℚ⟮jq⟯ f : ↥ℚ⟮jq⟯) : Λ) = aeval uΛ f :=
    fun f => by change ((aeval uK1 f : ↥ℚ⟮jq⟯) : Λ) = _; exact coe_aeval_uK1 p f
  obtain ⟨Q, hQm, hQ⟩ := exists_bivariate_of_isIntegral_adjoin p hx
  have hint : IsIntegral (Zp p)[X] (⟨x, hxK⟩ : ↥ℚ⟮jq⟯) := by
    refine ⟨Q, hQm, ?_⟩
    apply Subtype.coe_injective
    change (algebraMap ↥ℚ⟮jq⟯ Λ) (Q.eval₂ (algebraMap (Zp p)[X] ↥ℚ⟮jq⟯) ⟨x, hxK⟩) = ((0 : ↥ℚ⟮jq⟯) : Λ)
    rw [Polynomial.hom_eval₂, ZeroMemClass.coe_zero, ← hQ]
    congr 1
    exact RingHom.ext fun f => halg f
  obtain ⟨f, hf⟩ := (IsIntegrallyClosed.isIntegral_iff (R := (Zp p)[X]) (K := ↥ℚ⟮jq⟯)).mp hint
  refine ⟨f, ?_⟩
  have := congrArg (fun z : ↥ℚ⟮jq⟯ => (z : Λ)) hf
  simp only at this
  rw [halg] at this
  exact this.symm

theorem main :
    (∀ x : Λ, x ∈ ℚ⟮jq⟯ →
      IsIntegral ↥(Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ)) x →
      x ∈ Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ)) ∧
    (∀ x : Λ, x ∈ ℚ⟮jq⟯ →
      ∃ b ∈ Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ), ∃ s ∈ Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ),
        s ≠ 0 ∧ s * x = b) := by
  refine ⟨fun x hxK hx => ?_, fun x hx => ?_⟩
  · obtain ⟨f, rfl⟩ := exists_eq_aeval_of_isIntegral p hxK hx
    exact Polynomial.aeval_mem_adjoin_singleton _ _
  · obtain ⟨r, r', hxr⟩ := (IntermediateField.mem_adjoin_simple_iff ℚ x).mp hx
    by_cases h0 : aeval jq r' = 0
    · refine ⟨0, Subalgebra.zero_mem _, 1, Subalgebra.one_mem _, one_ne_zero, ?_⟩
      rw [hxr, h0, div_zero, mul_zero]
    obtain ⟨D, hD, g, hg⟩ := exists_clear p r
    obtain ⟨D', hD', g', hg'⟩ := exists_clear p r'
    have hDmem : ∀ (D : ℤ) (n : ℕ), (D : Λ) * uΛ ^ n ∈ Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ) := by
      intro D n
      refine Subalgebra.mul_mem _ ?_ (Subalgebra.pow_mem _ (Algebra.subset_adjoin (Set.mem_singleton _)) _)
      have := Subalgebra.algebraMap_mem (Algebra.adjoin (Zp p) ({jq⁻¹} : Set Λ)) (D : Zp p)
      rwa [map_intCast] at this
    refine ⟨aeval uΛ g * ((D' : Λ) * uΛ ^ r'.natDegree), ?_, ((D : Λ) * uΛ ^ r.natDegree) * aeval uΛ g', ?_,
      ?_, ?_⟩
    · exact Subalgebra.mul_mem _ (Polynomial.aeval_mem_adjoin_singleton _ _) (hDmem _ _)
    · exact Subalgebra.mul_mem _ (hDmem _ _) (Polynomial.aeval_mem_adjoin_singleton _ _)
    · rw [hg']
      exact mul_ne_zero (mul_ne_zero (intCast_ne_zero_Λ hD) (pow_ne_zero _ uΛ_ne_zero))
        (mul_ne_zero (mul_ne_zero (intCast_ne_zero_Λ hD') (pow_ne_zero _ uΛ_ne_zero)) h0)
    · have h3 : jq ≠ 0 := jq_ne_zero
      have h1 : (D : Λ) ≠ 0 := intCast_ne_zero_Λ hD
      have h2 : (D' : Λ) ≠ 0 := intCast_ne_zero_Λ hD'
      rw [hxr, hg, hg']
      field_simp

end LevelOnePoleChart
p2m_reactivate "P2MW.S_ModularCurve_mem_adjoin_jq_inv_of_isIntegral_and_exists_mul_eq.LevelOnePoleChart"

open ModularCurve IntermediateField in
theorem solution (p : ℕ) [Fact p.Prime] :
    (∀ x : LaurentSeries ℚ, x ∈ ℚ⟮jq⟯ →
      IsIntegral ↥(Algebra.adjoin ↥(GaloisRep.ratLocalizedAt p) ({jq⁻¹} : Set (LaurentSeries ℚ))) x →
      x ∈ Algebra.adjoin ↥(GaloisRep.ratLocalizedAt p) ({jq⁻¹} : Set (LaurentSeries ℚ))) ∧
    (∀ x : LaurentSeries ℚ, x ∈ ℚ⟮jq⟯ →
      ∃ b ∈ Algebra.adjoin ↥(GaloisRep.ratLocalizedAt p) ({jq⁻¹} : Set (LaurentSeries ℚ)),
      ∃ s ∈ Algebra.adjoin ↥(GaloisRep.ratLocalizedAt p) ({jq⁻¹} : Set (LaurentSeries ℚ)),
        s ≠ 0 ∧ s * x = b) :=
  LevelOnePoleChart.main p
