import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
import Definitions.Def_AutomorphicForm_CuspidalConstituent
import Definitions.Def_AutomorphicForm_ArchDerivCasimir
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_AutomorphicForm_RightConvolution
import Theorems.Thm_AutomorphicForm_archDerivAt_rightConv_eq_rightConv_deriv_of_isFactorizableTestFn
import Theorems.Thm_AutomorphicForm_continuous_rightConv_and_contDiff_of_isFactorizableTestFn
import Theorems.Thm_AutomorphicForm_continuous_and_hasCompactSupport_of_isFactorizableTestFn
import Theorems.Thm_AutomorphicForm_IsFactorizableTestFn_isArchSmoothAt_and_archDerivAt_eq_tensor
import Theorems.Thm_AutomorphicForm_leftCasimir_eq_archCasimirAt_of_isArchSmoothAt
import P2M.Util
namespace P2MW.S_AutomorphicForm_archCasimirAt_rightConv_of_isFactorizableTestFn_of_continuous_archDerivAt

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering IsDedekindDomain
open AutomorphicForm.CuspidalConstituent

noncomputable section

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

theorem archRealGLAt_eq_archRealLiftAt (M : GL (Fin 2) ℝ) :
    archRealGLAt hw M = archRealLiftAt hw (Matrix.of.symm (M : Matrix (Fin 2) (Fin 2) ℝ)) := by
  have hdet : (Matrix.of (Matrix.of.symm (M : Matrix (Fin 2) (Fin 2) ℝ))).det ≠ 0 := by
    rw [Equiv.apply_symm_apply]
    exact ((Matrix.isUnit_iff_isUnit_det _).1 M.isUnit).ne_zero
  rw [archRealLiftAt_of_det_ne_zero hw hdet]
  congr 1
  ext i j
  simp [GeneralLinearGroup.mkOfDetNeZero]

def chart (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) : (Fin 2 → Fin 2 → ℝ) → ℂ :=
  fun e => φ (g * archRealLiftAt hw e)

end CasCore17

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

abbrev U : Set (Fin 2 → Fin 2 → ℝ) := {e | (Matrix.of e).det ≠ 0}

theorem one_mem_U : (Matrix.of.symm (1 : Matrix (Fin 2) (Fin 2) ℝ)) ∈ U := by
  show (Matrix.of (Matrix.of.symm (1 : Matrix (Fin 2) (Fin 2) ℝ))).det ≠ 0
  rw [Equiv.apply_symm_apply, Matrix.det_one]
  exact one_ne_zero

def D1 (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) (Y : Matrix (Fin 2) (Fin 2) ℝ) : ℂ :=
  fderiv ℝ (chart hw φ g) (Matrix.of.symm 1) (Matrix.of.symm Y)

theorem contDiffAt_chart {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (g : AdelicGL2 (𝓞 F) F)
    {e : Fin 2 → Fin 2 → ℝ} (he : (Matrix.of e).det ≠ 0) : ContDiffAt ℝ (⊤ : ℕ∞) (chart hw φ g) e :=
  (hφ g).contDiffAt (isOpen_setOf_det_ne_zero.mem_nhds he)

theorem hasFDerivAt_chart {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (g : AdelicGL2 (𝓞 F) F)
    {e : Fin 2 → Fin 2 → ℝ} (he : (Matrix.of e).det ≠ 0) :
    HasFDerivAt (chart hw φ g) (fderiv ℝ (chart hw φ g) e) e :=
  ((contDiffAt_chart hw hφ g he).differentiableAt (by simp)).hasFDerivAt

theorem archDerivAt_apply_mul_archRealLiftAt {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (d : ArchDir)
    (g : AdelicGL2 (𝓞 F) F) {e : Fin 2 → Fin 2 → ℝ} (he : (Matrix.of e).det ≠ 0) :
    archDerivAt hw d φ (g * archRealLiftAt hw e) =
      fderiv ℝ (chart hw φ g) e (Matrix.of.symm (Matrix.of e * archDirMatrix d)) := by
  have hdiff : HasFDerivAt (chart hw φ g) (fderiv ℝ (chart hw φ g) e)
      (Matrix.of.symm (Matrix.of e * (archFlowMatrix d 0 : Matrix (Fin 2) (Fin 2) ℝ))) := by
    rw [of_symm_mul_archFlowMatrix_zero]
    exact hasFDerivAt_chart hw hφ g he
  have hfun : (fun t : ℝ => φ (g * archRealLiftAt hw e * archFlowAt hw d t)) =
      fun t : ℝ => chart hw φ g (Matrix.of.symm (Matrix.of e * (archFlowMatrix d t : Matrix (Fin 2) (Fin 2) ℝ))) := by
    funext t
    show _ = φ (g * archRealLiftAt hw _)
    rw [archFlowAt, mul_assoc, archRealLiftAt_mul_archRealGLAt hw he]
  show deriv (fun t : ℝ => φ (g * archRealLiftAt hw e * archFlowAt hw d t)) 0 = _
  rw [hfun]
  simpa only [Function.comp_def] using
    (hdiff.comp_hasDerivAt (0 : ℝ) (hasDerivAt_of_symm_mul_archFlowMatrix e d)).deriv

theorem archDerivAt_eq_D1 {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (d : ArchDir)
    (g : AdelicGL2 (𝓞 F) F) : archDerivAt hw d φ g = D1 hw φ g (archDirMatrix d) := by
  have h := archDerivAt_apply_mul_archRealLiftAt hw hφ d g (e := Matrix.of.symm 1) one_mem_U
  rw [archRealLiftAt_of_symm_one, mul_one, Equiv.apply_symm_apply, Matrix.one_mul] at h
  exact h

end CasCore17

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

def D2 (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) (Y Z : Matrix (Fin 2) (Fin 2) ℝ) : ℂ :=
  fderiv ℝ (fderiv ℝ (chart hw φ g)) (Matrix.of.symm 1) (Matrix.of.symm Y) (Matrix.of.symm Z)

omit hw in
theorem hasDerivAt_flow_entries (d : ArchDir) :
    HasDerivAt (fun t : ℝ => Matrix.of.symm ((archFlowMatrix d t : Matrix (Fin 2) (Fin 2) ℝ)))
      (Matrix.of.symm (archDirMatrix d)) 0 := by
  have h := hasDerivAt_of_symm_mul_archFlowMatrix (Matrix.of.symm 1) d
  simp only [Equiv.apply_symm_apply, Matrix.one_mul] at h
  exact h

omit hw in
theorem hasDerivAt_flow_mul_const (d : ArchDir) (X : Matrix (Fin 2) (Fin 2) ℝ) :
    HasDerivAt (fun t : ℝ => Matrix.of.symm ((archFlowMatrix d t : Matrix (Fin 2) (Fin 2) ℝ) * X))
      (Matrix.of.symm (archDirMatrix d * X)) 0 := by
  rw [hasDerivAt_pi]
  intro i
  rw [hasDerivAt_pi]
  intro j
  simp only [Matrix.of_symm_apply, Matrix.mul_apply]
  exact HasDerivAt.fun_sum fun k _ => (hasDerivAt_archFlowMatrix_apply d i k).mul_const (X k j)

theorem archDerivAt_archDerivAt_eq {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (i j : ArchDir)
    (g : AdelicGL2 (𝓞 F) F) :
    archDerivAt hw i (archDerivAt hw j φ) g =
      D2 hw φ g (archDirMatrix i) (archDirMatrix j) + D1 hw φ g (archDirMatrix i * archDirMatrix j) := by
  have hfun : (fun t : ℝ => archDerivAt hw j φ (g * archFlowAt hw i t)) =
      fun t => (fderiv ℝ (chart hw φ g) (Matrix.of.symm ((archFlowMatrix i t : Matrix (Fin 2) (Fin 2) ℝ))))
        (Matrix.of.symm ((archFlowMatrix i t : Matrix (Fin 2) (Fin 2) ℝ) * archDirMatrix j)) := by
    funext t
    have hdet : (Matrix.of (Matrix.of.symm ((archFlowMatrix i t : Matrix (Fin 2) (Fin 2) ℝ)))).det ≠ 0 := by
      rw [Equiv.apply_symm_apply]
      exact ((Matrix.isUnit_iff_isUnit_det _).1 (archFlowMatrix i t).isUnit).ne_zero
    rw [archFlowAt, archRealGLAt_eq_archRealLiftAt, archDerivAt_apply_mul_archRealLiftAt hw hφ j g hdet,
      Equiv.apply_symm_apply]
  have hchart : ContDiffAt ℝ (⊤ : ℕ∞) (chart hw φ g) (Matrix.of.symm 1) := contDiffAt_chart hw hφ g one_mem_U
  have hA0 : HasFDerivAt (fderiv ℝ (chart hw φ g)) (fderiv ℝ (fderiv ℝ (chart hw φ g)) (Matrix.of.symm 1))
      (Matrix.of.symm 1) :=
    ((hchart.fderiv_right (m := 2) (by norm_cast)).differentiableAt (by simp)).hasFDerivAt
  have hγ0 : Matrix.of.symm ((archFlowMatrix i 0 : Matrix (Fin 2) (Fin 2) ℝ)) = Matrix.of.symm 1 := by
    rw [archFlowMatrix_zero, Units.val_one]
  have hA : HasDerivAt (fun t : ℝ => fderiv ℝ (chart hw φ g) (Matrix.of.symm ((archFlowMatrix i t : Matrix (Fin 2) (Fin 2) ℝ))))
      (fderiv ℝ (fderiv ℝ (chart hw φ g)) (Matrix.of.symm 1) (Matrix.of.symm (archDirMatrix i))) 0 :=
    hA0.comp_hasDerivAt_of_eq (0 : ℝ) (hasDerivAt_flow_entries i) hγ0.symm
  have h := hA.clm_apply (hasDerivAt_flow_mul_const i (archDirMatrix j))
  show deriv (fun t : ℝ => archDerivAt hw j φ (g * archFlowAt hw i t)) 0 = _
  rw [hfun, h.deriv]
  simp only [archFlowMatrix_zero, Units.val_one, Matrix.one_mul, D2, D1]

theorem D2_symm {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (g : AdelicGL2 (𝓞 F) F)
    (Y Z : Matrix (Fin 2) (Fin 2) ℝ) : D2 hw φ g Y Z = D2 hw φ g Z Y :=
  ((contDiffAt_chart hw hφ g one_mem_U).isSymmSndFDerivAt (by simp; norm_cast)).eq _ _

theorem D1_sub (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) (Y Z : Matrix (Fin 2) (Fin 2) ℝ) :
    D1 hw φ g (Y - Z) = D1 hw φ g Y - D1 hw φ g Z := by
  show fderiv ℝ (chart hw φ g) (Matrix.of.symm 1) (Matrix.of.symm Y - Matrix.of.symm Z) = _
  rw [map_sub]
  rfl

theorem D1_smul (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) (c : ℝ) (Y : Matrix (Fin 2) (Fin 2) ℝ) :
    D1 hw φ g (c • Y) = (c : ℂ) * D1 hw φ g Y := by
  show fderiv ℝ (chart hw φ g) (Matrix.of.symm 1) (c • Matrix.of.symm Y) = _
  rw [map_smul, Complex.real_smul]
  rfl

theorem archDerivAt_comm {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (i j : ArchDir)
    (g : AdelicGL2 (𝓞 F) F) :
    archDerivAt hw i (archDerivAt hw j φ) g - archDerivAt hw j (archDerivAt hw i φ) g =
      D1 hw φ g (archDirMatrix i * archDirMatrix j - archDirMatrix j * archDirMatrix i) := by
  rw [archDerivAt_archDerivAt_eq hw hφ, archDerivAt_archDerivAt_eq hw hφ, D2_symm hw hφ g (archDirMatrix j), D1_sub]
  ring

end CasCore17

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

end CasCore17

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

omit hw in
theorem bracket_E_Fm : archDirMatrix .E * archDirMatrix .Fm - archDirMatrix .Fm * archDirMatrix .E = (1 : ℝ) • archDirMatrix .H := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [archDirMatrix, Matrix.mul_apply, Fin.sum_univ_two]

theorem rel_Fm_E {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAt hw φ) (g : AdelicGL2 (𝓞 F) F) :
    archDerivAt hw .Fm (archDerivAt hw .E φ) g = archDerivAt hw .E (archDerivAt hw .Fm φ) g - archDerivAt hw .H φ g := by
  have h := archDerivAt_comm hw hφ .E .Fm g
  rw [bracket_E_Fm, D1_smul, ← archDerivAt_eq_D1 hw hφ] at h
  push_cast at h
  linear_combination -h

end CasCore17

namespace CasCore17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion Matrix

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

end CasCore17

namespace CommConv17

open MeasureTheory NumberField.InfinitePlace CasCore17

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

def Lf (d : ArchDir) (β : AdelicGL2 (𝓞 F) F → ℂ) : AdelicGL2 (𝓞 F) F → ℂ :=
  fun y => deriv (fun t : ℝ => β (archFlowAt hw d (-t) * y)) 0

theorem isFactorizableTestFn_Lf (d : ArchDir) {β : AdelicGL2 (𝓞 F) F → ℂ} (hβ : IsFactorizableTestFn F β) :
    IsFactorizableTestFn F (Lf hw d β) := by
  obtain ⟨fa, ff, hfa, hff, hβeq⟩ := hβ
  obtain ⟨fa', hfa', heq⟩ := (AutomorphicForm.archDerivAt_rightConv_eq_rightConv_deriv_of_isFactorizableTestFn F hw d).2.1 fa ff hfa
  refine ⟨fa', ff, hfa', hff, fun y => ?_⟩
  have h1 : Lf hw d β y = deriv (fun t : ℝ => fa (glArch (𝓞 F) F (archFlowAt hw d (-t) * y)) *
      ff (glFin (𝓞 F) F (archFlowAt hw d (-t) * y))) 0 := by
    simp only [Lf, hβeq]
  rw [h1]
  exact congrFun heq y

theorem conv_smooth_and_deriv {x : AdelicGL2 (𝓞 F) F → ℂ} (hx : Continuous x) (d : ArchDir)
    {β : AdelicGL2 (𝓞 F) F → ℂ} (hβ : IsFactorizableTestFn F β) :
    IsArchSmoothAt hw (rightConv F x β) ∧ archDerivAt hw d (rightConv F x β) = rightConv F x (Lf hw d β) :=
  (AutomorphicForm.archDerivAt_rightConv_eq_rightConv_deriv_of_isFactorizableTestFn F hw d).1 x β hx hβ

theorem continuous_conv {x : AdelicGL2 (𝓞 F) F → ℂ} (hx : Continuous x) {β : AdelicGL2 (𝓞 F) F → ℂ}
    (hβ : IsFactorizableTestFn F β) : Continuous (rightConv F x β) :=
  (AutomorphicForm.continuous_rightConv_and_contDiff_of_isFactorizableTestFn F x hx β hβ).1

section Lin

variable {x : AdelicGL2 (𝓞 F) F → ℂ}

theorem integrable_integrand (hx : Continuous x) {β : AdelicGL2 (𝓞 F) F → ℂ} (hβ : Continuous β)
    (hβc : HasCompactSupport β) (g : AdelicGL2 (𝓞 F) F) :
    Integrable (fun y => x (g * y) * β y) (AdelicHaar.adelicGLHaar (Fin 2) (𝓞 F) F) := by
  letI : MeasurableSpace (AdelicGL2 (𝓞 F) F) := AdelicHaar.glBorel (Fin 2) (𝓞 F) F
  haveI : BorelSpace (AdelicGL2 (𝓞 F) F) := AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 F) F
  haveI : (AdelicHaar.adelicGLHaar (Fin 2) (𝓞 F) F).IsHaarMeasure := AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 2) (𝓞 F) F
  have hc : Continuous fun y : AdelicGL2 (𝓞 F) F => x (g * y) * β y := (hx.comp (continuous_const.mul continuous_id)).mul hβ
  exact hc.integrable_of_hasCompactSupport hβc.mul_left

theorem rightConv_add_right (hx : Continuous x) {β₁ β₂ : AdelicGL2 (𝓞 F) F → ℂ} (h₁ : Continuous β₁) (h₁c : HasCompactSupport β₁)
    (h₂ : Continuous β₂) (h₂c : HasCompactSupport β₂) :
    rightConv F x (β₁ + β₂) = rightConv F x β₁ + rightConv F x β₂ := by
  funext g
  simp only [rightConv_apply, Pi.add_apply, mul_add]
  exact integral_add (integrable_integrand hx h₁ h₁c g) (integrable_integrand hx h₂ h₂c g)

theorem rightConv_sub_right (hx : Continuous x) {β₁ β₂ : AdelicGL2 (𝓞 F) F → ℂ} (h₁ : Continuous β₁) (h₁c : HasCompactSupport β₁)
    (h₂ : Continuous β₂) (h₂c : HasCompactSupport β₂) :
    rightConv F x (β₁ - β₂) = rightConv F x β₁ - rightConv F x β₂ := by
  funext g
  simp only [rightConv_apply, Pi.sub_apply, mul_sub]
  exact integral_sub (integrable_integrand hx h₁ h₁c g) (integrable_integrand hx h₂ h₂c g)

omit hw in
theorem rightConv_smul_right (x β : AdelicGL2 (𝓞 F) F → ℂ) (c : ℂ) :
    rightConv F x (c • β) = c • rightConv F x β := by
  funext g
  simp only [rightConv_apply, Pi.smul_apply, smul_eq_mul]
  rw [← integral_const_mul]
  congr 1
  funext y
  ring

omit hw in
theorem rightConv_neg_right (x β : AdelicGL2 (𝓞 F) F → ℂ) : rightConv F x (-β) = -rightConv F x β := by
  rw [← neg_one_smul ℂ β, rightConv_smul_right, neg_one_smul]

omit hw in
theorem rightConv_smul_left' (x β : AdelicGL2 (𝓞 F) F → ℂ) (c : ℂ) : rightConv F (c • x) β = c • rightConv F x β :=
  convOp_smul F β c x

omit hw in
theorem rightConv_neg_left (x β : AdelicGL2 (𝓞 F) F → ℂ) : rightConv F (-x) β = -rightConv F x β := by
  rw [← neg_one_smul ℂ x, rightConv_smul_left', neg_one_smul]

omit hw in
theorem rightConv_sub_left {u v β : AdelicGL2 (𝓞 F) F → ℂ} (hu : Continuous u) (hv : Continuous v) (hβ : Continuous β)
    (hβc : HasCompactSupport β) : rightConv F (u - v) β = rightConv F u β - rightConv F v β := by
  rw [sub_eq_add_neg, rightConv_add_left F (u := u) (w := -v) hu hv.neg hβ hβc, rightConv_neg_left, ← sub_eq_add_neg]

omit hw in
theorem hcs_smul (c : ℂ) {β : AdelicGL2 (𝓞 F) F → ℂ} (h : HasCompactSupport β) : HasCompactSupport (c • β) :=
  h.mono fun y hy => by
    simp only [Function.mem_support, Pi.smul_apply, smul_eq_mul, ne_eq, mul_eq_zero, not_or] at hy ⊢
    exact hy.2

end Lin

theorem main (x : AdelicGL2 (𝓞 F) F → ℂ) (hxc : Continuous x) (hxs : IsArchSmoothAt hw x)
    (hD1 : ∀ d : ArchDir, Continuous (archDerivAt hw d x))
    (hD2 : ∀ d d' : ArchDir, Continuous (archDerivAt hw d (archDerivAt hw d' x)))
    (α : AdelicGL2 (𝓞 F) F → ℂ) (hα : IsFactorizableTestFn F α) :
    IsArchSmoothAt hw (rightConv F x α) ∧
    (∀ d : ArchDir, Continuous (archDerivAt hw d (rightConv F x α))) ∧
    (∀ d d' : ArchDir, Continuous (archDerivAt hw d (archDerivAt hw d' (rightConv F x α)))) ∧
    archCasimirAt hw (rightConv F x α) = rightConv F (archCasimirAt hw x) α := by

  obtain ⟨hαs, fa, ff, hfa, hff, hαeq, hDα⟩ :=
    AutomorphicForm.IsFactorizableTestFn.isArchSmoothAt_and_archDerivAt_eq_tensor F w hw α hα
  have hfactD : ∀ d : ArchDir, IsFactorizableTestFn F (archDerivAt hw d α) := by
    intro d
    obtain ⟨fa', hfa', h⟩ := hDα d
    exact ⟨fa', ff, hfa', hff, h⟩
  have hreg : ∀ {β : AdelicGL2 (𝓞 F) F → ℂ}, IsFactorizableTestFn F β → Continuous β ∧ HasCompactSupport β :=
    fun hβ => AutomorphicForm.continuous_and_hasCompactSupport_of_isFactorizableTestFn F _ hβ
  have hfactDD : ∀ d d' : ArchDir, IsFactorizableTestFn F (archDerivAt hw d (archDerivAt hw d' α)) := by
    intro d d'
    obtain ⟨-, fa₁, ff₁, hfa₁, hff₁, -, hD⟩ :=
      AutomorphicForm.IsFactorizableTestFn.isArchSmoothAt_and_archDerivAt_eq_tensor F w hw _ (hfactD d')
    obtain ⟨fa', hfa', h⟩ := hD d
    exact ⟨fa', ff₁, hfa', hff₁, h⟩

  have hLfact : ∀ d, IsFactorizableTestFn F (Lf hw d α) := fun d => isFactorizableTestFn_Lf hw d hα
  have hLLfact : ∀ d d', IsFactorizableTestFn F (Lf hw d (Lf hw d' α)) := fun d d' => isFactorizableTestFn_Lf hw d (hLfact d')
  have hDconv : ∀ d, archDerivAt hw d (rightConv F x α) = rightConv F x (Lf hw d α) := fun d => (conv_smooth_and_deriv hw hxc d hα).2
  have hDDconv : ∀ d d', archDerivAt hw d (archDerivAt hw d' (rightConv F x α)) = rightConv F x (Lf hw d (Lf hw d' α)) := by
    intro d d'
    rw [hDconv d', (conv_smooth_and_deriv hw hxc d (hLfact d')).2]
  refine ⟨(conv_smooth_and_deriv hw hxc .H hα).1, fun d => ?_, fun d d' => ?_, ?_⟩
  · rw [hDconv d]; exact continuous_conv hxc (hLfact d)
  · rw [hDDconv d d']; exact continuous_conv hxc (hLLfact d d')

  have hΩL : archCasimirAt hw (rightConv F x α) =
      rightConv F x (-((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α) - (1 / 2 : ℂ) • Lf hw .H α + Lf hw .E (Lf hw .Fm α))) := by
    have c1 : Continuous ((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α) - (1 / 2 : ℂ) • Lf hw .H α) :=
      ((hreg (hLLfact .H .H)).1.const_smul (1 / 4 : ℂ)).sub ((hreg (hLfact .H)).1.const_smul (1 / 2 : ℂ))
    have s1 : HasCompactSupport ((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α) - (1 / 2 : ℂ) • Lf hw .H α) :=
      (hcs_smul _ (hreg (hLLfact .H .H)).2).sub (hcs_smul _ (hreg (hLfact .H)).2)
    have c2 : Continuous ((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α)) := (hreg (hLLfact .H .H)).1.const_smul (1 / 4 : ℂ)
    have s2 : HasCompactSupport ((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α)) := hcs_smul _ (hreg (hLLfact .H .H)).2
    have c3 : Continuous ((1 / 2 : ℂ) • Lf hw .H α) := (hreg (hLfact .H)).1.const_smul (1 / 2 : ℂ)
    have s3 : HasCompactSupport ((1 / 2 : ℂ) • Lf hw .H α) := hcs_smul _ (hreg (hLfact .H)).2
    rw [archCasimirAt, hDDconv, hDconv, hDDconv, rightConv_neg_right,
      rightConv_add_right hxc (β₁ := (1 / 4 : ℂ) • Lf hw .H (Lf hw .H α) - (1 / 2 : ℂ) • Lf hw .H α)
        (β₂ := Lf hw .E (Lf hw .Fm α)) c1 s1 (hreg (hLLfact _ _)).1 (hreg (hLLfact _ _)).2,
      rightConv_sub_right hxc (β₁ := (1 / 4 : ℂ) • Lf hw .H (Lf hw .H α)) (β₂ := (1 / 2 : ℂ) • Lf hw .H α) c2 s2 c3 s3,
      rightConv_smul_right, rightConv_smul_right]

  have hLR : -((1 / 4 : ℂ) • Lf hw .H (Lf hw .H α) - (1 / 2 : ℂ) • Lf hw .H α + Lf hw .E (Lf hw .Fm α)) = archCasimirAt hw α := by
    funext y
    simp only [Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    exact AutomorphicForm.leftCasimir_eq_archCasimirAt_of_isArchSmoothAt F w hw α hαs y

  have hIBP : ∀ (d : ArchDir) {φ γ : AdelicGL2 (𝓞 F) F → ℂ}, Continuous φ → IsArchSmoothAt hw φ → Continuous (archDerivAt hw d φ) →
      Continuous γ → HasCompactSupport γ → IsArchSmoothAt hw γ → Continuous (archDerivAt hw d γ) →
      rightConv F (archDerivAt hw d φ) γ = -rightConv F φ (archDerivAt hw d γ) := by
    intro d φ γ hφ hφs hφ' hγ hγc hγs hγ'
    have h := (AutomorphicForm.archDerivAt_rightConv_eq_rightConv_deriv_of_isFactorizableTestFn F hw d).2.2 φ γ (fun _ => 1)
      hφ hφs hφ' hγ hγc hγs hγ' continuous_const (fun _ _ => rfl)
    simp only [mul_one] at h
    rw [h, neg_neg]
  have hα1 := hreg hα
  have hDα1 : ∀ d, Continuous (archDerivAt hw d α) ∧ HasCompactSupport (archDerivAt hw d α) := fun d => hreg (hfactD d)
  have hDDα1 : ∀ d d', Continuous (archDerivAt hw d (archDerivAt hw d' α)) := fun d d' => (hreg (hfactDD d d')).1

  have e1 : rightConv F (archDerivAt hw .H (archDerivAt hw .H x)) α = rightConv F x (archDerivAt hw .H (archDerivAt hw .H α)) := by
    rw [hIBP .H (hD1 .H) (hxs.archDerivAt .H) (hD2 .H .H) hα1.1 hα1.2 hαs (hDα1 .H).1,
      hIBP .H hxc hxs (hD1 .H) (hDα1 .H).1 (hDα1 .H).2 (hαs.archDerivAt .H) (hDDα1 .H .H), neg_neg]

  have e2 : rightConv F (archDerivAt hw .H x) α = -rightConv F x (archDerivAt hw .H α) :=
    hIBP .H hxc hxs (hD1 .H) hα1.1 hα1.2 hαs (hDα1 .H).1

  have e3 : rightConv F (archDerivAt hw .E (archDerivAt hw .Fm x)) α = rightConv F x (archDerivAt hw .Fm (archDerivAt hw .E α)) := by
    rw [hIBP .E (hD1 .Fm) (hxs.archDerivAt .Fm) (hD2 .E .Fm) hα1.1 hα1.2 hαs (hDα1 .E).1,
      hIBP .Fm hxc hxs (hD1 .Fm) (hDα1 .E).1 (hDα1 .E).2 (hαs.archDerivAt .E) (hDDα1 .Fm .E), neg_neg]
  have hΩR : rightConv F (archCasimirAt hw x) α =
      rightConv F x (-((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) + (1 / 2 : ℂ) • archDerivAt hw .H α +
        archDerivAt hw .Fm (archDerivAt hw .E α))) := by
    have c4 : Continuous ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H x) - (1 / 2 : ℂ) • archDerivAt hw .H x) :=
      ((hD2 .H .H).const_smul (1 / 4 : ℂ)).sub ((hD1 .H).const_smul (1 / 2 : ℂ))
    have c5 : Continuous ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H x)) := (hD2 .H .H).const_smul (1 / 4 : ℂ)
    have c6 : Continuous ((1 / 2 : ℂ) • archDerivAt hw .H x) := (hD1 .H).const_smul (1 / 2 : ℂ)
    have c7 : Continuous ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) + (1 / 2 : ℂ) • archDerivAt hw .H α) :=
      ((hDDα1 .H .H).const_smul (1 / 4 : ℂ)).add ((hDα1 .H).1.const_smul (1 / 2 : ℂ))
    have s7 : HasCompactSupport ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) + (1 / 2 : ℂ) • archDerivAt hw .H α) :=
      (hcs_smul _ (hreg (hfactDD .H .H)).2).add (hcs_smul _ (hDα1 .H).2)
    have c8 : Continuous ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α)) := (hDDα1 .H .H).const_smul (1 / 4 : ℂ)
    have s8 : HasCompactSupport ((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α)) := hcs_smul _ (hreg (hfactDD .H .H)).2
    have c9 : Continuous ((1 / 2 : ℂ) • archDerivAt hw .H α) := (hDα1 .H).1.const_smul (1 / 2 : ℂ)
    have s9 : HasCompactSupport ((1 / 2 : ℂ) • archDerivAt hw .H α) := hcs_smul _ (hDα1 .H).2
    rw [archCasimirAt, rightConv_neg_left, rightConv_neg_right,
      rightConv_add_left F (u := (1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H x) - (1 / 2 : ℂ) • archDerivAt hw .H x)
        (w := archDerivAt hw .E (archDerivAt hw .Fm x)) c4 (hD2 .E .Fm) hα1.1 hα1.2,
      rightConv_sub_left (u := (1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H x)) (v := (1 / 2 : ℂ) • archDerivAt hw .H x)
        c5 c6 hα1.1 hα1.2,
      rightConv_smul_left', rightConv_smul_left', e1, e2, e3,
      rightConv_add_right hxc (β₁ := (1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) + (1 / 2 : ℂ) • archDerivAt hw .H α)
        (β₂ := archDerivAt hw .Fm (archDerivAt hw .E α)) c7 s7 (hDDα1 .Fm .E) (hreg (hfactDD .Fm .E)).2,
      rightConv_add_right hxc (β₁ := (1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α)) (β₂ := (1 / 2 : ℂ) • archDerivAt hw .H α)
        c8 s8 c9 s9,
      rightConv_smul_right, rightConv_smul_right, smul_neg, sub_neg_eq_add]

  have hnat : -((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) + (1 / 2 : ℂ) • archDerivAt hw .H α +
        archDerivAt hw .Fm (archDerivAt hw .E α)) = archCasimirAt hw α := by
    funext y
    show _ = (-((1 / 4 : ℂ) • archDerivAt hw .H (archDerivAt hw .H α) - (1 / 2 : ℂ) • archDerivAt hw .H α +
      archDerivAt hw .E (archDerivAt hw .Fm α))) y
    simp only [Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, rel_Fm_E hw hαs y]
    ring
  rw [hΩL, hLR, hΩR, hnat]

end CommConv17

end

theorem solution
    (K : Type) [Field K] [NumberField K]
    (w : InfinitePlace K) (hw : w.IsReal)
    (x : AdelicGL2 (𝓞 K) K → ℂ) (hxc : Continuous x) (hxs : IsArchSmoothAt hw x)
    (hD1 : ∀ d : ArchDir, Continuous (archDerivAt hw d x))
    (hD2 : ∀ d d' : ArchDir, Continuous (archDerivAt hw d (archDerivAt hw d' x))) :
    ∀ (f : AdelicGL2 (𝓞 K) K → ℂ) (tys : AutomorphicForm.ArchTypeFamily K),
        IsFactorizableTestFn K f → IsArchBiFinite K tys f →
        IsArchSmoothAt hw (rightConv K x f) ∧
        (∀ d : ArchDir, Continuous (archDerivAt hw d (rightConv K x f))) ∧
        (∀ d d' : ArchDir, Continuous (archDerivAt hw d (archDerivAt hw d' (rightConv K x f)))) ∧
        archCasimirAt hw (rightConv K x f) = rightConv K (archCasimirAt hw x) f := by
  intro f tys hf _
  exact CommConv17.main hw x hxc hxs hD1 hD2 f hf
