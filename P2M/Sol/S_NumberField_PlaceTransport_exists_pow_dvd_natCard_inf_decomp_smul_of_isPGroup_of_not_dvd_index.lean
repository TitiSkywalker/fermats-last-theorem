module
public import Mathlib
public import Definitions.Def_NumberField_PlaceTransport
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Theorems.Thm_NumberField_PlaceTransport_stabilizer_eq_decomp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_PlaceTransport_exists_pow_dvd_natCard_inf_decomp_smul_of_isPGroup_of_not_dvd_index

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "IsDedekindDomain NumberField P2MW.S_NumberField_PlaceTransport_exists_pow_dvd_natCard_inf_decomp_smul_of_isPGroup_of_not_dvd_index.NumberField"
p2m_open_scoped "NumberField.LevelArith NumberField.PlaceDecomp NumberField.PlaceTransport P2MW.S_NumberField_PlaceTransport_exists_pow_dvd_natCard_inf_decomp_smul_of_isPGroup_of_not_dvd_index.NumberField.PlaceTransport Pointwise"

theorem solution
    (p : ℕ) [Fact p.Prime] (E K : Type) [Field E] [NumberField E] [Field K] [NumberField K] [Algebra E K]
    (H : Subgroup (K ≃ₐ[E] K)) (hH : IsPGroup p ↥H) (hidx : ¬ p ∣ H.index)
    (w : HeightOneSpectrum (𝓞 K)) (k : ℕ) (hk : p ^ k ∣ Nat.card ↥(NumberField.PlaceDecomp.decomp E K w)) :
    ∃ g : K ≃ₐ[E] K, p ^ k ∣ Nat.card ↥(H ⊓ NumberField.PlaceDecomp.decomp E K (g • w)) := by
  classical
  have hp : p.Prime := Fact.out
  have hD : MulAction.stabilizer (K ≃ₐ[E] K) w = NumberField.PlaceDecomp.decomp E K w :=
    NumberField.PlaceTransport.stabilizer_eq_decomp E K w

  obtain ⟨Q⟩ : Nonempty (Sylow p ↥(NumberField.PlaceDecomp.decomp E K w)) := inferInstance
  have hkQ : p ^ k ∣ Nat.card ↥(Q : Subgroup ↥(NumberField.PlaceDecomp.decomp E K w)) := by
    rw [Sylow.card_eq_multiplicity]
    exact pow_dvd_pow p ((hp.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp hk)

  set Q' : Subgroup (K ≃ₐ[E] K) :=
    (Q : Subgroup ↥(NumberField.PlaceDecomp.decomp E K w)).map (NumberField.PlaceDecomp.decomp E K w).subtype
    with hQ'def
  have hQ'le : Q' ≤ NumberField.PlaceDecomp.decomp E K w := Subgroup.map_subtype_le _
  have hQ'p : IsPGroup p ↥Q' := Q.isPGroup'.map _
  have hQ'card : Nat.card ↥Q' = Nat.card ↥(Q : Subgroup ↥(NumberField.PlaceDecomp.decomp E K w)) :=
    Subgroup.card_map_of_injective (Subgroup.subtype_injective _)

  obtain ⟨PH, hHPH⟩ := hH.exists_le_sylow
  have hHeq : H = (PH : Subgroup (K ≃ₐ[E] K)) := by
    obtain ⟨a, ha⟩ := hH.exists_card_eq
    have hfac : (Nat.card (K ≃ₐ[E] K)).factorization p = a := by
      rw [← H.card_mul_index, Nat.factorization_mul Nat.card_pos.ne' H.index_ne_zero_of_finite, ha,
        hp.factorization_pow, Finsupp.add_apply, Finsupp.single_eq_same,
        Nat.factorization_eq_zero_of_not_dvd hidx, add_zero]
    apply Subgroup.eq_of_le_of_card_ge hHPH
    rw [Sylow.card_eq_multiplicity, hfac, ha]

  obtain ⟨P', hQ'P'⟩ := hQ'p.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (K ≃ₐ[E] K) P' PH
  refine ⟨g, ?_⟩
  have h1 : MulAut.conj g • Q' ≤ H := by
    calc MulAut.conj g • Q' ≤ MulAut.conj g • (P' : Subgroup (K ≃ₐ[E] K)) :=
          Subgroup.pointwise_smul_le_pointwise_smul_iff.mpr hQ'P'
      _ = ((g • P' : Sylow p (K ≃ₐ[E] K)) : Subgroup (K ≃ₐ[E] K)) := Sylow.coe_subgroup_smul.symm
      _ = H := by rw [hg, ← hHeq]
  have h2 : MulAut.conj g • Q' ≤ NumberField.PlaceDecomp.decomp E K (g • w) := by
    intro x hx
    rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem] at hx
    have hy : (MulAut.conj g)⁻¹ • x ∈ MulAction.stabilizer (K ≃ₐ[E] K) w := by
      rw [hD]
      exact hQ'le hx
    rw [MulAction.mem_stabilizer_iff, MulAut.smul_def, MulAut.conj_inv_apply] at hy
    rw [← NumberField.PlaceTransport.stabilizer_eq_decomp, MulAction.mem_stabilizer_iff, ← mul_smul,
      show x * g = g * (g⁻¹ * x * g) by group, mul_smul, hy]
  have hc : Nat.card ↥(MulAut.conj g • Q') = Nat.card ↥Q' :=
    (Nat.card_congr (Subgroup.equivSMul (MulAut.conj g) Q').toEquiv).symm
  calc p ^ k ∣ Nat.card ↥(Q : Subgroup ↥(NumberField.PlaceDecomp.decomp E K w)) := hkQ
    _ = Nat.card ↥(MulAut.conj g • Q') := by rw [hc, hQ'card]
    _ ∣ Nat.card ↥(H ⊓ NumberField.PlaceDecomp.decomp E K (g • w)) := Subgroup.card_dvd_of_le (le_inf h1 h2)

namespace NumberField p2m_export "NumberField" "place PlaceTransport.mem_smul_asIdeal_iff PlaceDecomp.decomp LevelArith.placesOverPrimes PlaceTransport.stabilizer_eq_decomp" namespace PlaceTransport p2m_export "NumberField.PlaceTransport" "mem_smul_asIdeal_iff stabilizer_eq_decomp" end NumberField.PlaceTransport
