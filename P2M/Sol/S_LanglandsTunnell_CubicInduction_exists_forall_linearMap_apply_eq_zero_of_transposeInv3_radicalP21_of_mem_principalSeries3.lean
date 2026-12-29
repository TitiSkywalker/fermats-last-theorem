module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3
attribute [-simp] LanglandsTunnell.CubicInduction.translateRepStep_apply_coe LanglandsTunnell.CubicInduction.translateFn_apply

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "CubicInduction.principalSeries3 CubicInduction.rightTranslate_mem_principalSeries3 CubicInduction.gl3AmbientRightTranslate CubicInduction.transposeInv3 CubicInduction.upperUnipotent3 CubicInduction.radicalP21 CubicInduction.iotaGL CubicInduction.LocalGL3 TateLocal.higherUnitsAt CubicInduction.diagUnitGL2 CubicInduction.lowerUnipotent21 CubicInduction.transposeInv3_lowerUnipotent21 CubicInduction.exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 mem_principalSeries3_iff rightTranslate_mem_principalSeries3 gl3AmbientRightTranslate gl3AmbientRightTranslate_apply transposeInv3 upperUnipotent3 upperUnipotent3_coe radicalP21 embedMat2 iotaGL coe_iotaGL LocalGL3 diagUnitGL2 coe_diagUnitGL2 lowerUnipotent21 longWeyl3 longWeyl3_coe dualWhittakerFn3 dualWhittakerFn3_apply transposeInv3_lowerUnipotent21 exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3"
namespace OppositeRadical
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

p2m_open "Matrix LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction"

section MatrixIdentities

variable {A : Type*} [CommRing A]

theorem transposeInv3_mul (g h : GL (Fin 3) A) : transposeInv3 (g * h) = transposeInv3 g * transposeInv3 h := by
  refine Units.ext ?_
  change (((g * h)⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ =
    ((g⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ * ((h⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ
  rw [_root_.mul_inv_rev, Units.val_mul, Matrix.transpose_mul]

theorem longWeyl3_mul_transposeInv3_upperUnipotent3 (x y z : A) :
    (longWeyl3 : GL (Fin 3) A) * transposeInv3 (upperUnipotent3 x y z) =
      upperUnipotent3 (-y) (-x) (x * y - z) * longWeyl3 := by
  refine Units.ext ?_
  have hinv : (((upperUnipotent3 x y z)⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A) =
      !![1, -x, x * y - z; 0, 1, -y; 0, 0, 1] := rfl
  change (longWeyl3 : GL (Fin 3) A).val * (((upperUnipotent3 x y z)⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ = _
  rw [hinv, Units.val_mul, longWeyl3_coe, upperUnipotent3_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]

end MatrixIdentities

section Involution

variable {v : HeightOneSpectrum (𝓞 ℚ)}

noncomputable def revInv (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ) :=
  fun i => (χ (Fin.rev i))⁻¹

theorem revInv_apply (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) (i : Fin 3) (u : (v.adicCompletion ℚ)ˣ) :
    revInv χ i u = (χ (Fin.rev i) u)⁻¹ := rfl

theorem revInv_revInv (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) : revInv (revInv χ) = χ := by
  funext i
  refine MonoidHom.ext fun u => ?_
  rw [revInv_apply, revInv_apply, Fin.rev_rev, inv_inv]

theorem continuous_transposeInv3 : Continuous (transposeInv3 : LocalGL3 v → LocalGL3 v) := by
  refine Units.continuous_iff.mpr ⟨?_, ?_⟩
  · change Continuous fun g : LocalGL3 v => (((g⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)))ᵀ
    exact Units.continuous_coe_inv.matrix_transpose
  · change Continuous fun g : LocalGL3 v => (((g : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)))ᵀ
    exact Units.continuous_val.matrix_transpose

theorem longWeyl3_mul_transposeInv3_diagonal3 (a : Fin 3 → (v.adicCompletion ℚ)ˣ) :
    (longWeyl3 : LocalGL3 v) * transposeInv3 (diagonal3 v a) =
      diagonal3 v (fun i => (a (Fin.rev i))⁻¹) * longWeyl3 := by
  refine Units.ext ?_
  have hinv : (((diagonal3 v a)⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) =
      Matrix.diagonal fun i => (((a i)⁻¹ : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ) := rfl
  change (longWeyl3 : LocalGL3 v).val * (((diagonal3 v a)⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ))ᵀ = _
  rw [hinv, Matrix.diagonal_transpose, Units.val_mul, diagonal3_coe, longWeyl3_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Matrix.diagonal]

theorem torusChar3_revInv (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) (a : Fin 3 → (v.adicCompletion ℚ)ˣ) :
    torusChar3 v χ (fun i => (a (Fin.rev i))⁻¹) = torusChar3 v (revInv χ) a := by
  simp only [torusChar3, Fin.prod_univ_three, revInv_apply, map_inv]
  simp only [Fin.rev, Units.val_inv_eq_inv_val]
  simp only [show ((3 : ℕ) - (↑(2 : Fin 3) + 1) : ℕ) = 0 from rfl,
    show ((3 : ℕ) - (↑(1 : Fin 3) + 1) : ℕ) = 1 from rfl]
  change ((χ 0 (a 2) : ℂˣ) : ℂ)⁻¹ * ((χ 1 (a 1) : ℂˣ) : ℂ)⁻¹ * ((χ 2 (a 0) : ℂˣ) : ℂ)⁻¹ =
    ((χ 2 (a 0) : ℂˣ) : ℂ)⁻¹ * ((χ 1 (a 1) : ℂˣ) : ℂ)⁻¹ * ((χ 0 (a 2) : ℂˣ) : ℂ)⁻¹
  ring

theorem halfModulus3_revInv (a : Fin 3 → (v.adicCompletion ℚ)ˣ) :
    halfModulus3 v (fun i => (a (Fin.rev i))⁻¹) = halfModulus3 v a := by
  have h0 : ‖((a 0 : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ)‖ ≠ 0 := norm_ne_zero_iff.mpr (a 0).ne_zero
  have h2 : ‖((a 2 : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ)‖ ≠ 0 := norm_ne_zero_iff.mpr (a 2).ne_zero
  simp only [halfModulus3]
  congr 1
  simp only [Fin.rev, Units.val_inv_eq_inv_val, norm_inv]
  simp only [show ((3 : ℕ) - (↑(2 : Fin 3) + 1) : ℕ) = 0 from rfl]
  change ‖((a 2 : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ)‖⁻¹ / ‖((a 0 : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ)‖⁻¹ = _
  field_simp

theorem dualWhittakerFn3_mem_principalSeries3 {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}
    {Φ : LocalGL3 v → ℂ} (hΦ : Φ ∈ principalSeries3 v χ) :
    dualWhittakerFn3 Φ ∈ principalSeries3 v (revInv χ) := by
  obtain ⟨hlc, hn, ht⟩ := mem_principalSeries3_iff.mp hΦ
  refine mem_principalSeries3_iff.mpr ⟨?_, fun x y z g => ?_, fun a g => ?_⟩
  · exact hlc.comp_continuous (continuous_const.mul continuous_transposeInv3)
  · show Φ (longWeyl3 * transposeInv3 (upperUnipotent3 x y z * g)) = Φ (longWeyl3 * transposeInv3 g)
    rw [transposeInv3_mul, ← mul_assoc, longWeyl3_mul_transposeInv3_upperUnipotent3, mul_assoc, hn]
  · show Φ (longWeyl3 * transposeInv3 (diagonal3 v a * g)) = _ * Φ (longWeyl3 * transposeInv3 g)
    rw [transposeInv3_mul, ← mul_assoc, longWeyl3_mul_transposeInv3_diagonal3, mul_assoc, ht,
      torusChar3_revInv, halfModulus3_revInv]

noncomputable def toOrig (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) :
    ↥(principalSeries3 v (revInv χ)) →ₗ[ℂ] ↥(principalSeries3 v χ) where
  toFun G := ⟨dualWhittakerFn3 (G : LocalGL3 v → ℂ), by
    have h := dualWhittakerFn3_mem_principalSeries3 G.2
    rwa [revInv_revInv] at h⟩
  map_add' G G' := by
    refine Subtype.ext (funext fun x => ?_)
    rfl
  map_smul' c G := by
    refine Subtype.ext (funext fun x => ?_)
    rfl

@[scoped simp] theorem coe_toOrig (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) (G : ↥(principalSeries3 v (revInv χ))) :
    (toOrig χ G : LocalGL3 v → ℂ) = dualWhittakerFn3 (G : LocalGL3 v → ℂ) := rfl

end Involution

end LanglandsTunnell.CubicInduction.OppositeRadical
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction.OppositeRadical"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3.LanglandsTunnell"

