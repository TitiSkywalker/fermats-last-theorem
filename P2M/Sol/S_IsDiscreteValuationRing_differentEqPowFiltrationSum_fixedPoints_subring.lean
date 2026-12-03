import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib
import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroup
import Definitions.Def_Mathlib_RingTheory_Invariant_FixedSubringLocal
import Definitions.Def_Mathlib_RingTheory_Invariant_FixedSubringGaloisGroup
import Definitions.Def_DifferentFiltrationFormula
import Definitions.Def_DifferentFiltrationMonogenicDischarge
import P2M.Sol.S_FixedPoints_isDiscreteValuationRing_subring
import P2M.Sol.S_IsDiscreteValuationRing_exists_adjoin_singleton_eq_top_of_isSeparable_residueField
namespace P2MW.S_IsDiscreteValuationRing_differentEqPowFiltrationSum_fixedPoints_subring

set_option autoImplicit false

p2m_open "IsLocalRing~exists_lowerRamificationGroup_eq_bot Polynomial"

attribute [local instance] FractionRing.liftAlgebra FractionRing.isScalarTower_liftAlgebra

namespace IsDiscreteValuationRing
p2m_export "IsDiscreteValuationRing" "maximalIdeal addVal_eq_zero_of_unit addVal addVal_le_iff_dvd eq_unit_mul_pow_irreducible exists_irreducible addVal_pow addVal_uniformizer not_a_field addVal_eq_top_iff addVal_zero addVal_mul exists_adjoin_singleton_eq_top_of_isSeparable_residueField"
namespace TraceValSol
p2m_open "IsDiscreteValuationRing~exists_lowerRamificationGroup_eq_bot~mem_maximalIdeal_pow_iff_le_addVal"

section dvr
variable {B : Type*} [CommRing B] [IsDomain B] [IsDiscreteValuationRing B]

theorem mem_maximalIdeal_pow_iff_le_addVal (y : B) (n : ℕ) :
    y ∈ IsLocalRing.maximalIdeal B ^ n ↔ (n : ℕ∞) ≤ IsDiscreteValuationRing.addVal B y := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible B
  rw [hϖ.maximalIdeal_eq, Ideal.span_singleton_pow, Ideal.mem_span_singleton,
    ← IsDiscreteValuationRing.addVal_le_iff_dvd, IsDiscreteValuationRing.addVal_pow,
    IsDiscreteValuationRing.addVal_uniformizer hϖ, nsmul_one]

theorem span_singleton_eq_maximalIdeal_pow_of_addVal_eq {y : B} {n : ℕ}
    (h : IsDiscreteValuationRing.addVal B y = n) : Ideal.span {y} = IsLocalRing.maximalIdeal B ^ n := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible B
  have hy0 : y ≠ 0 := by
    intro h0
    rw [h0, IsDiscreteValuationRing.addVal_zero] at h
    exact ENat.top_ne_coe _ h
  obtain ⟨k, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hy0 hϖ
  have hk : k = n := by
    rw [IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_pow,
      IsDiscreteValuationRing.addVal_uniformizer hϖ, nsmul_one,
      IsDiscreteValuationRing.addVal_eq_zero_of_unit, zero_add] at h
    exact_mod_cast h
  subst hk
  rw [Ideal.span_singleton_mul_left_unit u.isUnit, hϖ.maximalIdeal_eq, Ideal.span_singleton_pow]

end dvr

section action
variable {B : Type*} [CommRing B] {G : Type*} [Group G] [MulSemiringAction G B]
variable {A : Type*} [CommRing A] [Algebra A B] [SMulCommClass G A B]

theorem smul_sub_mem_span_of_adjoin_eq_top {θ : B} (hθ : Algebra.adjoin A {θ} = ⊤) (σ : G) (z : B) :
    σ • z - z ∈ Ideal.span {σ • θ - θ} := by
  have hz : z ∈ Algebra.adjoin A {θ} := hθ ▸ Algebra.mem_top
  induction hz using Algebra.adjoin_induction with
  | mem y hy =>
    rw [Set.mem_singleton_iff] at hy
    subst hy
    exact Ideal.subset_span rfl
  | algebraMap a =>
    rw [smul_algebraMap, sub_self]
    exact Ideal.zero_mem _
  | add y w _ _ hy hw =>
    rw [smul_add, add_sub_add_comm]
    exact Ideal.add_mem _ hy hw
  | mul y w _ _ hy hw =>
    have : σ • (y * w) - y * w = (σ • y) * (σ • w - w) + (σ • y - y) * w := by
      rw [smul_mul']
      ring
    rw [this]
    exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hw) (Ideal.mul_mem_right _ _ hy)

theorem smul_eq_self_of_adjoin_eq_top {θ : B} (hθ : Algebra.adjoin A {θ} = ⊤) {σ : G} (hσ : σ • θ = θ)
    (z : B) : σ • z = z := by
  have h := smul_sub_mem_span_of_adjoin_eq_top (A := A) hθ σ z
  rw [hσ, sub_self, Ideal.span_singleton_eq_bot.mpr rfl, Ideal.mem_bot, sub_eq_zero] at h
  exact h

end action

section jump
variable {B : Type*} [CommRing B] [IsDomain B] [IsDiscreteValuationRing B]
variable {G : Type*} [Group G] [MulSemiringAction G B]
variable {A : Type*} [CommRing A] [Algebra A B] [SMulCommClass G A B]

end jump

section split
variable {A : Type*} [CommRing A] [IsDomain A] [IsIntegrallyClosed A]
variable {B : Type*} [CommRing B] [IsDomain B] [Algebra A B] [NoZeroSMulDivisors A B]
variable {G : Type*} [Group G] [Fintype G] [MulSemiringAction G B] [SMulCommClass G A B] [FaithfulSMul G B]
  [Algebra.IsInvariant A B G]

theorem map_minpoly_eq_prod_X_sub_C_smul {θ : B} (hθB : Algebra.adjoin A {θ} = ⊤) (hθint : IsIntegral A θ) :
    (minpoly A θ).map (algebraMap A B) = ∏ σ : G, (X - C (σ • θ)) := by
  classical
  have hinjθ : Function.Injective fun σ : G => σ • θ := by
    intro σ τ hστ
    simp only at hστ
    have h1 : (τ⁻¹ * σ) • θ = θ := by rw [mul_smul, hστ, inv_smul_smul]
    have hall : ∀ z : B, (τ⁻¹ * σ) • z = z := smul_eq_self_of_adjoin_eq_top (A := A) hθB h1
    have h2 : τ⁻¹ * σ = 1 :=
      FaithfulSMul.eq_of_smul_eq_smul (α := B) fun z => by rw [hall z, one_smul]
    exact (inv_mul_eq_one.mp h2).symm
  obtain ⟨p, hpmap, -, hpmonic⟩ := Polynomial.lifts_and_natDegree_eq_and_monic
    (Algebra.IsInvariant.charpoly_mem_lifts A B G θ) (MulSemiringAction.monic_charpoly G θ)
  have h1 : minpoly A θ ∣ p := minpoly.isIntegrallyClosed_dvd hθint (by
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, hpmap, MulSemiringAction.eval_charpoly])
  have h1' : (minpoly A θ).map (algebraMap A B) ∣ ∏ σ : G, (X - C (σ • θ)) := by
    rw [← MulSemiringAction.charpoly_eq, ← hpmap]
    exact Polynomial.map_dvd _ h1
  have hne : (minpoly A θ).map (algebraMap A B) ≠ 0 := ((minpoly.monic hθint).map _).ne_zero
  have h2 : (∏ σ : G, (X - C (σ • θ))) ∣ (minpoly A θ).map (algebraMap A B) := by
    have hroots : ((Finset.univ : Finset G).val.map fun σ => σ • θ) ≤
        ((minpoly A θ).map (algebraMap A B)).roots := by
      rw [Multiset.le_iff_subset (Finset.univ.nodup.map hinjθ)]
      intro a ha
      obtain ⟨σ, -, rfl⟩ := Multiset.mem_map.mp ha
      rw [Polynomial.mem_roots hne, Polynomial.IsRoot.def, Polynomial.eval_map, ← Polynomial.aeval_def]
      exact MulSemiringAction.aeval_smul_minpoly σ θ
    have h3 := (Multiset.prod_X_sub_C_dvd_iff_le_roots hne _).mpr hroots
    rw [Multiset.map_map] at h3
    rw [Finset.prod_eq_multiset_prod]
    exact h3
  exact Polynomial.eq_of_monic_of_associated ((minpoly.monic hθint).map _)
    (Polynomial.monic_prod_of_monic _ _ fun σ _ => Polynomial.monic_X_sub_C _) (associated_of_dvd_dvd h1' h2)

end split

section generates
variable {A K L B : Type*} [CommRing A] [Field K] [CommRing B] [Field L]
variable [Algebra A K] [Algebra B L] [Algebra A B] [Algebra K L] [Algebra A L]
variable [IsScalarTower A K L] [IsScalarTower A B L] [IsDomain B] [IsFractionRing B L]

theorem adjoin_algebraMap_eq_top {θ : B} (hθB : Algebra.adjoin A {θ} = ⊤) (hθint : IsIntegral K (algebraMap B L θ)) :
    Algebra.adjoin K {algebraMap B L θ} = ⊤ := by
  apply top_le_iff.mp
  intro l _
  rw [← IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hθint.isAlgebraic, IntermediateField.mem_toSubalgebra]
  have hB : ∀ b : B, algebraMap B L b ∈ IntermediateField.adjoin K {algebraMap B L θ} := by
    intro b
    have hb : b ∈ Algebra.adjoin A {θ} := hθB ▸ Algebra.mem_top
    induction hb using Algebra.adjoin_induction with
    | mem y hy =>
      rw [Set.mem_singleton_iff] at hy
      subst hy
      exact IntermediateField.mem_adjoin_simple_self K _
    | algebraMap a =>
      rw [← IsScalarTower.algebraMap_apply, IsScalarTower.algebraMap_apply A K L]
      exact IntermediateField.algebraMap_mem _ _
    | add y w _ _ hy hw => rw [map_add]; exact add_mem hy hw
    | mul y w _ _ hy hw => rw [map_mul]; exact mul_mem hy hw
  obtain ⟨b, s, -, rfl⟩ := IsFractionRing.div_surjective (A := B) l
  exact div_mem (hB b) (hB s)

end generates

section trace
variable {A K L B : Type*} [CommRing A] [Field K] [CommRing B] [Field L]
variable [Algebra A K] [Algebra B L] [Algebra A B] [Algebra K L] [Algebra A L]
variable [IsScalarTower A K L] [IsScalarTower A B L]
variable [IsDomain A] [IsFractionRing A K] [FiniteDimensional K L] [Algebra.IsSeparable K L]
variable [IsIntegralClosure B A L] [IsIntegrallyClosed A] [IsDomain B] [IsDiscreteValuationRing B]
variable [IsFractionRing B L] [Module.IsTorsionFree A B]

end trace

section galsum

end galsum

end IsDiscreteValuationRing.TraceValSol

namespace IsDiscreteValuationRing
p2m_export "IsDiscreteValuationRing" "maximalIdeal addVal_eq_zero_of_unit addVal addVal_le_iff_dvd eq_unit_mul_pow_irreducible exists_irreducible addVal_pow addVal_uniformizer not_a_field addVal_eq_top_iff addVal_zero addVal_mul exists_adjoin_singleton_eq_top_of_isSeparable_residueField"
namespace HilbertDiff
p2m_open "IsDiscreteValuationRing~exists_lowerRamificationGroup_eq_bot~mem_maximalIdeal_pow_iff_le_addVal"

p2m_open "IsLocalRing~exists_lowerRamificationGroup_eq_bot P2MW.S_IsDiscreteValuationRing_differentEqPowFiltrationSum_fixedPoints_subring.IsDiscreteValuationRing.TraceValSol"

variable {B : Type*} [CommRing B] [IsDomain B] [IsDiscreteValuationRing B]
variable {G : Type*} [Group G] [MulSemiringAction G B]

theorem mem_lowerRamificationGroup_iff_of_adjoin_eq_top {A : Type*} [CommRing A] [Algebra A B] [SMulCommClass G A B]
    {θ : B} (hθ : Algebra.adjoin A {θ} = ⊤) (σ : G) (i : ℕ) :
    σ ∈ IsLocalRing.lowerRamificationGroup B G i ↔ σ • θ - θ ∈ IsLocalRing.maximalIdeal B ^ (i + 1) := by
  rw [IsLocalRing.mem_lowerRamificationGroup]
  refine ⟨fun h => h θ, fun h z => ?_⟩
  exact (Ideal.span_singleton_le_iff_mem _).mpr h (TraceValSol.smul_sub_mem_span_of_adjoin_eq_top hθ σ z)

theorem exists_lowerRamificationGroup_eq_bot [Finite G] [FaithfulSMul G B] :
    ∃ N : ℕ, IsLocalRing.lowerRamificationGroup B G N = ⊥ := by
  classical
  haveI : Fintype G := Fintype.ofFinite G

  have h1 : ∀ σ : G, σ ≠ 1 → ∃ n : ℕ, σ ∉ IsLocalRing.lowerRamificationGroup B G n := by
    intro σ hσ
    obtain ⟨x, hx⟩ : ∃ x : B, σ • x ≠ x := by
      by_contra h
      push Not at h
      exact hσ (FaithfulSMul.eq_of_smul_eq_smul (M := G) (α := B) fun x => by rw [h x, one_smul])
    have hne : σ • x - x ≠ 0 := sub_ne_zero.mpr hx
    obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (mt IsDiscreteValuationRing.addVal_eq_top_iff.mp hne)
    refine ⟨n, fun hmem => ?_⟩
    have := (TraceValSol.mem_maximalIdeal_pow_iff_le_addVal _ _).mp (IsLocalRing.mem_lowerRamificationGroup.mp hmem x)
    rw [← hn, Nat.cast_le] at this
    omega
  choose! n hn using h1
  refine ⟨Finset.univ.sup n, (Subgroup.eq_bot_iff_forall _).mpr fun σ hσ => ?_⟩
  by_contra hσ1
  exact hn σ hσ1 (IsLocalRing.lowerRamificationGroup_antitone (Finset.le_sup (Finset.mem_univ σ)) hσ)

theorem span_smul_sub_eq_pow_depthCount [Finite G] [FaithfulSMul G B]
    {A : Type*} [CommRing A] [Algebra A B] [SMulCommClass G A B]
    {θ : B} (hθ : Algebra.adjoin A {θ} = ⊤) {N : ℕ} (hN : IsLocalRing.lowerRamificationGroup B G N = ⊥)
    {σ : G} (hσ : σ ≠ 1) :
    Ideal.span {σ • θ - θ} = IsLocalRing.maximalIdeal B ^ lowerRamificationDepthCount B G N σ := by
  classical

  have hne : σ • θ - θ ≠ 0 := by
    intro h
    exact hσ (FaithfulSMul.eq_of_smul_eq_smul (M := G) (α := B) fun z => by
      rw [TraceValSol.smul_eq_self_of_adjoin_eq_top hθ (sub_eq_zero.mp h) z, one_smul])
  obtain ⟨d, hd⟩ := ENat.ne_top_iff_exists.mp (mt IsDiscreteValuationRing.addVal_eq_top_iff.mp hne)
  rw [TraceValSol.span_singleton_eq_maximalIdeal_pow_of_addVal_eq hd.symm]
  congr 1

  have key : ∀ i : ℕ, σ ∈ IsLocalRing.lowerRamificationGroup B G i ↔ i + 1 ≤ d := fun i => by
    rw [HilbertDiff.mem_lowerRamificationGroup_iff_of_adjoin_eq_top hθ, TraceValSol.mem_maximalIdeal_pow_iff_le_addVal, ← hd,
      Nat.cast_le]
  have hdN : d ≤ N := by
    by_contra h
    have : σ ∈ IsLocalRing.lowerRamificationGroup B G N := (key N).mpr (by omega)
    rw [hN, Subgroup.mem_bot] at this
    exact hσ this
  unfold lowerRamificationDepthCount
  have : (Finset.range N).filter (fun i => σ ∈ IsLocalRing.lowerRamificationGroup B G i) = Finset.range d := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_range, key]
    omega
  rw [Finset.filter_congr_decidable, this, Finset.card_range]

end IsDiscreteValuationRing.HilbertDiff

open IsDiscreteValuationRing.TraceValSol IsDiscreteValuationRing.HilbertDiff Polynomial in
set_option maxHeartbeats 3200000 in

theorem solution
    {B : Type*} [CommRing B] [IsDomain B] [IsDiscreteValuationRing B]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G B] [FaithfulSMul G B]
    [(IsLocalRing.maximalIdeal B).LiesOver (IsLocalRing.maximalIdeal (FixedPoints.subring B G))]
    [Algebra.IsSeparable
      (FixedPoints.subring B G ⧸ IsLocalRing.maximalIdeal (FixedPoints.subring B G))
      (B ⧸ IsLocalRing.maximalIdeal B)] :
    DifferentEqPowFiltrationSum (FixedPoints.subring B G) B G := by
  classical
  let A := FixedPoints.subring B G
  let K := FractionRing A
  let L := FractionRing B
  haveI : IsDiscreteValuationRing A := FixedPoints.isDiscreteValuationRing_subring
  haveI hGAB : IsGaloisGroup G A B := FixedPoints.isGaloisGroup_subring
  haveI : SMulCommClass G A B := hGAB.commutes
  haveI : Algebra.IsInvariant A B G := hGAB.isInvariant
  haveI : NoZeroSMulDivisors A B :=
    ⟨fun {a y} h => by
      rcases mul_eq_zero.mp (show (a : B) * y = 0 from h) with ha | hy
      · exact Or.inl (Subtype.ext ha)
      · exact Or.inr hy⟩
  letI := IsFractionRing.mulSemiringAction G B L
  haveI : SMulDistribClass G B L := IsFractionRing.smulDistribClass G B L
  haveI hGal : IsGaloisGroup G K L := IsGaloisGroup.toFractionRing G A B
  haveI := IsGaloisGroup.finiteDimensional G K L
  haveI := IsGaloisGroup.isGalois G K L
  haveI : Algebra.IsIntegral A B := Algebra.IsInvariant.isIntegral A B G
  haveI : Module.Finite A B := IsIntegralClosure.finite A K L B
  haveI : Fintype G := Fintype.ofFinite G

  haveI hlocG : IsLocalHom (algebraMap A B) :=
    ⟨fun a h => (FixedPoints.isUnit_subring_iff a).mpr h⟩
  haveI : Algebra.IsSeparable (ResidueField A) (ResidueField B) :=
    (inferInstance : Algebra.IsSeparable
      (FixedPoints.subring B G ⧸ IsLocalRing.maximalIdeal (FixedPoints.subring B G))
      (B ⧸ IsLocalRing.maximalIdeal B))
  obtain ⟨θ, hθB⟩ := IsDiscreteValuationRing.exists_adjoin_singleton_eq_top_of_isSeparable_residueField
    (A := A) (B := B) Subtype.coe_injective
  have hθint : IsIntegral A θ := Algebra.IsIntegral.isIntegral θ
  have hsplit : (minpoly A θ).map (algebraMap A B) = ∏ σ : G, (X - C (σ • θ)) :=
    IsDiscreteValuationRing.TraceValSol.map_minpoly_eq_prod_X_sub_C_smul hθB hθint
  have hθL : Algebra.adjoin K {algebraMap B L θ} = ⊤ :=
    IsDiscreteValuationRing.TraceValSol.adjoin_algebraMap_eq_top hθB (hθint.algebraMap (B := L)).tower_top
  obtain ⟨N, hN⟩ := IsDiscreteValuationRing.HilbertDiff.exists_lowerRamificationGroup_eq_bot (B := B) (G := G)
  exact differentEqPowFiltrationSum_of_monogenic A K L B G θ hθL hθB hsplit hN
    fun σ hσ => IsDiscreteValuationRing.HilbertDiff.span_smul_sub_eq_pow_depthCount hθB hN hσ
