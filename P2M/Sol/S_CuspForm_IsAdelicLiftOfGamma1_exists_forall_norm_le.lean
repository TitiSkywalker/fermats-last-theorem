module
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import Definitions.Def_CuspForm_AdelicLiftGamma1
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_CuspForm_Newforms
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Theorems.Thm_NumberField_AdelicLevel_exists_globalPoints_mul_mem_levelOne_rat
public import P2M.Sol.S_Int_exists_modEq_and_modEq_and_isCoprime
public import P2M.Sol.S_IsDedekindDomain_FiniteAdeleRing_exists_sub_algebraMap_mem_adicCompletionIntegers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_IsAdelicLiftOfGamma1_exists_forall_norm_le

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open NumberField.AdelicHaar
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open scoped ModularForm

noncomputable section

namespace Ws41
namespace Lift134

open NumberField IsDedekindDomain AutomorphicForm NumberField.AdelicLevel Matrix UpperHalfPlane
open scoped MatrixGroups ModularForm

local notation "𝔾" => GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)

theorem isReal_rat_infinitePlace (v : InfinitePlace ℚ) : v.IsReal := IsTotallyReal.isReal v

def ratArchHom : GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ) →* GL (Fin 2) ℝ :=
  (GeneralLinearGroup.map
    (InfinitePlace.Completion.ringEquivRealOfIsReal (isReal_rat_infinitePlace default)).toRingHom).comp
    ((archComponent ℚ default).comp (glArch (𝓞 ℚ) ℚ))

theorem ratArchHom_apply (g : GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) :
    ratArchHom g = LanglandsTunnell.ratArchGL2 g := rfl

theorem ratArch_mul (g g' : GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) :
    LanglandsTunnell.ratArchGL2 (g * g') = LanglandsTunnell.ratArchGL2 g * LanglandsTunnell.ratArchGL2 g' := by
  rw [← ratArchHom_apply, ← ratArchHom_apply, ← ratArchHom_apply, map_mul]

theorem ratArch_eq_one_of_glArch_eq_one {u : GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)} (hu : glArch (𝓞 ℚ) ℚ u = 1) :
    LanglandsTunnell.ratArchGL2 u = 1 := by
  unfold LanglandsTunnell.ratArchGL2
  rw [hu, map_one, map_one]

theorem ratArch_finEmbed (u : GL (Fin 2) (FiniteAdeleRing (𝓞 ℚ) ℚ)) :
    LanglandsTunnell.ratArchGL2 (AdelicDock.finEmbed (𝓞 ℚ) ℚ u) = 1 :=
  ratArch_eq_one_of_glArch_eq_one (AdelicDock.glArch_finEmbed (𝓞 ℚ) ℚ u)

theorem exists_eq_globalPoints_mul_mul_finEmbed_of_mem_finiteLevelOne {M : ℕ} (hM : M ≠ 0)
    (x : AdelicGL2 (𝓞 ℚ) ℚ) :
    ∃ (γ : GL (Fin 2) ℚ) (h : AdelicGL2 (𝓞 ℚ) ℚ)
      (u : GL (Fin 2) (IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)),
      AdelicLevel.glFin (𝓞 ℚ) ℚ h = 1 ∧
        LanglandsTunnell.ratArchGL2 h ∈ Matrix.GLPos (Fin 2) ℝ ∧
          u ∈ AdelicLevel.finiteLevelOne (𝓞 ℚ) ℚ (AdelicDock.ratLevel M) ∧
            x = globalPoints (𝓞 ℚ) ℚ γ * h * AdelicDock.finEmbed (𝓞 ℚ) ℚ u := by
  obtain ⟨γ', hlev, hpos⟩ :=
    AdelicLevel.exists_globalPoints_mul_mem_levelOne_rat (AdelicDock.ratLevel_ne_bot hM) x
  set y : AdelicGL2 (𝓞 ℚ) ℚ := globalPoints (𝓞 ℚ) ℚ γ' * x with hy
  set u : GL (Fin 2) (IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ) :=
    AdelicLevel.glFin (𝓞 ℚ) ℚ y with hu
  refine ⟨γ'⁻¹, y * (AdelicDock.finEmbed (𝓞 ℚ) ℚ u)⁻¹, u, ?_, ?_, ?_, ?_⟩
  · rw [map_mul, map_inv, AdelicDock.glFin_finEmbed, mul_inv_cancel]
  · have hy_pos : LanglandsTunnell.ratArchGL2 y ∈ Matrix.GLPos (Fin 2) ℝ :=
      hpos default (IsTotallyReal.isReal default)
    rw [← map_inv, ratArch_mul, ratArch_finEmbed]
    simpa using hy_pos
  · exact (AdelicLevel.mem_levelOne_iff).mp hlev
  · rw [map_inv, hy]
    group

variable {M : ℕ}

variable {M : ℕ}

def archV (f : CuspForm (CongruenceSubgroup.Gamma1 M) 2) (h : GL (Fin 2) ℝ) : ℂ :=
  ((⇑f) ∣[(2 : ℤ)] h) UpperHalfPlane.I

theorem norm_archV_le [NeZero M] (f : CuspForm (CongruenceSubgroup.Gamma1 M) 2) :
    ∃ C : ℝ, ∀ h : GL (Fin 2) ℝ, 0 < h.det.val → ‖archV f h‖ ≤ C := by
  obtain ⟨C, hC⟩ := CuspFormClass.exists_bound (k := 2)
    (Γ := ((CongruenceSubgroup.Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))) f
  refine ⟨C, fun h hh => ?_⟩
  have hz := hC (h • UpperHalfPlane.I)
  have him : (h • UpperHalfPlane.I).im = h.det.val / Complex.normSq (denom h UpperHalfPlane.I) := by
    rw [im_smul_eq_div_normSq, abs_of_pos hh, UpperHalfPlane.I_im, mul_one]
  have hd : denom h UpperHalfPlane.I ≠ 0 := denom_ne_zero h UpperHalfPlane.I
  have hnsq : 0 < Complex.normSq (denom h UpperHalfPlane.I) := Complex.normSq_pos.mpr hd
  have hnorm : ‖archV f h‖ = ‖f (h • UpperHalfPlane.I)‖ * (h • UpperHalfPlane.I).im := by
    rw [archV, ModularForm.slash_apply, σ, if_pos hh]
    simp only [ContinuousAlgEquiv.refl_apply, norm_mul, norm_zpow, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hh]
    rw [him, Complex.normSq_eq_norm_sq]
    have hd0 : ‖denom h UpperHalfPlane.I‖ ≠ 0 := norm_ne_zero_iff.mpr hd
    have hdet' : (h.det.val : ℝ) ≠ 0 := hh.ne'
    rw [show (2 : ℤ) - 1 = 1 by norm_num]
    simp only [zpow_one]
    field_simp
  rw [hnorm]
  have himpos : 0 < (h • UpperHalfPlane.I).im := (h • UpperHalfPlane.I).im_pos
  calc ‖f (h • UpperHalfPlane.I)‖ * (h • UpperHalfPlane.I).im
      ≤ C / (h • UpperHalfPlane.I).im ^ ((2 : ℤ) / 2 : ℝ) * (h • UpperHalfPlane.I).im := by
        gcongr
    _ = C := by
        rw [show ((2 : ℤ) / 2 : ℝ) = ((1 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, pow_one]
        field_simp

end Ws41.Lift134

end

namespace Ws41
namespace Lift134

open NumberField IsDedekindDomain AutomorphicForm NumberField.AdelicLevel Matrix UpperHalfPlane
open scoped MatrixGroups ModularForm

variable {M : ℕ}

theorem apply_decomp₁ {f : CuspForm (CongruenceSubgroup.Gamma1 M) 2} {φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ}
    (hφ : CuspForm.IsAdelicLiftOfGamma1 f φ) {γ : GL (Fin 2) ℚ} {h : GL (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)}
    {k : GL (Fin 2) (FiniteAdeleRing (𝓞 ℚ) ℚ)} (hh : glFin (𝓞 ℚ) ℚ h = 1)
    (hpos : LanglandsTunnell.ratArchGL2 h ∈ GLPos (Fin 2) ℝ)
    (hk : k ∈ finiteLevelOne (𝓞 ℚ) ℚ (AdelicDock.ratLevel M)) :
    φ (globalPoints (𝓞 ℚ) ℚ γ * h * AdelicDock.finEmbed (𝓞 ℚ) ℚ k) = archV f (LanglandsTunnell.ratArchGL2 h) := by
  rw [mul_assoc, hφ.left_inv, hφ.level_inv k hk, hφ.apply_eq h hh hpos]
  rfl

end Ws41.Lift134

open NumberField IsDedekindDomain AutomorphicForm NumberField.AdelicLevel Matrix Ws41.Lift134 in
open scoped MatrixGroups ModularForm in

theorem solution
    {M : ℕ} [NeZero M] {h : CuspForm (CongruenceSubgroup.Gamma1 M) 2}
    {Φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ} (hΦ : CuspForm.IsAdelicLiftOfGamma1 h Φ) :
    ∃ C : ℝ, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, ‖Φ g‖ ≤ C := by
  obtain ⟨C, hC⟩ := norm_archV_le h
  refine ⟨C, fun g => ?_⟩
  obtain ⟨γ, y, k, hh, hpos, hk, hx⟩ := exists_eq_globalPoints_mul_mul_finEmbed_of_mem_finiteLevelOne (NeZero.ne M) g
  rw [hx, apply_decomp₁ hΦ hh hpos hk]
  exact hC _ hpos
