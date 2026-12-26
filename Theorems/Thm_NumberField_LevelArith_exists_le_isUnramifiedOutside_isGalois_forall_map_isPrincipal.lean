module
public import Mathlib
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelInflation
public import Definitions.Def_NumberField_SUnitsMax
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_exists_le_isUnramifiedOutside_isGalois_forall_map_isPrincipal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] NumberField.LevelArith.instCommGroupUnitsModPow
attribute [-simp] groupCohomology.coe_continuousH1SrMap_apply groupCohomology.continuousH2SrMap_continuousH2Srπ groupCohomology.coe_levelCocyclesSr₂Map NumberField.LevelArith.smul_mk NumberField.LevelArith.selmerRepInt_ρ_apply NumberField.LevelArith.selmerRepField_ρ_apply NumberField.LevelArith.unitsModPowMap_mk

set_option autoImplicit false
set_option maxHeartbeats 200000
set_option synthInstance.maxHeartbeats 400000
p2m_open "CategoryTheory groupCohomology ExtCitation NumberField IsDedekindDomain M4aHerbrand NumberField.LevelArith~exists_isUnramifiedOutside_map_isPrincipal_of_pow_eq_span"
p2m_open "scoped NumberField.LevelArith~exists_isUnramifiedOutside_map_isPrincipal_of_pow_eq_span NumberField.PlaceDecomp"

theorem NumberField.LevelArith.exists_le_isUnramifiedOutside_isGalois_forall_map_isPrincipal
    {p : ℕ} [Fact p.Prime] (S : Finset Nat.Primes) (hpS : pPrime p ∈ S)
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ ↥F] (hF : F.IsUnramifiedOutside S) :
    ∃ (F'' : IntermediateField ℚ (AlgebraicClosure ℚ)) (h : F ≤ F'') (_ : FiniteDimensional ℚ ↥F''),
      F''.IsUnramifiedOutside S ∧ IsGalois ℚ ↥F'' ∧
      ∀ (I : Ideal (𝓞 ↥F)) (k : ℕ) (a : 𝓞 ↥F), a ≠ 0 → I ^ p ^ k = Ideal.span {a} →
        (I.map (RingOfIntegers.mapRingHom (IntermediateField.inclusion h).toRingHom)).IsPrincipal := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_exists_le_isUnramifiedOutside_isGalois_forall_map_isPrincipal.solution
