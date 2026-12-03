import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_LanglandsTunnell_CubicInduction_WhittakerBlock
import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology
import Definitions.Def_Mathlib_Topology_Algebra_ContinuousMonoidHom
import Definitions.Def_Mathlib_Topology_Algebra_Group_Units
import Definitions.Def_Mathlib_Topology_Algebra_Module_Quotient
import Theorems.Thm_LanglandsTunnell_CubicInduction_whittaker3_upperUnipotent3_mul_and_norm_whittaker3_unipotentSubgroup3_mul
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Nat.Choose.Sum
import P2M.Sol.S_LanglandsTunnell_CubicInduction_expLogSum_coeff_eq_zero_of_re_lt_of_norm_le_rpow
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

namespace R1CuspDeriv

open MeasureTheory Filter Metric Topology
open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

section Engine

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
variable (ν : Measure X) [IsFiniteMeasure ν] {C : Set X}

end Engine

section Arch

def ofRealHom : ℝ →+* InfiniteAdeleRing ℚ :=
  RingHom.pi fun v => (InfinitePlace.Completion.ringEquivRealOfIsReal (IsTotallyReal.isReal v)).symm.toRingHom

theorem realCoord_ofReal (r : ℝ) : StandardKernel.realCoord (StandardKernel.ofReal r) = r := by
  show (InfinitePlace.Completion.ringEquivRealOfIsReal Rat.isReal_infinitePlace)
    ((InfinitePlace.Completion.ringEquivRealOfIsReal _).symm r) = r
  exact RingEquiv.apply_symm_apply _ _

def rho : Matrix (Fin 3) (Fin 3) ℝ →+* Matrix (Fin 3) (Fin 3) (InfiniteAdeleRing ℚ) := ofRealHom.mapMatrix

def psi : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ) →+* Matrix (Fin 3) (Fin 3) ℝ :=
  (StandardKernel.realCoord.comp (AdelicLevel.adeleArch (𝓞 ℚ) ℚ)).mapMatrix

theorem psi_archRealMat3 (e : Matrix (Fin 3) (Fin 3) ℝ) : psi (WhittakerBlock.archRealMat3 e) = e := by
  ext i j
  change StandardKernel.realCoord (AdelicLevel.adeleArch (𝓞 ℚ) ℚ (archMatrixInclN (Fin 3) ℚ (rho e) i j)) = e i j
  rw [adeleArch_archMatrixInclN]
  exact realCoord_ofReal (e i j)

theorem isUnit_archRealMat3_iff (e : Matrix (Fin 3) (Fin 3) ℝ) :
    IsUnit (WhittakerBlock.archRealMat3 e) ↔ e.det ≠ 0 := by
  constructor
  · intro h
    have h' := h.map psi
    rw [psi_archRealMat3, Matrix.isUnit_iff_isUnit_det] at h'
    exact h'.ne_zero
  · intro h
    have hu : IsUnit e := (Matrix.isUnit_iff_isUnit_det e).mpr (isUnit_iff_ne_zero.mpr h)
    exact hu.map ((archMatrixInclHomN (Fin 3) ℚ).comp rho.toMonoidHom)

def liftGL : GL (Fin 3) ℝ →* AdelicGL 3 (𝓞 ℚ) ℚ := (archInclN (Fin 3) ℚ).comp (Units.map rho.toMonoidHom)

def toGL (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) : GL (Fin 3) ℝ :=
  Matrix.nonsingInvUnit e (isUnit_iff_ne_zero.mpr h)

@[scoped simp] theorem coe_toGL (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) : (toGL e h : Matrix (Fin 3) (Fin 3) ℝ) = e :=
  rfl

theorem archRealLift3_eq (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) :
    WhittakerBlock.archRealLift3 e = liftGL (toGL e h) := by
  unfold WhittakerBlock.archRealLift3
  rw [dif_pos ((isUnit_archRealMat3_iff e).mpr h)]
  exact Units.ext (by rw [IsUnit.unit_spec]; rfl)

theorem coe_archRealLift3 (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) :
    ((WhittakerBlock.archRealLift3 e : AdelicGL 3 (𝓞 ℚ) ℚ) : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) =
      WhittakerBlock.archRealMat3 e := by
  rw [archRealLift3_eq e h]; rfl

theorem archRealLift3_mul (e e' : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) (h' : (Matrix.of e').det ≠ 0) :
    WhittakerBlock.archRealLift3 (Matrix.of e * Matrix.of e') =
      WhittakerBlock.archRealLift3 e * WhittakerBlock.archRealLift3 e' := by
  have hm : (Matrix.of e * Matrix.of e').det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero h h'
  have h1 : WhittakerBlock.archRealLift3 e = liftGL (toGL (Matrix.of e) h) := archRealLift3_eq (Matrix.of e) h
  have h2 : WhittakerBlock.archRealLift3 e' = liftGL (toGL (Matrix.of e') h') := archRealLift3_eq (Matrix.of e') h'
  rw [archRealLift3_eq _ hm, h1, h2, ← map_mul liftGL]
  congr 1
  exact Units.ext rfl

theorem archRealLift3_one : WhittakerBlock.archRealLift3 (1 : Matrix (Fin 3) (Fin 3) ℝ) = 1 := by
  rw [archRealLift3_eq _ (by simp)]
  have : toGL 1 (by simp) = 1 := Units.ext rfl
  rw [this, map_one]

def cfun (i j : Fin 3) (s : ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun a b => (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then s else 0

def kap (i j : Fin 3) (s : ℝ) : ℝ := 1 + if i = j then s else 0

theorem of_cfun (i j : Fin 3) (s : ℝ) : Matrix.of (cfun i j s) = 1 + s • Matrix.single i j (1 : ℝ) := by
  ext a b
  simp only [cfun, Matrix.of_apply, Matrix.add_apply, Matrix.one_apply, Matrix.smul_apply, Matrix.single_apply,
    smul_eq_mul, mul_ite, mul_one, mul_zero]
  congr 1
  by_cases h : a = i ∧ b = j
  · rw [if_pos h, if_pos ⟨h.1.symm, h.2.symm⟩]
  · rw [if_neg h, if_neg (fun h' => h ⟨h'.1.symm, h'.2.symm⟩)]

theorem det_cfun (i j : Fin 3) (s : ℝ) : (Matrix.of (cfun i j s)).det = kap i j s := by
  unfold cfun kap
  fin_cases i <;> fin_cases j <;> simp [Matrix.det_fin_three]

theorem kap_pos (i j : Fin 3) {s : ℝ} (hs : |s| < 1) : 0 < kap i j s := by
  unfold kap
  split_ifs
  · have := (abs_lt.mp hs).1; linarith
  · norm_num

theorem det_cfun_ne (i j : Fin 3) {s : ℝ} (hs : |s| < 1) : (Matrix.of (cfun i j s)).det ≠ 0 := by
  rw [det_cfun]; exact (kap_pos i j hs).ne'

def U : Set (Fin 3 → Fin 3 → ℝ) := {e | (Matrix.of e).det ≠ 0}

theorem isOpen_U : IsOpen U := by
  have hc : Continuous fun e : Fin 3 → Fin 3 → ℝ => (Matrix.of e).det :=
    (continuous_id : Continuous fun e : Fin 3 → Fin 3 → ℝ => Matrix.of e).matrix_det
  exact isOpen_compl_singleton.preimage hc

def L (i j : Fin 3) (s : ℝ) : AdelicGL 3 (𝓞 ℚ) ℚ := WhittakerBlock.archRealLift3 (cfun i j s)

theorem archDeriv_apply (i j : Fin 3) (φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (g : AdelicGL 3 (𝓞 ℚ) ℚ) :
    WhittakerBlock.archDeriv i j φ g = deriv (fun s => φ (g * L i j s)) 0 := rfl

variable {Φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ}

theorem differentiableAt_slice (hΦ : WhittakerBlock.IsArchSmooth3 Φ) (h : AdelicGL 3 (𝓞 ℚ) ℚ)
    {e : Fin 3 → Fin 3 → ℝ} (he : e ∈ U) :
    DifferentiableAt ℝ (fun e : Fin 3 → Fin 3 → ℝ => Φ (h * WhittakerBlock.archRealLift3 e)) e :=
  ((hΦ h).differentiableOn (by simp)).differentiableAt (isOpen_U.mem_nhds he)

def mulE (i j : Fin 3) (e : Fin 3 → Fin 3 → ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun a b => (Matrix.of e * Matrix.single i j (1 : ℝ)) a b

theorem mulE_eq (i j : Fin 3) : mulE i j = fun e a b => if b = j then e a i else 0 := by
  funext e a b
  simp only [mulE, Matrix.mul_apply, Matrix.of_apply, Matrix.single_apply, mul_ite, mul_one, mul_zero]
  by_cases hb : b = j
  · rw [if_pos hb, Finset.sum_eq_single i (fun k _ hk => if_neg (fun h => hk h.1.symm)) (by simp)]
    rw [if_pos ⟨rfl, hb.symm⟩]
  · rw [if_neg hb]
    exact Finset.sum_eq_zero fun k _ => if_neg fun h => hb h.2.symm

theorem of_mul_of_cfun (i j : Fin 3) (e : Fin 3 → Fin 3 → ℝ) (τ : ℝ) :
    Matrix.of e * Matrix.of (cfun i j τ) = Matrix.of (e + τ • mulE i j e) := by
  rw [of_cfun, mul_add, mul_one, Matrix.mul_smul]
  rfl

theorem hasDerivAt_mul_cfun (i j : Fin 3) (e : Fin 3 → Fin 3 → ℝ) :
    HasDerivAt (fun τ : ℝ => e + τ • mulE i j e) (mulE i j e) 0 := by
  have h := ((hasDerivAt_id (0 : ℝ)).smul_const (mulE i j e)).const_add e
  rw [one_smul] at h
  exact h

theorem archDeriv_slice_eq (hΦ : WhittakerBlock.IsArchSmooth3 Φ) (g : AdelicGL 3 (𝓞 ℚ) ℚ) (i j : Fin 3)
    {e : Fin 3 → Fin 3 → ℝ} (he : e ∈ U) :
    WhittakerBlock.archDeriv i j Φ (g * WhittakerBlock.archRealLift3 e) =
      fderiv ℝ (fun e' : Fin 3 → Fin 3 → ℝ => Φ (g * WhittakerBlock.archRealLift3 e')) e (mulE i j e) := by
  rw [archDeriv_apply]
  have hev : (fun τ => Φ (g * WhittakerBlock.archRealLift3 e * L i j τ)) =ᶠ[𝓝 0]
      (fun e' : Fin 3 → Fin 3 → ℝ => Φ (g * WhittakerBlock.archRealLift3 e')) ∘ fun τ => e + τ • mulE i j e := by
    have hnb : ball (0 : ℝ) 1 ∈ 𝓝 (0 : ℝ) := isOpen_ball.mem_nhds (by simp)
    filter_upwards [hnb] with τ hτ
    have hτ' : |τ| < 1 := by simpa [Real.dist_eq] using hτ
    simp only [Function.comp_apply, L]
    rw [mul_assoc, ← archRealLift3_mul e (cfun i j τ) he (det_cfun_ne i j hτ'), of_mul_of_cfun]
    rfl
  rw [hev.deriv_eq]
  exact ((differentiableAt_slice hΦ g he).hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ)
    (hasDerivAt_mul_cfun i j e) (by simp)).deriv

end Arch

section Cusp

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

def ν0 : Measure (AdeleRing (𝓞 ℚ) ℚ) :=
  ProbabilityTheory.cond (NumberField.AdelicHaar.adelicAddHaar (𝓞 ℚ) ℚ) (AdelicBox.adelicBox ℚ)

scoped instance : IsProbabilityMeasure ν0 := AdelicBox.isProbabilityMeasure_cond_adelicBox ℚ

scoped instance : SecondCountableTopology (AdeleRing (𝓞 ℚ) ℚ) := NumberField.AdeleRing.secondCountableTopology ℚ

variable (u : AdeleRing (𝓞 ℚ) ℚ → AdeleRing (𝓞 ℚ) ℚ → AdelicGL 3 (𝓞 ℚ) ℚ)
  (hu : Continuous fun p : AdeleRing (𝓞 ℚ) ℚ × AdeleRing (𝓞 ℚ) ℚ => u p.1 p.2)

include hu

end Cusp

section Words

end Words

section Radicals

end Radicals

end R1CuspDeriv
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

section CentralChar

open IsDedekindDomain NumberField AutomorphicForm Filter Topology
open LanglandsTunnell.CubicInduction R1CuspDeriv

local notation "GA" => AdelicGL 3 (𝓞 ℚ) ℚ

def DS.idArr : Fin 3 → Fin 3 → ℝ := fun a b => if a = b then (1 : ℝ) else 0

theorem DS.of_idArr : Matrix.of DS.idArr = (1 : Matrix (Fin 3) (Fin 3) ℝ) := by
  ext a b; simp [DS.idArr, Matrix.one_apply]

theorem DS.of_smul_idArr (lam : ℝ) : Matrix.of (lam • DS.idArr) = lam • (1 : Matrix (Fin 3) (Fin 3) ℝ) := by
  rw [← DS.of_idArr]; rfl

theorem DS.det_smul_idArr {lam : ℝ} (hlam : lam ≠ 0) : (Matrix.of (lam • DS.idArr)).det ≠ 0 := by
  rw [DS.of_smul_idArr, Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]
  exact pow_ne_zero _ hlam

noncomputable def DS.scal (lam : ℝ) : GA := WhittakerBlock.archRealLift3 (lam • DS.idArr)

theorem DS.scal_one : DS.scal 1 = 1 := by
  show WhittakerBlock.archRealLift3 (Matrix.of ((1 : ℝ) • DS.idArr)) = 1
  rw [one_smul, DS.of_idArr]; exact archRealLift3_one

theorem DS.scal_mul {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) : DS.scal a * DS.scal b = DS.scal (a * b) := by
  unfold DS.scal
  rw [← archRealLift3_mul _ _ (DS.det_smul_idArr ha) (DS.det_smul_idArr hb)]
  congr 1
  show (Matrix.of (a • DS.idArr) * Matrix.of (b • DS.idArr) : Matrix (Fin 3) (Fin 3) ℝ) = Matrix.of ((a * b) • DS.idArr)
  rw [DS.of_smul_idArr, DS.of_smul_idArr, DS.of_smul_idArr, smul_mul_smul_comm, one_mul, mul_smul]

theorem DS.sum_mulE_idArr : ∑ i : Fin 3, mulE i i DS.idArr = DS.idArr := by
  funext a b
  simp only [Finset.sum_apply, mulE_eq, DS.idArr, Fin.sum_univ_three]
  fin_cases a <;> fin_cases b <;> simp

theorem DS.casimir1_eq_fderiv {u : GA → ℂ} (hsa : WhittakerBlock.IsArchSmooth3 u) (g : GA) :
    WhittakerBlock.casimir1 u g =
      fderiv ℝ (fun e' : Fin 3 → Fin 3 → ℝ => u (g * WhittakerBlock.archRealLift3 e')) DS.idArr DS.idArr := by
  have hid : DS.idArr ∈ U := by
    show (Matrix.of DS.idArr).det ≠ 0
    rw [DS.of_idArr, Matrix.det_one]; exact one_ne_zero
  have hg : g = g * WhittakerBlock.archRealLift3 DS.idArr := by
    rw [show WhittakerBlock.archRealLift3 DS.idArr = WhittakerBlock.archRealLift3 (Matrix.of DS.idArr) from rfl,
      DS.of_idArr, archRealLift3_one, mul_one]
  show ∑ i : Fin 3, WhittakerBlock.archDeriv i i u g = _
  conv_lhs => arg 2; ext i; rw [hg, archDeriv_slice_eq hsa g i i hid]
  rw [← map_sum, DS.sum_mulE_idArr]

theorem DS.apply_mul_scal {u : GA → ℂ} (hsa : WhittakerBlock.IsArchSmooth3 u) {c₁ : ℂ}
    (hc₁ : WhittakerBlock.casimir1 u = c₁ • u) {lam : ℝ} (hlam : 0 < lam) (g : GA) :
    u (g * DS.scal lam) = ((lam : ℝ) : ℂ) ^ c₁ * u g := by
  set F : ℝ → ℂ := fun μ => u (g * DS.scal μ) with hF
  have hslice : ∀ {μ : ℝ}, 0 < μ →
      HasDerivAt F (μ⁻¹ • fderiv ℝ (fun e' : Fin 3 → Fin 3 → ℝ =>
        u (g * DS.scal μ * WhittakerBlock.archRealLift3 e')) DS.idArr DS.idArr) μ := by
    intro μ hμ
    have hev : F =ᶠ[𝓝 μ] fun ν => (fun e' : Fin 3 → Fin 3 → ℝ => u (g * DS.scal μ * WhittakerBlock.archRealLift3 e'))
        ((μ⁻¹ * ν) • DS.idArr) := by
      have hnb : Set.Ioi (0 : ℝ) ∈ 𝓝 μ := isOpen_Ioi.mem_nhds hμ
      filter_upwards [hnb] with ν hν
      have hsc : DS.scal μ * DS.scal (μ⁻¹ * ν) = DS.scal ν := by
        rw [DS.scal_mul hμ.ne' (mul_ne_zero (inv_ne_zero hμ.ne') (ne_of_gt hν)), ← mul_assoc,
          mul_inv_cancel₀ hμ.ne', one_mul]
      show u (g * DS.scal ν) = u (g * DS.scal μ * DS.scal (μ⁻¹ * ν))
      rw [mul_assoc, hsc]
    refine HasDerivAt.congr_of_eventuallyEq ?_ hev
    have hid : DS.idArr ∈ U := by
      show (Matrix.of DS.idArr).det ≠ 0
      rw [DS.of_idArr, Matrix.det_one]; exact one_ne_zero
    have hcurve : HasDerivAt (fun ν : ℝ => (μ⁻¹ * ν) • DS.idArr) (μ⁻¹ • DS.idArr) μ := by
      have h := ((hasDerivAt_id μ).const_mul μ⁻¹).smul_const DS.idArr
      simpa using h
    have hD := differentiableAt_slice hsa (g * DS.scal μ) hid
    have hpt : (fun ν : ℝ => (μ⁻¹ * ν) • DS.idArr) μ = DS.idArr := by
      show (μ⁻¹ * μ) • DS.idArr = DS.idArr
      rw [inv_mul_cancel₀ hμ.ne', one_smul]
    have hD' : HasFDerivAt (fun e' : Fin 3 → Fin 3 → ℝ => u (g * DS.scal μ * WhittakerBlock.archRealLift3 e'))
        (fderiv ℝ (fun e' : Fin 3 → Fin 3 → ℝ => u (g * DS.scal μ * WhittakerBlock.archRealLift3 e')) DS.idArr)
        ((fun ν : ℝ => (μ⁻¹ * ν) • DS.idArr) μ) := by
      rw [hpt]; exact hD.hasFDerivAt
    have hcomp := hD'.comp_hasDerivAt μ hcurve
    rw [map_smul] at hcomp
    exact hcomp
  have hODE : ∀ {μ : ℝ}, 0 < μ → HasDerivAt F ((μ : ℂ)⁻¹ * (c₁ * F μ)) μ := by
    intro μ hμ
    have h := hslice hμ
    have hcas := DS.casimir1_eq_fderiv hsa (g * DS.scal μ)
    rw [hc₁, Pi.smul_apply, smul_eq_mul] at hcas
    rw [← hcas, Complex.real_smul, Complex.ofReal_inv] at h
    exact h
  set H : ℝ → ℂ := fun x => Complex.exp (-(c₁ * x)) * F (Real.exp x) with hH
  have hHd : ∀ x, HasDerivAt H 0 x := by
    intro x
    have h1 : HasDerivAt (fun x : ℝ => Complex.exp (-(c₁ * x))) (Complex.exp (-(c₁ * x)) * (-c₁)) x := by
      have := ((Complex.ofRealCLM.hasDerivAt (x := x)).const_mul c₁).neg.cexp
      simpa [mul_comm] using this
    have h2 : HasDerivAt (fun x : ℝ => F (Real.exp x))
        (Real.exp x • (((Real.exp x : ℝ) : ℂ)⁻¹ * (c₁ * F (Real.exp x)))) x :=
      (hODE (Real.exp_pos x)).scomp x (Real.hasDerivAt_exp x)
    have h := h1.fun_mul h2
    have hex : ((Real.exp x : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.exp_pos x).ne'
    convert h using 1
    all_goals try rfl
    rw [Complex.real_smul]
    field_simp
    ring
  have hHconst : ∀ x, H x = H 0 := fun x =>
    is_const_of_deriv_eq_zero (fun x => (hHd x).differentiableAt) (fun x => (hHd x).deriv) x 0
  have hmain := hHconst (Real.log lam)
  simp only [hH, Real.exp_log hlam, Real.exp_zero, Complex.ofReal_zero, mul_zero, neg_zero, Complex.exp_zero,
    one_mul] at hmain
  have hF1 : F 1 = u g := by simp [hF, DS.scal_one]
  rw [hF1] at hmain
  have hcpow : ((lam : ℝ) : ℂ) ^ c₁ = Complex.exp (c₁ * Real.log lam) := by
    rw [Complex.cpow_def_of_ne_zero (by exact_mod_cast hlam.ne'), ← Complex.ofReal_log hlam.le, mul_comm]
  calc u (g * DS.scal lam) = F lam := rfl
    _ = Complex.exp (c₁ * Real.log lam) * (Complex.exp (-(c₁ * Real.log lam)) * F lam) := by
        rw [← mul_assoc, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero, one_mul]
    _ = ((lam : ℝ) : ℂ) ^ c₁ * u g := by rw [hmain, hcpow]

end CentralChar
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

section Translation

open IsDedekindDomain NumberField AutomorphicForm MeasureTheory NumberField.StandardAddChar
open LanglandsTunnell.CubicInduction R1CuspDeriv

local notation "GA" => AdelicGL 3 (𝓞 ℚ) ℚ
local notation "𝔸" => AdeleRing (𝓞 ℚ) ℚ
local notation "Wh" => whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
  NumberField.StandardAddChar.psiQ

noncomputable def DS.ofR (a : ℝ) : 𝔸 := (ofRealHom a, 0)

theorem DS.ofR_add (a b : ℝ) : DS.ofR a + DS.ofR b = DS.ofR (a + b) := by
  refine Prod.ext ?_ ?_
  · show ofRealHom a + ofRealHom b = ofRealHom (a + b); rw [map_add]
  · show (0 : FiniteAdeleRing (𝓞 ℚ) ℚ) + 0 = 0; rw [add_zero]

noncomputable def DS.cA (lam : ℝ) : 𝔸 := (ofRealHom lam, 1)

theorem DS.psiQ_ofR (a : ℝ) : psiQ (DS.ofR a) = Complex.exp (2 * Real.pi * Complex.I * a) := by
  rw [psiQ_apply]
  show psiArch (ofRealHom a) * psiFin 0 = _
  rw [AddChar.map_zero_eq_one, mul_one, psiArch_apply, finprod_unique, psiArchPlace_apply]
  congr 2
  show (((InfinitePlace.Completion.extensionEmbeddingOfIsReal (IsTotallyReal.isReal _))
      ((InfinitePlace.Completion.ringEquivRealOfIsReal (IsTotallyReal.isReal _)).symm a) : ℝ) : ℂ) = (a : ℂ)
  congr 1
  exact RingEquiv.apply_symm_apply (InfinitePlace.Completion.ringEquivRealOfIsReal _) a

theorem DS.archRealMat3_apply (e : Matrix (Fin 3) (Fin 3) ℝ) (i j : Fin 3) :
    WhittakerBlock.archRealMat3 e i j = ((ofRealHom (e i j), (1 : Matrix (Fin 3) (Fin 3) (FiniteAdeleRing (𝓞 ℚ) ℚ)) i j) : 𝔸) :=
  rfl

theorem DS.mul_scal_comm {lam : ℝ} (hlam : lam ≠ 0) (x : GA) : x * DS.scal lam = DS.scal lam * x := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul]
  have hc : ((DS.scal lam : GA) : Matrix (Fin 3) (Fin 3) 𝔸) = DS.cA lam • (1 : Matrix (Fin 3) (Fin 3) 𝔸) := by
    show ((WhittakerBlock.archRealLift3 (Matrix.of (lam • DS.idArr)) : GA) : Matrix (Fin 3) (Fin 3) 𝔸) = _
    rw [coe_archRealLift3 _ (DS.det_smul_idArr hlam)]
    ext i j
    rw [DS.archRealMat3_apply, Matrix.smul_apply, Matrix.one_apply]
    simp only [Matrix.of_apply, Pi.smul_apply, DS.idArr, smul_eq_mul]
    by_cases hij : i = j
    · subst hij; simp [Matrix.one_apply_eq, DS.cA]
    · simp [Matrix.one_apply_ne hij, hij, DS.cA]; rfl
  rw [hc, Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul]

theorem DS.whittaker3_mul_scal {u : GA → ℂ} (hsa : WhittakerBlock.IsArchSmooth3 u) {c₁ : ℂ}
    (hc₁ : WhittakerBlock.casimir1 u = c₁ • u) {lam : ℝ} (hlam : 0 < lam) (x : GA) :
    Wh u (x * DS.scal lam) = ((lam : ℝ) : ℂ) ^ c₁ * Wh u x := by
  unfold whittaker3
  simp only [← mul_assoc]
  simp_rw [show ∀ (a b c : 𝔸), u (upperUnipotent3 a b c * x * DS.scal lam) * psiQ (-(a + b)) =
      ((lam : ℝ) : ℂ) ^ c₁ * (u (upperUnipotent3 a b c * x) * psiQ (-(a + b))) from
    fun a b c => by rw [DS.apply_mul_scal hsa hc₁ hlam, mul_assoc]]
  simp_rw [integral_const_mul]

noncomputable def DS.dArr (y₁ y₂ : ℝ) : Fin 3 → Fin 3 → ℝ := fun i j => if i = j then ![y₁ * y₂, y₂, 1] i else 0

theorem DS.det_dArr {y₁ y₂ : ℝ} (h₁ : y₁ ≠ 0) (h₂ : y₂ ≠ 0) : (Matrix.of (DS.dArr y₁ y₂)).det ≠ 0 := by
  rw [Matrix.det_fin_three]
  simp [DS.dArr, h₁, h₂]

noncomputable def DS.nArr (t : Fin 3 → Fin 3 → ℝ) (y₁ y₂ : ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun i j => (!![1, y₁ * t 0 1 / t 1 1, y₁ * y₂ * t 0 2 / t 2 2; 0, 1, y₂ * t 1 2 / t 2 2; 0, 0, 1] :
    Matrix (Fin 3) (Fin 3) ℝ) i j

theorem DS.det_nArr (t : Fin 3 → Fin 3 → ℝ) (y₁ y₂ : ℝ) : (Matrix.of (DS.nArr t y₁ y₂)).det ≠ 0 := by
  rw [Matrix.det_fin_three]
  simp [DS.nArr]

theorem DS.archRealLift3_nArr (t : Fin 3 → Fin 3 → ℝ) (y₁ y₂ : ℝ) :
    WhittakerBlock.archRealLift3 (DS.nArr t y₁ y₂) =
      upperUnipotent3 (DS.ofR (y₁ * t 0 1 / t 1 1)) (DS.ofR (y₂ * t 1 2 / t 2 2)) (DS.ofR (y₁ * y₂ * t 0 2 / t 2 2)) := by
  apply Units.ext
  rw [show WhittakerBlock.archRealLift3 (DS.nArr t y₁ y₂) = WhittakerBlock.archRealLift3 (Matrix.of (DS.nArr t y₁ y₂))
    from rfl, coe_archRealLift3 _ (DS.det_nArr t y₁ y₂)]
  ext i j
  rw [DS.archRealMat3_apply]
  fin_cases i <;> fin_cases j <;>
    simp [DS.nArr, DS.ofR, upperUnipotent3] <;> rfl

theorem DS.of_dArr_mul_of (t : Fin 3 → Fin 3 → ℝ) (ht : ∀ i j : Fin 3, j < i → t i j = 0)
    (hpos : ∀ i : Fin 3, 0 < t i i) {y₁ y₂ : ℝ} :
    Matrix.of (DS.dArr y₁ y₂) * Matrix.of t =
      Matrix.of (DS.nArr t y₁ y₂) *
        (Matrix.of (DS.dArr (y₁ * t 0 0 / t 1 1) (y₂ * t 1 1 / t 2 2)) * Matrix.of (t 2 2 • DS.idArr)) := by
  have h10 : t 1 0 = 0 := ht 1 0 (by decide)
  have h20 : t 2 0 = 0 := ht 2 0 (by decide)
  have h21 : t 2 1 = 0 := ht 2 1 (by decide)
  have h1 : t 1 1 ≠ 0 := (hpos 1).ne'
  have h2 : t 2 2 ≠ 0 := (hpos 2).ne'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, DS.dArr, DS.nArr, DS.idArr, h10, h20, h21] <;>
    field_simp

theorem DS.whittaker3_dArr_mul_upperTriangular {u : GA → ℂ}
    (haut : ∀ (γ : GL (Fin 3) ℚ) (g : GA), u (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = u g)
    (hsa : WhittakerBlock.IsArchSmooth3 u) {c₁ : ℂ} (hc₁ : WhittakerBlock.casimir1 u = c₁ • u)
    (t : Fin 3 → Fin 3 → ℝ) (ht : ∀ i j : Fin 3, j < i → t i j = 0) (hpos : ∀ i : Fin 3, 0 < t i i)
    {y₁ y₂ : ℝ} (hy₁ : 0 < y₁) (hy₂ : 0 < y₂) (g : GA) :
    Wh u (WhittakerBlock.archRealLift3 (DS.dArr y₁ y₂) * WhittakerBlock.archRealLift3 t * g) =
      Complex.exp (2 * Real.pi * Complex.I * ((y₁ * t 0 1 / t 1 1 + y₂ * t 1 2 / t 2 2 : ℝ) : ℂ)) *
        ((t 2 2 : ℝ) : ℂ) ^ c₁ *
        Wh u (WhittakerBlock.archRealLift3 (DS.dArr (y₁ * t 0 0 / t 1 1) (y₂ * t 1 1 / t 2 2)) * g) := by
  have hdetT : (Matrix.of t).det ≠ 0 := by
    have h := Matrix.det_of_upperTriangular (M := Matrix.of t) (fun i j hij => ht i j hij)
    rw [h]
    exact Finset.prod_ne_zero_iff.2 fun i _ => (hpos i).ne'
  have hy₁' : 0 < y₁ * t 0 0 / t 1 1 := by have := hpos 0; have := hpos 1; positivity
  have hy₂' : 0 < y₂ * t 1 1 / t 2 2 := by have := hpos 1; have := hpos 2; positivity
  have hprod : WhittakerBlock.archRealLift3 (DS.dArr y₁ y₂) * WhittakerBlock.archRealLift3 t =
      WhittakerBlock.archRealLift3 (DS.nArr t y₁ y₂) *
        (WhittakerBlock.archRealLift3 (DS.dArr (y₁ * t 0 0 / t 1 1) (y₂ * t 1 1 / t 2 2)) * DS.scal (t 2 2)) := by
    rw [DS.scal, ← archRealLift3_mul _ _ (DS.det_dArr hy₁'.ne' hy₂'.ne') (DS.det_smul_idArr (hpos 2).ne'),
      ← archRealLift3_mul _ _ (DS.det_nArr t y₁ y₂) (by
        rw [show (Matrix.of (Matrix.of (DS.dArr (y₁ * t 0 0 / t 1 1) (y₂ * t 1 1 / t 2 2)) *
            Matrix.of (t 2 2 • DS.idArr)) : Matrix (Fin 3) (Fin 3) ℝ) =
            Matrix.of (DS.dArr (y₁ * t 0 0 / t 1 1) (y₂ * t 1 1 / t 2 2)) * Matrix.of (t 2 2 • DS.idArr) from rfl,
          Matrix.det_mul]
        exact mul_ne_zero (DS.det_dArr hy₁'.ne' hy₂'.ne') (DS.det_smul_idArr (hpos 2).ne')),
      ← archRealLift3_mul _ _ (DS.det_dArr hy₁.ne' hy₂.ne') hdetT]
    congr 1
    exact DS.of_dArr_mul_of t ht hpos
  rw [hprod, DS.archRealLift3_nArr, mul_assoc, mul_assoc,
    (whittaker3_upperUnipotent3_mul_and_norm_whittaker3_unipotentSubgroup3_mul u haut).1,
    DS.ofR_add, DS.psiQ_ofR, mul_assoc (WhittakerBlock.archRealLift3 _) (DS.scal _) g,
    ← DS.mul_scal_comm (hpos 2).ne' g, ← mul_assoc, DS.whittaker3_mul_scal hsa hc₁ (hpos 2), ← mul_assoc]

end Translation
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

section Slot

open Finset

noncomputable def DS.term (e : ℂ) (m : ℕ) (y : ℝ) : ℂ := ((y : ℝ) : ℂ) ^ e * ((Real.log y : ℝ) : ℂ) ^ m

noncomputable def DS.transport {n J : ℕ} (σ : ℝ) (e : Fin n → ℂ) (c : Fin n → Fin J → ℂ)
    (i : Fin n) (m : Fin J) : ℂ :=
  ∑ j : Fin J, (if (m : ℕ) ≤ (j : ℕ) then (((j : ℕ).choose m : ℕ) : ℂ) * ((Real.log σ : ℝ) : ℂ) ^ ((j : ℕ) - m)
    else 0) * ((((σ : ℝ) : ℂ) ^ e i) * c i j)

theorem DS.sum_range_eq_sum_fin_ite {M : Type*} [AddCommMonoid M] {J : ℕ} (j : Fin J) (f : ℕ → M) :
    ∑ m ∈ range ((j : ℕ) + 1), f m = ∑ m : Fin J, if (m : ℕ) ≤ (j : ℕ) then f m else 0 := by
  rw [Fin.sum_univ_eq_sum_range (fun m => if m ≤ (j : ℕ) then f m else 0) J, ← Finset.sum_filter]
  congr 1
  ext m
  simp only [mem_range, mem_filter]
  constructor
  · intro h; exact ⟨lt_of_le_of_lt (Nat.lt_succ_iff.1 h) j.2, Nat.lt_succ_iff.1 h⟩
  · intro h; exact Nat.lt_succ_iff.2 h.2

theorem DS.sum_term_mul {n J : ℕ} {σ y : ℝ} (hσ : 0 < σ) (hy : 0 < y) (e : Fin n → ℂ)
    (c : Fin n → Fin J → ℂ) :
    ∑ i, ∑ j, c i j * DS.term (e i) j (σ * y) = ∑ i, ∑ m, DS.transport σ e c i m * DS.term (e i) m y := by
  refine Finset.sum_congr rfl fun i _ => ?_
  have hpow : (((σ * y : ℝ) : ℂ)) ^ e i = ((σ : ℝ) : ℂ) ^ e i * ((y : ℝ) : ℂ) ^ e i := by
    push_cast
    exact Complex.mul_cpow_ofReal_nonneg hσ.le hy.le (e i)
  have hlog : ((Real.log (σ * y) : ℝ) : ℂ) = ((Real.log y : ℝ) : ℂ) + ((Real.log σ : ℝ) : ℂ) := by
    rw [Real.log_mul hσ.ne' hy.ne']; push_cast; ring

  have hj : ∀ j : Fin J, c i j * DS.term (e i) j (σ * y) =
      ∑ m : Fin J, (if (m : ℕ) ≤ (j : ℕ) then (((j : ℕ).choose m : ℕ) : ℂ) *
        ((Real.log σ : ℝ) : ℂ) ^ ((j : ℕ) - m) else 0) * ((((σ : ℝ) : ℂ) ^ e i) * c i j) * DS.term (e i) m y := by
    intro j
    simp only [DS.term]
    rw [hpow, hlog, add_pow, Finset.mul_sum, Finset.mul_sum]
    rw [DS.sum_range_eq_sum_fin_ite j]
    refine Finset.sum_congr rfl fun m _ => ?_
    by_cases hm : (m : ℕ) ≤ (j : ℕ)
    · simp only [if_pos hm]; ring
    · simp only [if_neg hm, zero_mul]
  simp_rw [hj]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [DS.transport, Finset.sum_mul]

theorem DS.transport_top {n J : ℕ} (σ : ℝ) (e : Fin n → ℂ) (c : Fin n → Fin J → ℂ) (i₀ : Fin n)
    (j₀ : Fin J) (htop : ∀ j : Fin J, (j₀ : ℕ) < (j : ℕ) → c i₀ j = 0) :
    DS.transport σ e c i₀ j₀ = ((σ : ℝ) : ℂ) ^ e i₀ * c i₀ j₀ := by
  rw [DS.transport, Finset.sum_eq_single j₀]
  · simp
  · intro j _ hj
    rcases lt_or_gt_of_ne (fun h : (j : ℕ) = (j₀ : ℕ) => hj (Fin.ext h)) with h | h
    · rw [if_neg (not_le.2 h), zero_mul]
    · rw [htop j h, mul_zero, mul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem DS.abs_log_pow_mul_rpow_half_le (j : ℕ) {w : ℝ} (hw : 0 < w) (hw1 : w ≤ 1) :
    |Real.log w| ^ j * w ^ (1 / 2 : ℝ) ≤ (2 * ((j : ℝ) + 1)) ^ j := by
  have ht : (0 : ℝ) < 1 / (2 * ((j : ℝ) + 1)) := by positivity
  have h1 : |Real.log w| * w ^ (1 / (2 * ((j : ℝ) + 1))) ≤ 2 * ((j : ℝ) + 1) := by
    have h := (Real.abs_log_mul_self_rpow_lt w _ hw hw1 ht).le
    rw [abs_mul, abs_of_nonneg (Real.rpow_nonneg hw.le _), one_div_one_div] at h
    exact h
  have h2 : w ^ (1 / 2 : ℝ) ≤ w ^ ((j : ℝ) * (1 / (2 * ((j : ℝ) + 1)))) := by
    apply Real.rpow_le_rpow_of_exponent_ge hw hw1
    rw [mul_one_div, div_le_iff₀ (by positivity)]
    nlinarith
  calc |Real.log w| ^ j * w ^ (1 / 2 : ℝ)
      ≤ |Real.log w| ^ j * w ^ ((j : ℝ) * (1 / (2 * ((j : ℝ) + 1)))) :=
        mul_le_mul_of_nonneg_left h2 (pow_nonneg (abs_nonneg _) _)
    _ = (|Real.log w| * w ^ (1 / (2 * ((j : ℝ) + 1)))) ^ j := by
        rw [mul_pow, ← Real.rpow_natCast (w ^ _) j, ← Real.rpow_mul hw.le, mul_comm (1 / _)]
    _ ≤ (2 * ((j : ℝ) + 1)) ^ j :=
        pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) (Real.rpow_nonneg hw.le _)) h1 j

theorem DS.norm_term_le {e : ℂ} {r₀ : ℝ} (he : r₀ ≤ e.re) (m : ℕ) {w : ℝ} (hw : 0 < w) (hw1 : w ≤ 1) :
    ‖DS.term e m w‖ ≤ (2 * ((m : ℝ) + 1)) ^ m * w ^ (r₀ - 1 / 2) := by
  rw [DS.term, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hw, norm_pow, Complex.norm_real, Real.norm_eq_abs]
  have h1 : w ^ e.re ≤ w ^ r₀ := Real.rpow_le_rpow_of_exponent_ge hw hw1 he
  have h2 := DS.abs_log_pow_mul_rpow_half_le m hw hw1
  have hsplit : w ^ r₀ = w ^ (r₀ - 1 / 2) * w ^ (1 / 2 : ℝ) := by
    rw [← Real.rpow_add hw]; ring_nf
  calc w ^ e.re * |Real.log w| ^ m ≤ w ^ r₀ * |Real.log w| ^ m :=
        mul_le_mul_of_nonneg_right h1 (pow_nonneg (abs_nonneg _) _)
    _ = w ^ (r₀ - 1 / 2) * (|Real.log w| ^ m * w ^ (1 / 2 : ℝ)) := by rw [hsplit]; ring
    _ ≤ w ^ (r₀ - 1 / 2) * (2 * ((m : ℝ) + 1)) ^ m :=
        mul_le_mul_of_nonneg_left h2 (Real.rpow_nonneg hw.le _)
    _ = (2 * ((m : ℝ) + 1)) ^ m * w ^ (r₀ - 1 / 2) := mul_comm _ _

theorem DS.slot {n J : ℕ} (e : Fin n → ℂ) (he : Function.Injective e) (τ : ℝ)
    (i₀ : Fin n) (hτ : (e i₀).re < τ) (j₀ : Fin J)
    (a b : Fin n → Fin J → ℂ)
    (hbot : ∀ (i : Fin n) (j : Fin J), (e i).re < (e i₀).re → b i j = 0)
    (hloga : ∀ j : Fin J, (j₀ : ℕ) < (j : ℕ) → a i₀ j = 0) (hlogb : ∀ j : Fin J, (j₀ : ℕ) < (j : ℕ) → b i₀ j = 0)
    (F G : ℝ → ℂ) (ρ : ℝ) (hρ : 0 < ρ) (Λ : ℂ) (κ : ℝ)
    (hF : ∃ C : ℝ, ∀ y : ℝ, 0 < y → y ≤ 1 → ‖F y - ∑ i, ∑ j, a i j * DS.term (e i) j y‖ ≤ C * y ^ τ)
    (hG : ∃ C : ℝ, ∀ y : ℝ, 0 < y → y ≤ 1 → ‖G y - ∑ i, ∑ j, b i j * DS.term (e i) j y‖ ≤ C * y ^ τ)
    (hFG : ∀ y : ℝ, 0 < y → F y = Complex.exp (2 * Real.pi * Complex.I * ((κ * y : ℝ) : ℂ)) * Λ * G (ρ * y)) :
    a i₀ j₀ = Λ * ((ρ : ℝ) : ℂ) ^ e i₀ * b i₀ j₀ := by
  classical
  obtain ⟨CF, hCF⟩ := hF
  obtain ⟨CG, hCG⟩ := hG
  set r₀ : ℝ := (e i₀).re with hr₀
  set η : ℝ := min (1 / 2) ((τ - r₀) / 2) with hη
  have hη0 : 0 < η := lt_min (by norm_num) (by linarith)
  have hη1 : η ≤ 1 / 2 := min_le_left _ _
  have hη2 : η ≤ (τ - r₀) / 2 := min_le_right _ _
  set θ₀ : ℝ := r₀ + η with hθ₀
  have hθτ : θ₀ ≤ τ := by linarith
  have hθr : r₀ < θ₀ := by linarith
  have hθh : θ₀ ≤ r₀ + 1 / 2 := by linarith

  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = min 1 ρ⁻¹ := ⟨_, rfl⟩
  have hs0 : 0 < s := by rw [hs]; exact lt_min one_pos (inv_pos.2 hρ)
  have hs1 : s ≤ 1 := by rw [hs]; exact min_le_left _ _
  obtain ⟨σ, hσ⟩ : ∃ σ : ℝ, σ = s * ρ := ⟨_, rfl⟩
  have hσ0 : 0 < σ := by rw [hσ]; exact mul_pos hs0 hρ
  have hσ1 : σ ≤ 1 := by
    rw [hσ]
    calc s * ρ ≤ ρ⁻¹ * ρ := mul_le_mul_of_nonneg_right (by rw [hs]; exact min_le_right _ _) hρ.le
      _ = 1 := inv_mul_cancel₀ hρ.ne'

  set A := DS.transport s e a with hA
  set B := DS.transport σ e b with hB
  set cc : Fin n × Fin J → ℂ := fun p => A p.1 p.2 - Λ * B p.1 p.2 with hcc
  set Rf : ℝ → ℂ := fun y => -∑ p : Fin n × Fin J, cc p * DS.term (e p.1) p.2 y with hRf

  have hkey : ∀ y : ℝ, 0 < y → y ≤ 1 →
      ∑ p : Fin n × Fin J, cc p * DS.term (e p.1) p.2 y =
        (Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1) * Λ * G (σ * y) -
          (F (s * y) - ∑ i, ∑ j, a i j * DS.term (e i) j (s * y)) +
          Λ * (G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y)) := by
    intro y hy hy1
    have h1 : ∑ p : Fin n × Fin J, cc p * DS.term (e p.1) p.2 y =
        ∑ i, ∑ m, A i m * DS.term (e i) m y - Λ * ∑ i, ∑ m, B i m * DS.term (e i) m y := by
      simp only [hcc, sub_mul, Finset.sum_sub_distrib, Fintype.sum_prod_type, Finset.mul_sum, mul_assoc]
    rw [h1, hA, hB, ← DS.sum_term_mul hs0 hy e a, ← DS.sum_term_mul hσ0 hy e b, hFG (s * y) (mul_pos hs0 hy),
      show ρ * (s * y) = σ * y by rw [hσ]; ring]
    ring

  set Mb : ℝ := ∑ i : Fin n, ∑ j : Fin J, ‖b i j‖ * (2 * ((j : ℕ) : ℝ) + 1 + 1) ^ (j : ℕ) with hMb
  have hGbound : ∀ y : ℝ, 0 < y → y ≤ 1 →
      ‖G (σ * y)‖ ≤ (∑ i : Fin n, ∑ j : Fin J, ‖b i j‖ * (2 * (((j : ℕ) : ℝ) + 1)) ^ (j : ℕ) + |CG|) *
        (σ * y) ^ (r₀ - 1 / 2) := by
    intro y hy hy1
    have hw : 0 < σ * y := mul_pos hσ0 hy
    have hw1 : σ * y ≤ 1 := by nlinarith
    have hR := hCG (σ * y) hw hw1
    have hmain : ‖∑ i, ∑ j, b i j * DS.term (e i) j (σ * y)‖ ≤
        (∑ i : Fin n, ∑ j : Fin J, ‖b i j‖ * (2 * (((j : ℕ) : ℝ) + 1)) ^ (j : ℕ)) * (σ * y) ^ (r₀ - 1 / 2) := by
      rw [Finset.sum_mul]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      rw [Finset.sum_mul]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
      by_cases hi : (e i).re < r₀
      · rw [hbot i j hi, zero_mul, norm_zero]; positivity
      · rw [norm_mul]
        calc ‖b i j‖ * ‖DS.term (e i) j (σ * y)‖ ≤ ‖b i j‖ * ((2 * (((j : ℕ) : ℝ) + 1)) ^ (j : ℕ) * (σ * y) ^ (r₀ - 1 / 2)) :=
              mul_le_mul_of_nonneg_left (DS.norm_term_le (not_lt.1 hi) j hw hw1) (norm_nonneg _)
          _ = _ := by ring
    have htail : ‖G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y)‖ ≤ |CG| * (σ * y) ^ (r₀ - 1 / 2) := by
      refine hR.trans ?_
      calc CG * (σ * y) ^ τ ≤ |CG| * (σ * y) ^ τ :=
            mul_le_mul_of_nonneg_right (le_abs_self _) (Real.rpow_nonneg hw.le _)
        _ ≤ |CG| * (σ * y) ^ (r₀ - 1 / 2) :=
            mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_ge hw hw1 (by linarith)) (abs_nonneg _)
    calc ‖G (σ * y)‖ = ‖∑ i, ∑ j, b i j * DS.term (e i) j (σ * y) +
          (G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y))‖ := by rw [add_sub_cancel]
      _ ≤ _ := norm_add_le _ _
      _ ≤ _ := add_le_add hmain htail
      _ = _ := by ring
  set CB : ℝ := ∑ i : Fin n, ∑ j : Fin J, ‖b i j‖ * (2 * (((j : ℕ) : ℝ) + 1)) ^ (j : ℕ) + |CG| with hCB
  have hCB0 : 0 ≤ CB := by positivity

  have huniq := LanglandsTunnell.CubicInduction.expLogSum_coeff_eq_zero_of_re_lt_of_norm_le_rpow
    (fun p : Fin n × Fin J => e p.1) (fun p => (p.2 : ℕ)) cc
    (fun p q h => by
      obtain ⟨h1, h2⟩ := Prod.mk.inj h
      exact Prod.ext (he h1) (Fin.ext h2))
    θ₀ (fun _ => 0) Rf
    (fun y hy hy1 => by simp only [hRf, DS.term]; rw [add_neg_cancel])
    ⟨2 * Real.pi * |κ| * s * ‖Λ‖ * CB * σ ^ (r₀ - 1 / 2) + |CF| * s ^ τ + ‖Λ‖ * |CG| * σ ^ τ,
      fun y hy hy1 => by
        rw [hRf, norm_neg, hkey y hy hy1]
        have hsy : 0 < s * y := mul_pos hs0 hy
        have hsy1 : s * y ≤ 1 := by nlinarith
        have hσy : 0 < σ * y := mul_pos hσ0 hy
        have hσy1 : σ * y ≤ 1 := by nlinarith
        have hph : ‖Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1‖ ≤ 2 * Real.pi * |κ| * s * y := by
          have h := Real.norm_exp_I_mul_ofReal_sub_one_le (x := 2 * Real.pi * (κ * (s * y)))
          rw [show Complex.I * ((2 * Real.pi * (κ * (s * y)) : ℝ) : ℂ) =
              2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ) by push_cast; ring] at h
          refine h.trans (le_of_eq ?_)
          rw [Real.norm_eq_abs, show 2 * Real.pi * (κ * (s * y)) = κ * (2 * Real.pi * s * y) by ring, abs_mul,
            abs_of_pos (by positivity : (0:ℝ) < 2 * Real.pi * s * y)]
          ring
        have hyθ : ∀ {x : ℝ}, θ₀ ≤ x → y ^ x ≤ y ^ θ₀ := fun hx => Real.rpow_le_rpow_of_exponent_ge hy hy1 hx
        have t1 : ‖(Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1) * Λ * G (σ * y)‖ ≤
            2 * Real.pi * |κ| * s * ‖Λ‖ * CB * σ ^ (r₀ - 1 / 2) * y ^ θ₀ := by
          rw [norm_mul, norm_mul]
          calc ‖Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1‖ * ‖Λ‖ * ‖G (σ * y)‖
              ≤ (2 * Real.pi * |κ| * s * y) * ‖Λ‖ * (CB * (σ * y) ^ (r₀ - 1 / 2)) := by
                apply mul_le_mul (mul_le_mul_of_nonneg_right hph (norm_nonneg _)) (hGbound y hy hy1)
                  (norm_nonneg _) (by positivity)
            _ = 2 * Real.pi * |κ| * s * ‖Λ‖ * CB * σ ^ (r₀ - 1 / 2) * y ^ (r₀ + 1 / 2) := by
                rw [Real.mul_rpow hσ0.le hy.le,
                  show y ^ (r₀ + 1 / 2) = y * y ^ (r₀ - 1 / 2) by
                    rw [show r₀ + 1 / 2 = 1 + (r₀ - 1 / 2) by ring, Real.rpow_add hy, Real.rpow_one]]
                ring
            _ ≤ 2 * Real.pi * |κ| * s * ‖Λ‖ * CB * σ ^ (r₀ - 1 / 2) * y ^ θ₀ :=
                mul_le_mul_of_nonneg_left (hyθ hθh) (by positivity)
        have t2 : ‖F (s * y) - ∑ i, ∑ j, a i j * DS.term (e i) j (s * y)‖ ≤ |CF| * s ^ τ * y ^ θ₀ := by
          refine (hCF (s * y) hsy hsy1).trans ?_
          rw [Real.mul_rpow hs0.le hy.le]
          calc CF * (s ^ τ * y ^ τ) ≤ |CF| * (s ^ τ * y ^ τ) :=
                mul_le_mul_of_nonneg_right (le_abs_self _) (by positivity)
            _ ≤ |CF| * (s ^ τ * y ^ θ₀) := by
                apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
                exact mul_le_mul_of_nonneg_left (hyθ hθτ) (by positivity)
            _ = _ := by ring
        have t3 : ‖Λ * (G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y))‖ ≤ ‖Λ‖ * |CG| * σ ^ τ * y ^ θ₀ := by
          rw [norm_mul]
          refine (mul_le_mul_of_nonneg_left (hCG (σ * y) hσy hσy1) (norm_nonneg _)).trans ?_
          rw [Real.mul_rpow hσ0.le hy.le]
          calc ‖Λ‖ * (CG * (σ ^ τ * y ^ τ)) ≤ ‖Λ‖ * (|CG| * (σ ^ τ * y ^ τ)) :=
                mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (le_abs_self _) (by positivity))
                  (norm_nonneg _)
            _ ≤ ‖Λ‖ * (|CG| * (σ ^ τ * y ^ θ₀)) := by
                apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
                apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
                exact mul_le_mul_of_nonneg_left (hyθ hθτ) (by positivity)
            _ = _ := by ring
        calc _ ≤ ‖(Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1) * Λ * G (σ * y) -
              (F (s * y) - ∑ i, ∑ j, a i j * DS.term (e i) j (s * y))‖ +
              ‖Λ * (G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y))‖ := norm_add_le _ _
          _ ≤ (‖(Complex.exp (2 * Real.pi * Complex.I * ((κ * (s * y) : ℝ) : ℂ)) - 1) * Λ * G (σ * y)‖ +
              ‖F (s * y) - ∑ i, ∑ j, a i j * DS.term (e i) j (s * y)‖) +
              ‖Λ * (G (σ * y) - ∑ i, ∑ j, b i j * DS.term (e i) j (σ * y))‖ :=
            add_le_add (norm_sub_le _ _) le_rfl
          _ ≤ _ := add_le_add (add_le_add t1 t2) t3
          _ = _ := by ring⟩
    ⟨0, fun y _ _ => by simp⟩
    (i₀, j₀) hθr

  have hA0 : A i₀ j₀ = ((s : ℝ) : ℂ) ^ e i₀ * a i₀ j₀ := DS.transport_top s e a i₀ j₀ hloga
  have hB0 : B i₀ j₀ = ((σ : ℝ) : ℂ) ^ e i₀ * b i₀ j₀ := DS.transport_top σ e b i₀ j₀ hlogb
  have hσpow : ((σ : ℝ) : ℂ) ^ e i₀ = ((s : ℝ) : ℂ) ^ e i₀ * ((ρ : ℝ) : ℂ) ^ e i₀ := by
    rw [hσ]; push_cast; exact Complex.mul_cpow_ofReal_nonneg hs0.le hρ.le _
  have hs_ne : ((s : ℝ) : ℂ) ^ e i₀ ≠ 0 :=
    Complex.cpow_ne_zero_iff.2 (Or.inl (by exact_mod_cast hs0.ne'))
  have h0 : cc (i₀, j₀) = 0 := huniq
  simp only [hcc] at h0
  rw [sub_eq_zero, hA0, hB0, hσpow] at h0
  apply mul_left_cancel₀ hs_ne
  rw [h0]; ring

end Slot
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

section Main

open IsDedekindDomain NumberField AutomorphicForm MeasureTheory NumberField.StandardAddChar
open LanglandsTunnell.CubicInduction R1CuspDeriv

local notation "GA" => AdelicGL 3 (𝓞 ℚ) ℚ
local notation "Wh" => whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
  NumberField.StandardAddChar.psiQ

theorem DS.ofReal_cpow_eq_exp {a : ℝ} (ha : 0 < a) (z : ℂ) :
    ((a : ℝ) : ℂ) ^ z = Complex.exp (z * ((Real.log a : ℝ) : ℂ)) := by
  rw [Complex.cpow_def_of_ne_zero (by exact_mod_cast ha.ne'), ← Complex.ofReal_log ha.le, mul_comm]

theorem DS.le_max_bounds {y : ℝ} (hy : 0 < y) :
    1 ≤ max 1 (max y y⁻¹) ∧ (max 1 (max y y⁻¹))⁻¹ ≤ y ∧ y ≤ max 1 (max y y⁻¹) := by
  refine ⟨le_max_left _ _, ?_, (le_max_left _ _).trans (le_max_right _ _)⟩
  rw [inv_le_comm₀ (lt_of_lt_of_le one_pos (le_max_left _ _)) hy]
  exact (le_max_right _ _).trans (le_max_right _ _)

theorem DS.main
    (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (u : GA → ℂ)
    (hcw : ∀ w : List (Fin 3 × Fin 3), Continuous (List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ) u w))
    (haut : ∀ (γ : GL (Fin 3) ℚ) (g : GA), u (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = u g)
    (hcen : ∀ (z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) (g : GA), u (centralScalarGL 3 (𝓞 ℚ) ℚ z * g) = (ω z : ℂ) * u g)
    (hsa : WhittakerBlock.IsArchSmooth3 u)
    (c₁ : ℂ) (hc₁ : WhittakerBlock.casimir1 u = c₁ • u)
    (n J : ℕ) (e : Fin n → ℂ) (he : Function.Injective e) (τ : ℝ) (hτ : ∀ i, (e i).re < τ)
    (cf : Fin n → Fin J → ℝ → GA → ℂ)
    (hcf : ∀ i j, ContinuousOn (fun p : ℝ × GA => cf i j p.1 p.2) {p | 0 < p.1})
    (hexp₁ : ∀ K : Set GA, IsCompact K → ∀ b : ℝ, 1 ≤ b → ∃ C : ℝ, ∀ k ∈ K,
      ∀ y₂ : ℝ, b⁻¹ ≤ y₂ → y₂ ≤ b → ∀ y₁ : ℝ, 0 < y₁ → y₁ ≤ 1 →
      ‖Wh u (WhittakerBlock.archRealLift3 (fun i j => if i = j then ![y₁ * y₂, y₂, 1] i else 0) * k) -
        (∑ i : Fin n, ∑ j : Fin J, cf i j y₂ k * ((y₁ : ℂ) ^ e i * ((Real.log y₁ : ℝ) : ℂ) ^ (j : ℕ)))‖ ≤
      C * y₁ ^ τ)
    (cf' : Fin n → Fin J → Fin n → Fin J → GA → ℂ)
    (hcf' : ∀ i j i' j', Continuous (cf' i j i' j'))
    (hexp₂ : ∀ K : Set GA, IsCompact K → ∃ C : ℝ, ∀ k ∈ K, ∀ (i : Fin n) (j : Fin J),
      ∀ y₂ : ℝ, 0 < y₂ → y₂ ≤ 1 →
      ‖cf i j y₂ k - (∑ i' : Fin n, ∑ j' : Fin J, cf' i j i' j' k * ((y₂ : ℂ) ^ e i' * ((Real.log y₂ : ℝ) : ℂ) ^ (j' : ℕ)))‖ ≤
        C * y₂ ^ τ)
    (i₀ i₀' : Fin n) (j₀ j₀' : Fin J)
    (hbot₁ : ∀ (i : Fin n) (j : Fin J), (e i).re < (e i₀).re → ∀ y₂ : ℝ, 0 < y₂ → ∀ k, cf i j y₂ k = 0)
    (hbot₂ : ∀ (i' : Fin n) (j' : Fin J), (e i').re < (e i₀').re → ∀ k, cf' i₀ j₀ i' j' k = 0)
    (hlog₁ : ∀ j : Fin J, (j₀ : ℕ) < (j : ℕ) → ∀ y₂ : ℝ, 0 < y₂ → ∀ k, cf i₀ j y₂ k = 0)
    (hlog₂ : ∀ j' : Fin J, (j₀' : ℕ) < (j' : ℕ) → ∀ k, cf' i₀ j₀ i₀' j' k = 0) :
    ∀ t : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, j < i → t i j = 0) → (∀ i : Fin 3, 0 < t i i) →
      ∀ g : GA,
        cf' i₀ j₀ i₀' j₀' (WhittakerBlock.archRealLift3 t * g) =
          (∏ a : Fin 3, ((t a a : ℝ) : ℂ) ^
            ((![e i₀ - 1, e i₀' - e i₀, c₁ - e i₀' + 1] : Fin 3 → ℂ) a + (![1, 0, -1] : Fin 3 → ℂ) a)) *
          cf' i₀ j₀ i₀' j₀' g := by
  intro t ht hpos g
  have h0 := hpos 0
  have h1 := hpos 1
  have h2 := hpos 2
  have hr₁ : 0 < t 0 0 / t 1 1 := div_pos h0 h1
  have hr₂ : 0 < t 1 1 / t 2 2 := div_pos h1 h2
  set Lt : GA := WhittakerBlock.archRealLift3 t with hLt
  set Λ₀ : ℂ := ((t 2 2 : ℝ) : ℂ) ^ c₁ with hΛ₀

  have hc : ∀ y₂ : ℝ, 0 < y₂ →
      cf i₀ j₀ y₂ (Lt * g) =
        Complex.exp (2 * Real.pi * Complex.I * ((t 1 2 / t 2 2 * y₂ : ℝ) : ℂ)) * Λ₀ *
          ((t 0 0 / t 1 1 : ℝ) : ℂ) ^ e i₀ * cf i₀ j₀ (t 1 1 / t 2 2 * y₂) g := by
    intro y₂ hy₂
    have hy₂' : 0 < t 1 1 / t 2 2 * y₂ := mul_pos hr₂ hy₂
    obtain ⟨hb1, hbl, hbu⟩ := DS.le_max_bounds hy₂
    obtain ⟨hb1', hbl', hbu'⟩ := DS.le_max_bounds hy₂'
    obtain ⟨CF, hCF⟩ := hexp₁ {Lt * g} isCompact_singleton _ hb1
    obtain ⟨CG, hCG⟩ := hexp₁ {g} isCompact_singleton _ hb1'
    have h := DS.slot e he τ i₀ (hτ i₀) j₀
      (fun i j => cf i j y₂ (Lt * g)) (fun i j => cf i j (t 1 1 / t 2 2 * y₂) g)
      (fun i j hij => hbot₁ i j hij _ hy₂' g)
      (fun j hj => hlog₁ j hj y₂ hy₂ _) (fun j hj => hlog₁ j hj _ hy₂' g)
      (fun y => Wh u (WhittakerBlock.archRealLift3 (DS.dArr y y₂) * (Lt * g)))
      (fun y => Wh u (WhittakerBlock.archRealLift3 (DS.dArr y (t 1 1 / t 2 2 * y₂)) * g))
      (t 0 0 / t 1 1) hr₁
      (Complex.exp (2 * Real.pi * Complex.I * ((t 1 2 / t 2 2 * y₂ : ℝ) : ℂ)) * Λ₀) (t 0 1 / t 1 1)
      ⟨CF, fun y hy hy1 => hCF _ (Set.mem_singleton _) y₂ hbl hbu y hy hy1⟩
      ⟨CG, fun y hy hy1 => hCG _ (Set.mem_singleton _) _ hbl' hbu' y hy hy1⟩
      (fun y hy => by
        have hb := DS.whittaker3_dArr_mul_upperTriangular haut hsa hc₁ t ht hpos hy hy₂ g
        rw [← mul_assoc, hb, hΛ₀]
        rw [show t 0 0 / t 1 1 * y = y * t 0 0 / t 1 1 by ring,
          show t 1 1 / t 2 2 * y₂ = y₂ * t 1 1 / t 2 2 by ring]
        have hexp : Complex.exp (2 * Real.pi * Complex.I * ((y * t 0 1 / t 1 1 + y₂ * t 1 2 / t 2 2 : ℝ) : ℂ)) =
            Complex.exp (2 * Real.pi * Complex.I * ((t 0 1 / t 1 1 * y : ℝ) : ℂ)) *
              Complex.exp (2 * Real.pi * Complex.I * ((t 1 2 / t 2 2 * y₂ : ℝ) : ℂ)) := by
          rw [← Complex.exp_add]; congr 1; push_cast; ring
        rw [hexp]; ring)
    exact h

  have hd : cf' i₀ j₀ i₀' j₀' (Lt * g) =
      Λ₀ * ((t 0 0 / t 1 1 : ℝ) : ℂ) ^ e i₀ * ((t 1 1 / t 2 2 : ℝ) : ℂ) ^ e i₀' * cf' i₀ j₀ i₀' j₀' g := by
    obtain ⟨CF, hCF⟩ := hexp₂ {Lt * g} isCompact_singleton
    obtain ⟨CG, hCG⟩ := hexp₂ {g} isCompact_singleton
    have h := DS.slot e he τ i₀' (hτ i₀') j₀'
      (fun i' j' => cf' i₀ j₀ i' j' (Lt * g)) (fun i' j' => cf' i₀ j₀ i' j' g)
      (fun i' j' hij => hbot₂ i' j' hij g)
      (fun j' hj' => hlog₂ j' hj' _) (fun j' hj' => hlog₂ j' hj' g)
      (fun y => cf i₀ j₀ y (Lt * g)) (fun y => cf i₀ j₀ y g)
      (t 1 1 / t 2 2) hr₂ (Λ₀ * ((t 0 0 / t 1 1 : ℝ) : ℂ) ^ e i₀) (t 1 2 / t 2 2)
      ⟨CF, fun y hy hy1 => hCF _ (Set.mem_singleton _) i₀ j₀ y hy hy1⟩
      ⟨CG, fun y hy hy1 => hCG _ (Set.mem_singleton _) i₀ j₀ y hy hy1⟩
      (fun y hy => by rw [hc y hy]; ring)
    exact h

  rw [hd, hΛ₀, Fin.prod_univ_three]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
  rw [DS.ofReal_cpow_eq_exp h2, DS.ofReal_cpow_eq_exp hr₁, DS.ofReal_cpow_eq_exp hr₂, DS.ofReal_cpow_eq_exp h0,
    DS.ofReal_cpow_eq_exp h1, DS.ofReal_cpow_eq_exp h2, Real.log_div h0.ne' h1.ne', Real.log_div h1.ne' h2.ne',
    ← Complex.exp_add, ← Complex.exp_add, ← Complex.exp_add, ← Complex.exp_add]
  congr 2
  push_cast
  ring

end Main
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_doubleSlotCoeff_upperTriangular_equivariant_of_joint_expansion_top.R1CuspDeriv"

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

theorem solution
    (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hcw : ∀ w : List (Fin 3 × Fin 3), Continuous (List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ) u w))
    (haut : ∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), u (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = u g)
    (hcen : ∀ (z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), u (centralScalarGL 3 (𝓞 ℚ) ℚ z * g) = (ω z : ℂ) * u g)
    (hsa : WhittakerBlock.IsArchSmooth3 u)
    (c₁ : ℂ) (hc₁ : WhittakerBlock.casimir1 u = c₁ • u)
    (n J : ℕ) (e : Fin n → ℂ) (he : Function.Injective e) (τ : ℝ) (hτ : ∀ i, (e i).re < τ)
    (cf : Fin n → Fin J → ℝ → AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hcf : ∀ i j, ContinuousOn (fun p : ℝ × AdelicGL 3 (𝓞 ℚ) ℚ => cf i j p.1 p.2) {p | 0 < p.1})
    (hexp₁ : ∀ K : Set (AdelicGL 3 (𝓞 ℚ) ℚ), IsCompact K → ∀ b : ℝ, 1 ≤ b → ∃ C : ℝ, ∀ k ∈ K,
      ∀ y₂ : ℝ, b⁻¹ ≤ y₂ → y₂ ≤ b → ∀ y₁ : ℝ, 0 < y₁ → y₁ ≤ 1 →
      ‖whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
          NumberField.StandardAddChar.psiQ u
          (WhittakerBlock.archRealLift3 (fun i j => if i = j then ![y₁ * y₂, y₂, 1] i else 0) * k) -
        (∑ i : Fin n, ∑ j : Fin J, cf i j y₂ k * ((y₁ : ℂ) ^ e i * ((Real.log y₁ : ℝ) : ℂ) ^ (j : ℕ)))‖ ≤
      C * y₁ ^ τ)
    (cf' : Fin n → Fin J → Fin n → Fin J → AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hcf' : ∀ i j i' j', Continuous (cf' i j i' j'))
    (hexp₂ : ∀ K : Set (AdelicGL 3 (𝓞 ℚ) ℚ), IsCompact K → ∃ C : ℝ, ∀ k ∈ K, ∀ (i : Fin n) (j : Fin J),
      ∀ y₂ : ℝ, 0 < y₂ → y₂ ≤ 1 →
      ‖cf i j y₂ k - (∑ i' : Fin n, ∑ j' : Fin J, cf' i j i' j' k * ((y₂ : ℂ) ^ e i' * ((Real.log y₂ : ℝ) : ℂ) ^ (j' : ℕ)))‖ ≤
        C * y₂ ^ τ)
    (i₀ i₀' : Fin n) (j₀ j₀' : Fin J)
    (hbot₁ : ∀ (i : Fin n) (j : Fin J), (e i).re < (e i₀).re → ∀ y₂ : ℝ, 0 < y₂ → ∀ k, cf i j y₂ k = 0)
    (hbot₂ : ∀ (i' : Fin n) (j' : Fin J), (e i').re < (e i₀').re → ∀ k, cf' i₀ j₀ i' j' k = 0)
    (htop₁ : ∀ j : Fin J, (j₀ : ℕ) < (j : ℕ) → ∀ y₂ : ℝ, 0 < y₂ → ∀ k, cf i₀ j y₂ k = 0)
    (htop₂ : ∀ j' : Fin J, (j₀' : ℕ) < (j' : ℕ) → ∀ k, cf' i₀ j₀ i₀' j' k = 0) :
    ∀ t : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, j < i → t i j = 0) → (∀ i : Fin 3, 0 < t i i) →
      ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        cf' i₀ j₀ i₀' j₀' (WhittakerBlock.archRealLift3 t * g) =
          (∏ a : Fin 3, ((t a a : ℝ) : ℂ) ^
            ((![e i₀ - 1, e i₀' - e i₀, c₁ - e i₀' + 1] : Fin 3 → ℂ) a + (![1, 0, -1] : Fin 3 → ℂ) a)) *
          cf' i₀ j₀ i₀' j₀' g :=
  DS.main ω u hcw haut hcen hsa c₁ hc₁ n J e he τ hτ cf hcf hexp₁ cf' hcf' hexp₂ i₀ i₀' j₀ j₀' hbot₁ hbot₂ htop₁ htop₂
