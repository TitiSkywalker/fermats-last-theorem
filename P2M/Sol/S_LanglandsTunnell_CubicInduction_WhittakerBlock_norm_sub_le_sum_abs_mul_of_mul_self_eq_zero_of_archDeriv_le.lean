import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Connected.Separation
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm

noncomputable section

namespace LanglandsTunnell
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "AdelicGL archComponent3"
namespace RaySupplyK1
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

open _root_.WhittakerBlock LanglandsTunnell.CubicInduction.WhittakerBlock AutomorphicForm AutomorphicForm.StandardKernel Matrix

abbrev G3 : Type := AdelicGL 3 (𝓞 ℚ) ℚ
abbrev M3 : Type := Matrix (Fin 3) (Fin 3) ℝ

def ofRealHom : ℝ →+* InfiniteAdeleRing ℚ :=
  RingHom.pi fun v => (InfinitePlace.Completion.ringEquivRealOfIsReal (IsTotallyReal.isReal v)).symm.toRingHom

def liftR : GL (Fin 3) ℝ →* GL (Fin 3) (InfiniteAdeleRing ℚ) :=
  Units.map (ofRealHom.mapMatrix (m := Fin 3)).toMonoidHom

def E : GL (Fin 3) ℝ →* G3 := (archInclN (Fin 3) ℚ).comp liftR

def toGL (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) : GL (Fin 3) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (Matrix.of e) h

@[scoped simp] theorem coe_toGL (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) : (toGL e h : M3) = Matrix.of e := rfl

theorem archRealLift3_eq_E (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) :
    archRealLift3 e = E (toGL e h) := by
  have hmat : archRealMat3 e = ((E (toGL e h) : G3) : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) := rfl
  have hu : IsUnit (archRealMat3 e) := by rw [hmat]; exact Units.isUnit _
  unfold archRealLift3
  rw [dif_pos hu]
  exact Units.ext (by rw [IsUnit.unit_spec, hmat])

theorem archRealLift3_mul (e e' : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) (h' : (Matrix.of e').det ≠ 0) :
    archRealLift3 e * archRealLift3 e' = archRealLift3 (fun i j => (Matrix.of e * Matrix.of e') i j) := by
  have hh : (Matrix.of fun i j => (Matrix.of e * Matrix.of e') i j).det ≠ 0 := by
    rw [show (Matrix.of fun i j => (Matrix.of e * Matrix.of e') i j) = Matrix.of e * Matrix.of e' from rfl,
      Matrix.det_mul]
    exact mul_ne_zero h h'
  rw [archRealLift3_eq_E e h, archRealLift3_eq_E e' h', archRealLift3_eq_E _ hh, ← map_mul]
  congr 1
  exact Units.ext rfl

abbrev Arr : Type := Fin 3 → Fin 3 → ℝ

def idA : Arr := fun a b => if a = b then (1 : ℝ) else 0

def El (i j : Fin 3) : Arr := fun a b => if a = i ∧ b = j then (1 : ℝ) else 0

def sgl (i j : Fin 3) (s : ℝ) : Arr := fun a b => (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then s else 0

def mulA (e e' : Arr) : Arr := fun a b => (Matrix.of e * Matrix.of e') a b

theorem of_mulA (e e' : Arr) : Matrix.of (mulA e e') = Matrix.of e * Matrix.of e' := rfl

theorem of_idA : Matrix.of idA = (1 : M3) := by
  ext a b; simp [idA, Matrix.one_apply]

theorem sgl_eq (i j : Fin 3) (s : ℝ) : sgl i j s = idA + s • El i j := by
  funext a b
  simp only [sgl, idA, El, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]

theorem mulA_idA (e : Arr) : mulA e idA = e := by
  have : Matrix.of (mulA e idA) = Matrix.of e := by rw [of_mulA, of_idA, Matrix.mul_one]
  exact this

theorem mulA_add (e x y : Arr) : mulA e (x + y) = mulA e x + mulA e y := by
  have : Matrix.of (mulA e (x + y)) = Matrix.of (mulA e x) + Matrix.of (mulA e y) := by
    rw [of_mulA, of_mulA, of_mulA, show Matrix.of (x + y) = Matrix.of x + Matrix.of y from rfl, Matrix.mul_add]
  exact this

theorem mulA_smul (e : Arr) (s : ℝ) (x : Arr) : mulA e (s • x) = s • mulA e x := by
  have : Matrix.of (mulA e (s • x)) = s • Matrix.of (mulA e x) := by
    rw [of_mulA, of_mulA, show Matrix.of (s • x) = s • Matrix.of x from rfl, Matrix.mul_smul]
  exact this

theorem add_mulA (x y e : Arr) : mulA (x + y) e = mulA x e + mulA y e := by
  have : Matrix.of (mulA (x + y) e) = Matrix.of (mulA x e) + Matrix.of (mulA y e) := by
    rw [of_mulA, of_mulA, of_mulA, show Matrix.of (x + y) = Matrix.of x + Matrix.of y from rfl, Matrix.add_mul]
  exact this

theorem smul_mulA (s : ℝ) (x e : Arr) : mulA (s • x) e = s • mulA x e := by
  have : Matrix.of (mulA (s • x) e) = s • Matrix.of (mulA x e) := by
    rw [of_mulA, of_mulA, show Matrix.of (s • x) = s • Matrix.of x from rfl, Matrix.smul_mul]
  exact this

def mulRightL (K : Arr) : Arr →L[ℝ] Arr :=
  LinearMap.toContinuousLinearMap
    { toFun := fun e => mulA e K
      map_add' := fun x y => add_mulA x y K
      map_smul' := fun s x => smul_mulA s x K }

@[scoped simp] theorem mulRightL_apply (K e : Arr) : mulRightL K e = mulA e K := rfl

def mulLeftL (K : Arr) : Arr →L[ℝ] Arr :=
  LinearMap.toContinuousLinearMap
    { toFun := fun e => mulA K e
      map_add' := fun x y => mulA_add K x y
      map_smul' := fun s x => mulA_smul K s x }

@[scoped simp] theorem mulLeftL_apply (K e : Arr) : mulLeftL K e = mulA K e := rfl

def U3 : Set Arr := {e | (Matrix.of e).det ≠ 0}

theorem continuous_det_of : Continuous fun e : Arr => (Matrix.of e).det := by
  have : Continuous fun e : Arr => Matrix.of e := by
    refine continuous_matrix fun i j => ?_
    exact (continuous_apply j).comp (continuous_apply i)
  exact this.matrix_det

theorem isOpen_U3 : IsOpen U3 :=
  isOpen_ne_fun continuous_det_of continuous_const

theorem det_sgl (i j : Fin 3) (s : ℝ) : (Matrix.of (sgl i j s)).det = if i = j then 1 + s else 1 := by
  fin_cases i <;> fin_cases j <;> simp [Matrix.det_fin_three, sgl]

theorem sgl_mem_U3 (i j : Fin 3) {s : ℝ} (hs : |s| < 1) : sgl i j s ∈ U3 := by
  change (Matrix.of (sgl i j s)).det ≠ 0
  rw [det_sgl]
  split_ifs
  · have := abs_lt.mp hs
    intro h; linarith [this.1]
  · exact one_ne_zero

theorem eventually_sgl_mem_U3 (i j : Fin 3) : ∀ᶠ s in nhds (0 : ℝ), sgl i j s ∈ U3 := by
  have : Set.Ioo (-1 : ℝ) 1 ∈ nhds (0 : ℝ) := Ioo_mem_nhds (by norm_num) (by norm_num)
  filter_upwards [this] with s hs
  exact sgl_mem_U3 i j (abs_lt.mpr hs)

def Φ (φ : G3 → ℂ) (g : G3) : Arr → ℂ := fun e => φ (g * archRealLift3 e)

theorem contDiffAt_Φ {φ : G3 → ℂ} (hφ : IsArchSmooth3 φ) (g : G3) {e : Arr} (he : e ∈ U3) :
    ContDiffAt ℝ (⊤ : ℕ∞) (Φ φ g) e :=
  (hφ g).contDiffAt (isOpen_U3.mem_nhds he)

theorem differentiableAt_Φ {φ : G3 → ℂ} (hφ : IsArchSmooth3 φ) (g : G3) {e : Arr} (he : e ∈ U3) :
    DifferentiableAt ℝ (Φ φ g) e :=
  (contDiffAt_Φ hφ g he).differentiableAt (by simp)

theorem line_eventuallyEq (φ : G3 → ℂ) (g : G3) {e : Arr} (he : e ∈ U3) (i j : Fin 3) :
    (fun s : ℝ => φ (g * archRealLift3 e * archRealLift3 (sgl i j s))) =ᶠ[nhds 0]
      fun s => Φ φ g (e + s • mulA e (El i j)) := by
  filter_upwards [eventually_sgl_mem_U3 i j] with s hs
  have harr : (fun a b => (Matrix.of e * Matrix.of (sgl i j s)) a b) = e + s • mulA e (El i j) := by
    change mulA e (sgl i j s) = e + s • mulA e (El i j)
    rw [sgl_eq, mulA_add, mulA_smul, mulA_idA]
  change φ _ = φ _
  rw [mul_assoc, archRealLift3_mul e _ he hs, harr]

theorem hasDerivAt_line {φ : G3 → ℂ} {g : G3} {e : Arr} (he : e ∈ U3) (hd : DifferentiableAt ℝ (Φ φ g) e)
    (i j : Fin 3) :
    HasDerivAt (fun s : ℝ => φ (g * archRealLift3 e * archRealLift3 (sgl i j s)))
      (fderiv ℝ (Φ φ g) e (mulA e (El i j))) 0 := by
  refine HasDerivAt.congr_of_eventuallyEq ?_ (line_eventuallyEq φ g he i j)
  have hline : HasDerivAt (fun s : ℝ => e + s • mulA e (El i j)) (mulA e (El i j)) 0 := by
    have := ((hasDerivAt_id (0 : ℝ)).smul_const (mulA e (El i j))).const_add e
    simpa using this
  have h0 : e = (fun s : ℝ => e + s • mulA e (El i j)) 0 := by simp
  have hcomp := HasFDerivAt.comp_hasDerivAt_of_eq (x := (0 : ℝ)) hd.hasFDerivAt hline h0
  exact hcomp

theorem archDeriv_apply_mul_lift {φ : G3 → ℂ} (hφ : IsArchSmooth3 φ) (g : G3) {e : Arr} (he : e ∈ U3)
    (i j : Fin 3) :
    archDeriv i j φ (g * archRealLift3 e) = fderiv ℝ (Φ φ g) e (mulA e (El i j)) :=
  (hasDerivAt_line he (differentiableAt_Φ hφ g he) i j).deriv

end LanglandsTunnell.CubicInduction.RaySupplyK1
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction.RaySupplyK1"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction.RaySupplyK1"

open _root_.LanglandsTunnell.CubicInduction _root_.P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_norm_sub_le_sum_abs_mul_of_mul_self_eq_zero_of_archDeriv_le.LanglandsTunnell.CubicInduction LanglandsTunnell.CubicInduction.RaySupplyK1 _root_.WhittakerBlock LanglandsTunnell.CubicInduction.WhittakerBlock in
theorem solution
    (F : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hF : WhittakerBlock.IsArchSmooth3 F) (x : AdelicGL 3 (𝓞 ℚ) ℚ)
    (e : Fin 3 → Fin 3 → ℝ) (he : (Matrix.of e).det ≠ 0)
    (Y : Matrix (Fin 3) (Fin 3) ℝ) (hY : Y * Y = 0) (B : ℝ)
    (hB : ∀ s ∈ Set.Icc (0 : ℝ) 1, ∀ i j : Fin 3,
      ‖archDeriv i j F (x * WhittakerBlock.archRealLift3 (fun a b => ((1 + s • Y) * Matrix.of e) a b))‖ ≤ B) :
    ‖F (x * WhittakerBlock.archRealLift3 e) -
        F (x * WhittakerBlock.archRealLift3 (fun a b => ((1 + Y) * Matrix.of e) a b))‖ ≤
      (∑ i : Fin 3, ∑ j : Fin 3, |((Matrix.of e)⁻¹ * Y * Matrix.of e) i j|) * B := by
  classical

  set a : ℝ → Arr := fun s => fun i j => ((1 + s • Y) * Matrix.of e) i j with ha
  set V : Arr := fun i j => (Y * Matrix.of e) i j with hV
  set Z : Arr := fun i j => ((Matrix.of e)⁻¹ * Y * Matrix.of e) i j with hZ
  have hofa : ∀ s, Matrix.of (a s) = (1 + s • Y) * Matrix.of e := fun s => rfl
  have hdet1 : ∀ s : ℝ, ((1 : Matrix (Fin 3) (Fin 3) ℝ) + s • Y).det ≠ 0 := by
    intro s h0
    have h2 : (s • Y) * (s • Y) = 0 := by rw [smul_mul_assoc, mul_smul_comm, hY, smul_zero, smul_zero]
    have hmul : ((1 : Matrix (Fin 3) (Fin 3) ℝ) + s • Y) * (1 - s • Y) = 1 := by
      rw [add_mul, mul_sub, mul_sub, one_mul, one_mul, mul_one, h2, sub_zero]
      abel
    have := congrArg Matrix.det hmul
    rw [Matrix.det_mul, h0, zero_mul, Matrix.det_one] at this
    exact zero_ne_one this
  have ha_mem : ∀ s, a s ∈ U3 := by
    intro s
    change (Matrix.of (a s)).det ≠ 0
    rw [hofa, Matrix.det_mul]
    exact mul_ne_zero (hdet1 s) he

  have ha_eq : ∀ s, a s = e + s • V := by
    intro s; funext i j
    simp only [ha, hV, Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_mul, one_mul, Matrix.add_apply,
      Matrix.smul_mul, Matrix.smul_apply, Matrix.of_apply]
  have ha_deriv : ∀ s, HasDerivAt a V s := by
    intro s
    have h := ((hasDerivAt_id s).smul_const V).const_add e
    simp only [one_smul] at h
    have : a = fun s => e + s • V := funext ha_eq
    rw [this]; exact h

  have hVZ : ∀ s, V = mulA (a s) Z := by
    intro s
    have : Matrix.of V = Matrix.of (mulA (a s) Z) := by
      rw [of_mulA, hofa]
      change Y * Matrix.of e = (1 + s • Y) * Matrix.of e * ((Matrix.of e)⁻¹ * Y * Matrix.of e)
      rw [Matrix.mul_assoc ((1 : Matrix (Fin 3) (Fin 3) ℝ) + s • Y), ← Matrix.mul_assoc (Matrix.of e),
        ← Matrix.mul_assoc (Matrix.of e), Matrix.mul_nonsing_inv _ (by simpa [Matrix.isUnit_iff_isUnit_det] using he),
        Matrix.one_mul, ← Matrix.mul_assoc, add_mul, one_mul, smul_mul_assoc, hY, smul_zero, add_zero]
    exact this

  have hZsum : Z = ∑ i : Fin 3, ∑ j : Fin 3, Z i j • El i j := by
    funext p q
    simp only [Finset.sum_apply, Pi.smul_apply, El, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_eq_single p, Finset.sum_eq_single q]
    · simp
    · intro j _ hj; simp [Ne.symm hj]
    · intro h; exact absurd (Finset.mem_univ q) h
    · intro i _ hi; simp [Ne.symm hi]
    · intro h; exact absurd (Finset.mem_univ p) h

  set φ : ℝ → ℂ := fun s => Φ F x (a s) with hφ
  have hφ_deriv : ∀ s, HasDerivAt φ (fderiv ℝ (Φ F x) (a s) V) s := fun s =>
    HasFDerivAt.comp_hasDerivAt_of_eq (x := s) (differentiableAt_Φ hF x (ha_mem s)).hasFDerivAt (ha_deriv s) rfl
  have hderiv_eq : ∀ s, fderiv ℝ (Φ F x) (a s) V =
      ∑ i : Fin 3, ∑ j : Fin 3, Z i j • archDeriv i j F (x * archRealLift3 (a s)) := by
    intro s
    have h1 : mulA (a s) Z = ∑ i : Fin 3, ∑ j : Fin 3, Z i j • mulA (a s) (El i j) := by
      conv_lhs => rw [hZsum]
      simp only [← mulLeftL_apply, map_sum, map_smul]
    rw [hVZ s, h1, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, archDeriv_apply_mul_lift hF x (ha_mem s) i j]

  have hbound : ∀ s ∈ Set.Ico (0 : ℝ) 1, ‖fderiv ℝ (Φ F x) (a s) V‖ ≤ (∑ i : Fin 3, ∑ j : Fin 3, |Z i j|) * B := by
    intro s hs
    rw [hderiv_eq s, Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (hB s ⟨hs.1, hs.2.le⟩ i j) (abs_nonneg _)

  have hmvt := norm_image_sub_le_of_norm_deriv_le_segment_01'
    (fun s _ => (hφ_deriv s).hasDerivWithinAt) hbound
  have h0 : φ 0 = F (x * archRealLift3 e) := by
    simp only [hφ, Φ, ha, zero_smul, add_zero, Matrix.one_mul, Matrix.of_apply]
  have h1 : φ 1 = F (x * archRealLift3 (fun a b => ((1 + Y) * Matrix.of e) a b)) := by
    simp only [hφ, Φ, ha, one_smul]
  rw [h0, h1] at hmvt
  rwa [norm_sub_rev]
