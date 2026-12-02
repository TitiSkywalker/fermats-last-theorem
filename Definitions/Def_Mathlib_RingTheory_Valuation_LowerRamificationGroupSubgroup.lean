import Mathlib
import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroup

set_option autoImplicit false

namespace IsLocalRing

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

section CompatibleHom

variable {H : Type*} [Group H] [MulSemiringAction H R]

theorem lowerRamificationGroup_comap_of_forall_smul_eq (f : H →* G)
    (hf : ∀ (h : H) (x : R), f h • x = h • x) (i : ℕ) :
    lowerRamificationGroup R H i = (lowerRamificationGroup R G i).comap f := by
  ext σ
  simp only [mem_lowerRamificationGroup, Subgroup.mem_comap, hf]

end CompatibleHom

section Subgroup

theorem mem_lowerRamificationGroup_subgroup {H : Subgroup G} {σ : H} {i : ℕ} :
    σ ∈ lowerRamificationGroup R H i ↔ (σ : G) ∈ lowerRamificationGroup R G i :=
  Iff.rfl

@[simp]
theorem lowerRamificationGroup_subgroupOf (H : Subgroup G) (i : ℕ) :
    (lowerRamificationGroup R G i).subgroupOf H = lowerRamificationGroup R H i :=
  rfl

@[simp]
theorem lowerRamificationGroup_map_subtype (H : Subgroup G) (i : ℕ) :
    (lowerRamificationGroup R H i).map H.subtype = lowerRamificationGroup R G i ⊓ H := by
  rw [← lowerRamificationGroup_subgroupOf H i, Subgroup.subgroupOf_map_subtype]

theorem lowerRamificationGroup_map_subtype' (H : Subgroup G) (i : ℕ) :
    (lowerRamificationGroup R H i).map H.subtype = H ⊓ lowerRamificationGroup R G i := by
  rw [lowerRamificationGroup_map_subtype, inf_comm]

theorem lowerRamificationGroup_subgroup_eq_top_iff (H : Subgroup G) (i : ℕ) :
    lowerRamificationGroup R H i = ⊤ ↔ H ≤ lowerRamificationGroup R G i := by
  rw [← lowerRamificationGroup_subgroupOf H i, Subgroup.subgroupOf_eq_top]

theorem lowerRamificationGroup_comap_inclusion {H K : Subgroup G} (hHK : H ≤ K) (i : ℕ) :
    lowerRamificationGroup R H i =
      (lowerRamificationGroup R K i).comap (Subgroup.inclusion hHK) :=
  lowerRamificationGroup_comap_of_forall_smul_eq (Subgroup.inclusion hHK) (fun _ _ => rfl) i

theorem lowerRamificationGroup_map_subtype_le_map_subtype {H K : Subgroup G} (hHK : H ≤ K)
    (i : ℕ) :
    (lowerRamificationGroup R H i).map H.subtype ≤
      (lowerRamificationGroup R K i).map K.subtype := by
  rw [lowerRamificationGroup_map_subtype, lowerRamificationGroup_map_subtype]
  exact inf_le_inf_left _ hHK

end Subgroup

end IsLocalRing

namespace ValuationSubring

variable {K : Type*} {L : Type*} [Field K] [Field L] [Algebra K L]
variable {A : ValuationSubring L}

@[simp]
theorem lowerRamificationGroup_subgroupOf (H : Subgroup (A.decompositionSubgroup K)) (i : ℕ) :
    (A.lowerRamificationGroup K i).subgroupOf H = IsLocalRing.lowerRamificationGroup A H i :=
  rfl

theorem mem_lowerRamificationGroup_subgroup {H : Subgroup (A.decompositionSubgroup K)} {σ : H}
    {i : ℕ} :
    σ ∈ IsLocalRing.lowerRamificationGroup A H i ↔
      (σ : A.decompositionSubgroup K) ∈ A.lowerRamificationGroup K i :=
  Iff.rfl

@[simp]
theorem lowerRamificationGroup_map_subtype (H : Subgroup (A.decompositionSubgroup K)) (i : ℕ) :
    (IsLocalRing.lowerRamificationGroup A H i).map H.subtype =
      A.lowerRamificationGroup K i ⊓ H := by
  rw [← lowerRamificationGroup_subgroupOf H i, Subgroup.subgroupOf_map_subtype]

theorem lowerRamificationGroup_zero_map_subtype (H : Subgroup (A.decompositionSubgroup K)) :
    (IsLocalRing.lowerRamificationGroup A H 0).map H.subtype =
      A.inertiaSubgroup K ⊓ H := by
  rw [lowerRamificationGroup_map_subtype, lowerRamificationGroup_zero]

end ValuationSubring

section Gates

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

end Gates

