module
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Theorems.Thm_AlgebraicCurve_Place_deg_eq_one_iff_surjective_algebraMap_residueField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Place_exists_sub_algebraMap_mem_maximalIdeal

open AlgebraicCurve

theorem solution {K F : Type*} [Field K] [Field F]
    [Algebra K F] (u : AlgebraicCurve.Place K F) (hdeg : u.deg = 1) (b : u.toValuationSubring) :
    ∃ c : K, b - algebraMap K u.toValuationSubring c
      ∈ IsLocalRing.maximalIdeal u.toValuationSubring := by
  obtain ⟨c, hc⟩ := ((Place.deg_eq_one_iff_surjective_algebraMap_residueField u).mp hdeg)
    (IsLocalRing.residue _ b)
  refine ⟨c, ?_⟩
  rw [← IsLocalRing.residue_eq_zero_iff, map_sub, ← hc, sub_eq_zero,
    IsScalarTower.algebraMap_apply K u.toValuationSubring u.ResidueField,
    IsLocalRing.ResidueField.algebraMap_eq]

