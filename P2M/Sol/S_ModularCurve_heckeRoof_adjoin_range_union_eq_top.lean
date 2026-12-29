module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_DegeneracyTower
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_laurentBaseChange_modularFunctionField
public import Theorems.Thm_ModularCurve_functionFieldGeneration_iff_full_eq
public import Theorems.Thm_ModularCurve_laurentBaseChange_mono
public import Theorems.Thm_ModularCurve_isIntegral_jqNModC_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"

open ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

theorem jqNModC_congr {L : Type*} [Field L] [Algebra ℚ L] {n m : ℕ} [NeZero n] [NeZero m]
    (h : n = m) : jqNModC L n = jqNModC L m := by
  subst h
  rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData FunctionFieldGeneration modularFunctionFieldFull jqd_mem_full full_degeneracy_le coeffEmb coeffEmb_coeff laurentBaseChange coeffEmb_mem_laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqNModC jqNModC_one towerInclBar coe_towerInclBar towerSubstBar coe_towerSubstBar dvd_of_eq_roof coeffMap_qExpand PhiGen.splits_prime_at_slot laurentBaseChange_modularFunctionField functionFieldGeneration_iff_full_eq laurentBaseChange_mono isIntegral_jqNModC_mul coeffEmb_jqN" end ModularCurve
p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.mem_range_towerInclBar_iff (L : Type*) [Field L] [Algebra ℚ L]
    {N M : ℕ} [NeZero N] [NeZero M] (h : N ∣ M)
    (x : laurentBaseChange L (modularFunctionFieldFull M)) :
    x ∈ Set.range (towerInclBar L h) ↔
      (x : LaurentSeries L) ∈ laurentBaseChange L (modularFunctionFieldFull N) := by
  constructor
  · rintro ⟨w, rfl⟩
    rw [coe_towerInclBar]
    exact w.2
  · intro hx
    exact ⟨⟨(x : LaurentSeries L), hx⟩, Subtype.ext (coe_towerInclBar L h _)⟩

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.laurentBaseChange_adjoin_pair (L : Type*) [Field L] [Algebra ℚ L]
    (M : ℕ) [NeZero M] (hgenQ : FunctionFieldGeneration M) :
    laurentBaseChange L (modularFunctionFieldFull M) =
      IntermediateField.adjoin L {jqModC L, jqNModC L M} := by
  rw [(functionFieldGeneration_iff_full_eq M).mp hgenQ, laurentBaseChange_modularFunctionField]
  rfl

p2m_open_scoped "ModularCurve" in
set_option synthInstance.maxHeartbeats 3200000 in
set_option maxHeartbeats 6400000 in

private theorem ModularCurve.heckeRoof_adjoin_range_union_eq_top
    (L : Type*) [Field L] [Algebra ℚ L] (N ℓ ℓ' M : ℕ)
    [NeZero N] [NeZero ℓ] [NeZero ℓ'] [NeZero M]
    (hM : M = N * ℓ * ℓ') (hgenQ : FunctionFieldGeneration M)
    (data' : ModularPolynomialData ℓ') :
    Algebra.adjoin L
      (Set.range (towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2)
        ∪ Set.range (towerInclBar L (dvd_of_eq_roof N ℓ ℓ' M hM).1)) = ⊤ := by
  classical
  set h₁ : N * ℓ ∣ M := (dvd_of_eq_roof N ℓ ℓ' M hM).1 with hh₁
  set h₂ : N * ℓ' * ℓ ∣ M := (dvd_of_eq_roof N ℓ ℓ' M hM).2 with hh₂
  set A : Subalgebra L (laurentBaseChange L (modularFunctionFieldFull M)) :=
    Algebra.adjoin L
      (Set.range (towerSubstBar L (N * ℓ') ℓ h₂) ∪ Set.range (towerInclBar L h₁)) with hA

  have hmemC : ∀ (P d : ℕ) [NeZero P] [NeZero d], d ∣ P →
      jqNModC L d ∈ laurentBaseChange L (modularFunctionFieldFull P) := by
    intro P d _ _ hd
    rw [← ModularCurve.coeffEmb_jqN]
    exact coeffEmb_mem_laurentBaseChange L (jqd_mem_full P hd)
  have hjqmem : ∀ (P : ℕ) [NeZero P],
      jqModC L ∈ laurentBaseChange L (modularFunctionFieldFull P) := by
    intro P _
    have h := hmemC P 1 (one_dvd P)
    rwa [jqNModC_one] at h
  have hNℓ'M : N * ℓ' ∣ M := ⟨ℓ, by rw [hM]; ring⟩

  set xM : laurentBaseChange L (modularFunctionFieldFull M) :=
    ⟨jqNModC L M, hmemC M M dvd_rfl⟩ with hxM
  have hxMsubst : xM ∈ Set.range (towerSubstBar L (N * ℓ') ℓ h₂) := by
    refine ⟨⟨jqNModC L (N * ℓ'), hmemC (N * ℓ') (N * ℓ') dvd_rfl⟩, Subtype.ext ?_⟩
    rw [coe_towerSubstBar]
    show qExpand L ℓ (jqNModC L (N * ℓ')) = jqNModC L M
    rw [jqNModC, qExpand_qExpand]
    show jqNModC L (ℓ * (N * ℓ')) = jqNModC L M
    exact ModularCurve.W1.jqNModC_congr (by rw [hM]; ring)

  set E₂s : IntermediateField L (LaurentSeries L) :=
    laurentBaseChange L (modularFunctionFieldFull (N * ℓ)) with hE₂s
  have hle : E₂s ≤ laurentBaseChange L (modularFunctionFieldFull M) :=
    laurentBaseChange_mono L (full_degeneracy_le h₁)

  have hunion : IntermediateField.adjoin L ((E₂s : Set (LaurentSeries L)) ∪ {jqNModC L M}) =
      laurentBaseChange L (modularFunctionFieldFull M) := by
    refine le_antisymm ?_ ?_
    · rw [IntermediateField.adjoin_le_iff]
      rintro y (hy | hy)
      · exact hle hy
      · rw [Set.mem_singleton_iff] at hy
        subst hy
        exact hmemC M M dvd_rfl
    · rw [laurentBaseChange_adjoin_pair L M hgenQ]
      refine IntermediateField.adjoin.mono _ _ _ ?_
      rintro y (rfl | hy)
      · exact Set.mem_union_left _ (hjqmem (N * ℓ))
      · rw [Set.mem_singleton_iff] at hy
        subst hy
        exact Set.mem_union_right _ rfl

  have hint : IsIntegral E₂s (jqNModC L M) := by
    have h := isIntegral_jqNModC_mul E₂s data' (N * ℓ) (hmemC (N * ℓ) (N * ℓ) dvd_rfl)
    rwa [ModularCurve.W1.jqNModC_congr (show N * ℓ * ℓ' = M from hM.symm)] at h

  have hring : Algebra.adjoin E₂s ({jqNModC L M} : Set (LaurentSeries L)) =
      (IntermediateField.adjoin E₂s ({jqNModC L M} : Set (LaurentSeries L))).toSubalgebra :=
    (IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hint.isAlgebraic).symm
  have hcarrier : (IntermediateField.adjoin E₂s
      ({jqNModC L M} : Set (LaurentSeries L))).restrictScalars L =
      laurentBaseChange L (modularFunctionFieldFull M) :=
    (IntermediateField.restrictScalars_adjoin (F := L) (K := E₂s)
      (S := ({jqNModC L M} : Set (LaurentSeries L)))).trans hunion
  have hmemLFM : ∀ w, w ∈ Algebra.adjoin E₂s ({jqNModC L M} : Set (LaurentSeries L)) →
      w ∈ laurentBaseChange L (modularFunctionFieldFull M) := by
    intro w hw
    rw [hring] at hw
    rw [← hcarrier]
    exact hw

  have haux : ∀ y (hy : y ∈ Algebra.adjoin E₂s ({jqNModC L M} : Set (LaurentSeries L)))
      (hy' : y ∈ laurentBaseChange L (modularFunctionFieldFull M)),
      (⟨y, hy'⟩ : laurentBaseChange L (modularFunctionFieldFull M)) ∈ A := by
    intro y hy
    induction hy using Algebra.adjoin_induction with
    | mem w hw =>
      intro hy'
      rw [Set.mem_singleton_iff] at hw
      subst hw
      have hxMeq : (⟨jqNModC L M, hy'⟩ :
          laurentBaseChange L (modularFunctionFieldFull M)) = xM := Subtype.ext rfl
      rw [hxMeq]
      exact Algebra.subset_adjoin (Set.mem_union_left _ hxMsubst)
    | algebraMap e =>
      intro hy'
      exact Algebra.subset_adjoin (Set.mem_union_right _
        ((mem_range_towerInclBar_iff L h₁ ⟨_, hy'⟩).mpr e.2))
    | add u v hu hv ihu ihv =>
      intro hy'
      have hu' := hmemLFM u hu
      have hv' := hmemLFM v hv
      have hsplit : (⟨u + v, hy'⟩ : laurentBaseChange L (modularFunctionFieldFull M)) =
          ⟨u, hu'⟩ + ⟨v, hv'⟩ := rfl
      rw [hsplit]
      exact add_mem (ihu hu') (ihv hv')
    | mul u v hu hv ihu ihv =>
      intro hy'
      have hu' := hmemLFM u hu
      have hv' := hmemLFM v hv
      have hsplit : (⟨u * v, hy'⟩ : laurentBaseChange L (modularFunctionFieldFull M)) =
          ⟨u, hu'⟩ * ⟨v, hv'⟩ := rfl
      rw [hsplit]
      exact mul_mem (ihu hu') (ihv hv')

  rw [eq_top_iff]
  rintro ⟨z, hz⟩ -
  have hz' : z ∈ Algebra.adjoin E₂s ({jqNModC L M} : Set (LaurentSeries L)) := by
    rw [hring]
    have hmem : z ∈ (IntermediateField.adjoin E₂s
        ({jqNModC L M} : Set (LaurentSeries L))).restrictScalars L := by
      rw [hcarrier]
      exact hz
    exact hmem
  exact haux z hz' hz

end
p2m_reactivate "P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_heckeRoof_adjoin_range_union_eq_top.ModularCurve in

theorem solution (L : Type*) [Field L] [Algebra ℚ L] (N ℓ ℓ' M : ℕ) [NeZero N] [NeZero ℓ] [NeZero ℓ'] [NeZero M] (hM : M = N * ℓ * ℓ') (hgenQ : FunctionFieldGeneration M) (data' : ModularPolynomialData ℓ') : Algebra.adjoin L (Set.range (towerSubstBar L (N * ℓ') ℓ (dvd_of_eq_roof N ℓ ℓ' M hM).2) ∪ Set.range (towerInclBar L (dvd_of_eq_roof N ℓ ℓ' M hM).1)) = ⊤ :=
  ModularCurve.heckeRoof_adjoin_range_union_eq_top L N ℓ ℓ' M hM hgenQ data'

