import Definitions.Def_AutomorphicForm_BaseChangePlaces
import Definitions.Def_AutomorphicForm_TwistedCommutant
import Definitions.Def_AutomorphicForm_AdelicLsXi
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_AutomorphicForm_GodementSection
import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_NumberField_TateGlobalZeta
import Theorems.Thm_NumberField_AdicCompletion_map_linearMap_eq_norm_det_inv_smul_of_isAddHaarMeasure
import Theorems.Thm_AutomorphicForm_exists_homeomorph_twistedCommutant_map_mul_scalar_forall_coe_eq_sum_map_tmul_of_linearIndependent
import Theorems.Thm_AutomorphicForm_setLIntegral_twistedCentralizer_norm_det_mul_measure_pi_integers_eq_setLIntegral_lattice_mul_measure_preimage_of_isAddHaarMeasure
import Theorems.Thm_AutomorphicForm_measure_setOf_algebraNorm_det_sum_map_tmul_eq_zero_eq_zero_of_isUnit
import Theorems.Thm_MeasureTheory_Measure_measure_coe_eq_relIndex_mul_of_le_of_isAddLeftInvariant
import Theorems.Thm_AutomorphicForm_isNormOf_scalar_tensorPlace_of_normString_eq_toTensorGL_centralScalar
import Theorems.Thm_AutomorphicForm_isCompact_and_exists_isOpen_maximalOrder_twistedCommutant_of_not_isSigmaConjugate_scalar_of_finrank_eq_two
import Theorems.Thm_AutomorphicForm_zero_mem_and_one_mem_and_add_mem_and_neg_mem_and_mul_mem_and_smul_mem_maximalOrder_twistedCommutant_of_not_isSigmaConjugate_scalar
import Theorems.Thm_AutomorphicForm_isUnit_of_mem_twistedCommutant_map_of_ne_zero_of_not_isSigmaConjugate_scalar_tensorPlace
import P2M.Util
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
attribute [-ext] NumberField.InfinitePlace.Completion.ext
namespace P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions
attribute [-simp] LanglandsTunnell.TateLocal.conductorExponentAt_one LanglandsTunnell.TateLocal.charExt_coe_units LanglandsTunnell.TateLocal.modulus_one LanglandsTunnell.TateLocal.modulus_zero LanglandsTunnell.TateLocal.modulus_coe_units LanglandsTunnell.TateLocal.charExt_zero NumberField.StandardAddChar.ratArchLine_apply NumberField.StandardAddChar.AdelicTraceData.mk.sizeOf_spec NumberField.StandardAddChar.AdelicTraceData.mk.injEq NumberField.AdelicTrace.traceDiag_apply NumberField.AdelicTrace.diag_apply

set_option autoImplicit false

open MeasureTheory Filter NumberField NumberField.AdelicHaar NumberField.AdelicFourier NumberField.AdelicBox NumberField.TateGlobal IsDedekindDomain AutomorphicForm

open scoped TensorProduct TensorProduct.RightActions ENNReal Topology SchwartzMap

attribute [local instance] NumberField.AdelicHaar.glBorel AutomorphicForm.centralizerBorel
  AutomorphicForm.twistedCentralizerBorel

open scoped Classical

open Set Function
open scoped Pointwise NNReal

noncomputable section

namespace L1Toolkit

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => v.adicCompletion K
local notation "E" => L ⊗[K] v.adicCompletion K

attribute [local instance 9999] Algebra.toModule

theorem isTopologicalRing_E : IsTopologicalRing E := AutomorphicForm.isTopologicalRing_tensor K L F
theorem t2Space_E : T2Space E := AutomorphicForm.t2Space_tensor K L F
theorem locallyCompactSpace_E : LocallyCompactSpace E := AutomorphicForm.locallyCompactSpace_tensor K L F
theorem continuousSMul_E : ContinuousSMul F E := IsModuleTopology.toContinuousSMul F E

attribute [local instance] isTopologicalRing_E t2Space_E locallyCompactSpace_E continuousSMul_E

theorem isScalarTower_FEE : IsScalarTower F E E :=
  @IsScalarTower.right F E _ _ (TensorProduct.RightActions.instAlgebra_definitions K (v.adicCompletion K) L)
theorem smulCommClass_FEE : SMulCommClass F E E :=
  @Algebra.to_smulCommClass F E _ _ (TensorProduct.RightActions.instAlgebra_definitions K (v.adicCompletion K) L)

attribute [local instance] isScalarTower_FEE smulCommClass_FEE

def triv : E ≃L[F] (Fin (Module.finrank F E) → F) :=
  let e : E ≃ₗ[F] (Fin (Module.finrank F E) → F) := (Module.finBasis F E).equivFun
  { e with
    continuous_toFun := IsModuleTopology.continuous_of_linearMap e.toLinearMap
    continuous_invFun := IsModuleTopology.continuous_of_linearMap e.symm.toLinearMap }

theorem secondCountableTopology_E : SecondCountableTopology E :=
  (triv (K := K) (L := L) (v := v)).toHomeomorph.secondCountableTopology

attribute [local instance] secondCountableTopology_E

theorem continuous_algebraNorm : Continuous (Algebra.norm F : E → F) := by
  classical
  let b := Module.finBasis F E
  have h1 : Continuous fun x : E => Algebra.leftMulMatrix b x :=
    IsModuleTopology.continuous_of_linearMap (Algebra.leftMulMatrix b).toLinearMap
  have h2 : (Algebra.norm F : E → F) = fun x => (Algebra.leftMulMatrix b x).det := by
    funext x; exact Algebra.norm_eq_matrix_det b x
  rw [h2]
  exact h1.matrix_det

theorem isUnit_iff_norm_ne_zero (x : E) : IsUnit x ↔ Algebra.norm F x ≠ 0 := by
  constructor
  · intro hx h0
    obtain ⟨u, rfl⟩ := hx
    have h1 : Algebra.norm F ((u : E)) * Algebra.norm F ((u⁻¹ : Eˣ) : E) = 1 := by
      rw [← map_mul, Units.mul_inv, map_one]
    rw [h0, zero_mul] at h1
    exact zero_ne_one h1
  · intro h
    have hdet : LinearMap.det (Algebra.lmul F E x) ≠ 0 := by
      rwa [← Algebra.norm_apply]
    have hbij : Function.Bijective (Algebra.lmul F E x) := by
      have hu : IsUnit (Algebra.lmul F E x) :=
        (LinearMap.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.2 hdet)
      exact (Module.End.isUnit_iff _).1 hu
    obtain ⟨y, hy⟩ := hbij.2 1
    have hy' : x * y = 1 := by
      rw [Algebra.coe_lmul_eq_mul, LinearMap.mul_apply'] at hy; exact hy
    exact IsUnit.of_mul_eq_one y hy'

section Inverse

end Inverse

section Measure

variable [MeasurableSpace (L ⊗[K] v.adicCompletion K)] [BorelSpace (L ⊗[K] v.adicCompletion K)]
variable (ν : Measure (L ⊗[K] v.adicCompletion K)) [ν.IsAddHaarMeasure]

def wt (e : E) : ℝ≥0∞ := ENNReal.ofReal ‖Algebra.norm F e‖

end Measure

end L1Toolkit

namespace L1Main

open L1Toolkit Matrix

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => v.adicCompletion K
local notation "E" => L ⊗[K] v.adicCompletion K
local notation "M2" => Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "G" => GL (Fin 2) (L ⊗[K] v.adicCompletion K)

attribute [local instance 9999] Algebra.toModule
attribute [local instance] isTopologicalRing_E t2Space_E locallyCompactSpace_E continuousSMul_E
  secondCountableTopology_E isScalarTower_FEE smulCommClass_FEE

variable (σ : L ≃ₐ[K] L) (δ₀ : GL (Fin 2) L) (c : (L ⊗[K] AdeleRing (𝓞 K) K)ˣ)

abbrev δv : G :=
  AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
    (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
    Matrix.GeneralLinearGroup.scalar (Fin 2) c)

def cv : (L ⊗[K] v.adicCompletion K)ˣ :=
  Units.map (AutomorphicForm.tensorPlaceHom K L v).toRingHom.toMonoidHom c

theorem tensorPlaceHom_includeLeft (l : L) :
    AutomorphicForm.tensorPlaceHom K L v
      ((Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) l) =
      (Algebra.TensorProduct.includeLeftRingHom : L →+* E) l := by
  show AutomorphicForm.tensorPlaceHom K L v (l ⊗ₜ[K] (1 : AdeleRing (𝓞 K) K)) = l ⊗ₜ[K] (1 : F)
  rw [AutomorphicForm.tensorPlaceHom_tmul]
  rfl

theorem tensorPlace_map_includeLeft :
    AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
      (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀) =
      Matrix.GeneralLinearGroup.map (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀ := by
  apply Units.ext
  ext i j
  show AutomorphicForm.tensorPlaceHom K L v
      ((Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) ((δ₀ : Matrix (Fin 2) (Fin 2) L) i j)) =
    (Algebra.TensorProduct.includeLeftRingHom : L →+* E) ((δ₀ : Matrix (Fin 2) (Fin 2) L) i j)
  exact tensorPlaceHom_includeLeft (v := v) _

theorem tensorPlace_scalar :
    AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.scalar (Fin 2) c) =
      Matrix.GeneralLinearGroup.scalar (Fin 2) (cv (v := v) c) := by
  apply Units.ext
  ext i j
  show AutomorphicForm.tensorPlaceHom K L v
      (((Matrix.GeneralLinearGroup.scalar (Fin 2) c : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)) :
        Matrix (Fin 2) (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)) i j) =
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) (cv (v := v) c) : G) : M2) i j
  by_cases hij : i = j
  · subst hij
    simp [Matrix.GeneralLinearGroup.scalar, cv]
  · simp [Matrix.GeneralLinearGroup.scalar, cv, hij]

theorem δv_eq :
    δv (v := v) δ₀ c = Matrix.GeneralLinearGroup.map
      (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀ *
      Matrix.GeneralLinearGroup.scalar (Fin 2) (cv (v := v) c) := by
  show AutomorphicForm.tensorPlace K L v (_ * _) = _
  rw [map_mul, tensorPlace_map_includeLeft, tensorPlace_scalar]

abbrev Dv : Subalgebra K M2 := AutomorphicForm.twistedCommutant K L F σ (δv (v := v) δ₀ c)
abbrev Tv : Subgroup G := AutomorphicForm.twistedCentralizer K L F σ (δv (v := v) δ₀ c)

variable {ι : Type} [Fintype ι] [DecidableEq ι] (b : ι → Matrix (Fin 2) (Fin 2) L)

def B (i : ι) : M2 := (b i).map fun l : L => l ⊗ₜ[K] (1 : F)

def mat (a : ι → F) : M2 := ∑ i, (b i).map fun l : L => l ⊗ₜ[K] a i

theorem tmul_eq_smul_tmul_one (l : L) (a : F) : l ⊗ₜ[K] a = a • (l ⊗ₜ[K] (1 : F)) := by
  rw [AutomorphicForm.rightActions_smul_eq, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]

theorem mat_eq_sum_smul (a : ι → F) : mat (v := v) b a = ∑ i, a i • B (v := v) b i := by
  unfold mat B
  refine Finset.sum_congr rfl fun i _ => ?_
  ext j k
  simp only [Matrix.map_apply, Matrix.smul_apply, B]
  exact tmul_eq_smul_tmul_one (v := v) _ _

def matLin : (ι → F) →ₗ[F] M2 where
  toFun := mat (v := v) b
  map_add' a a' := by
    simp only [mat_eq_sum_smul, Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' r a := by
    simp only [mat_eq_sum_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.smul_sum, smul_smul]

@[scoped simp] theorem matLin_apply (a : ι → F) : matLin (v := v) b a = mat (v := v) b a := rfl

theorem continuous_mat : Continuous (mat (v := v) b : (ι → F) → M2) := by
  haveI : ContinuousAdd M2 := inferInstanceAs (ContinuousAdd (Fin 2 → Fin 2 → E))
  haveI : ContinuousSMul F M2 := inferInstanceAs (ContinuousSMul F (Fin 2 → Fin 2 → E))
  exact IsModuleTopology.continuous_of_linearMap (matLin (v := v) b)

theorem mat_single (j : ι) (r : F) : mat (v := v) b (Pi.single j r) = r • B (v := v) b j := by
  rw [mat_eq_sum_smul, Finset.sum_eq_single j]
  · rw [Pi.single_eq_same]
  · intro i _ hij; rw [Pi.single_eq_of_ne hij, zero_smul]
  · intro h; exact absurd (Finset.mem_univ j) h

section Chart

variable (hb : LinearIndependent K b)
  (hbspan : ∀ X : Matrix (Fin 2) (Fin 2) L,
    X * (δ₀ : Matrix (Fin 2) (Fin 2) L) = (δ₀ : Matrix (Fin 2) (Fin 2) L) * X.map σ ↔
      X ∈ Submodule.span K (Set.range b))

include hb hbspan in
theorem exists_homeomorph :
    ∃ e : (ι → F) ≃ₜ ↥(Dv (v := v) σ δ₀ c), ∀ a : ι → F, ((e a : Dv (v := v) σ δ₀ c) : M2) = mat (v := v) b a := by
  have h := AutomorphicForm.exists_homeomorph_twistedCommutant_map_mul_scalar_forall_coe_eq_sum_map_tmul_of_linearIndependent
    K L F σ δ₀ (cv (v := v) c) ι b hb hbspan
  rw [← δv_eq] at h
  exact h

def ee : (ι → F) ≃ₜ ↥(Dv (v := v) σ δ₀ c) := (exists_homeomorph (v := v) σ δ₀ c b hb hbspan).choose

theorem coe_ee (a : ι → F) : ((ee (v := v) σ δ₀ c b hb hbspan a : Dv (v := v) σ δ₀ c) : M2) = mat (v := v) b a :=
  (exists_homeomorph (v := v) σ δ₀ c b hb hbspan).choose_spec a

include hb hbspan in
theorem mat_mem (a : ι → F) : mat (v := v) b a ∈ Dv (v := v) σ δ₀ c := by
  rw [← coe_ee (v := v) σ δ₀ c b hb hbspan a]; exact (ee (v := v) σ δ₀ c b hb hbspan a).2

include σ δ₀ c hb hbspan in
theorem mat_injective : Function.Injective (mat (v := v) b : (ι → F) → M2) := by
  intro a a' h
  apply (ee (v := v) σ δ₀ c b hb hbspan).injective
  exact Subtype.ext (by rw [coe_ee, coe_ee, h])

theorem mat_ee_symm (X : ↥(Dv (v := v) σ δ₀ c)) :
    mat (v := v) b ((ee (v := v) σ δ₀ c b hb hbspan).symm X) = (X : M2) := by
  rw [← coe_ee (v := v) σ δ₀ c b hb hbspan, Homeomorph.apply_symm_apply]

def good : Set (ι → F) := {a | IsUnit (mat (v := v) b a).det}

theorem continuous_norm_det_mat : Continuous fun a : ι → F => Algebra.norm F (mat (v := v) b a).det :=
  continuous_algebraNorm.comp (continuous_mat (v := v) b).matrix_det

theorem good_eq : (good (v := v) b : Set (ι → F)) = {a | Algebra.norm F (mat (v := v) b a).det ≠ 0} := by
  ext a; exact isUnit_iff_norm_ne_zero _

theorem isOpen_good : IsOpen (good (v := v) b : Set (ι → F)) := by
  rw [good_eq]; exact isOpen_ne_fun (continuous_norm_det_mat (v := v) b) continuous_const

include hb hbspan in
theorem mk''_mem {a : ι → F} (h : IsUnit (mat (v := v) b a).det) :
    Matrix.GeneralLinearGroup.mk'' (mat (v := v) b a) h ∈ Tv (v := v) σ δ₀ c :=
  (AutomorphicForm.mem_twistedCentralizer_iff_coe_mem_twistedCommutant _ _).2
    (mat_mem (v := v) σ δ₀ c b hb hbspan a)

def coord (t : ↥(Tv (v := v) σ δ₀ c)) : ι → F :=
  (ee (v := v) σ δ₀ c b hb hbspan).symm ⟨((t : G) : M2),
    (AutomorphicForm.mem_twistedCentralizer_iff_coe_mem_twistedCommutant _ _).1 t.2⟩

theorem mat_coord (t : ↥(Tv (v := v) σ δ₀ c)) : mat (v := v) b (coord (v := v) σ δ₀ c b hb hbspan t) = ((t : G) : M2) :=
  mat_ee_symm (v := v) σ δ₀ c b hb hbspan _

theorem coord_mem_good (t : ↥(Tv (v := v) σ δ₀ c)) : coord (v := v) σ δ₀ c b hb hbspan t ∈ good (v := v) b := by
  show IsUnit (mat (v := v) b (coord (v := v) σ δ₀ c b hb hbspan t)).det
  rw [mat_coord]; exact Matrix.isUnits_det_units _

end Chart

end L1Main
p2m_reactivate "P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.L1Main"

namespace ISMain

open L1Toolkit L1Main Matrix

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => v.adicCompletion K
local notation "E" => L ⊗[K] v.adicCompletion K
local notation "M2" => Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "G" => GL (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "MF" => Matrix (Fin 2) (Fin 2) (v.adicCompletion K)

attribute [local instance 9999] Algebra.toModule
attribute [local instance] isTopologicalRing_E t2Space_E locallyCompactSpace_E continuousSMul_E
  secondCountableTopology_E isScalarTower_FEE smulCommClass_FEE

variable (σ : L ≃ₐ[K] L) (δ₀ : GL (Fin 2) L) (c : (L ⊗[K] AdeleRing (𝓞 K) K)ˣ)

theorem mem_Dv_iff (X : M2) :
    X ∈ AutomorphicForm.twistedCommutant K L F σ (Matrix.GeneralLinearGroup.map
        (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀) ↔ X ∈ Dv (v := v) σ δ₀ c := by
  rw [AutomorphicForm.mem_twistedCommutant_iff,
    show (X ∈ Dv (v := v) σ δ₀ c ↔ _) from AutomorphicForm.mem_twistedCommutant_iff _ _, δv_eq, Units.val_mul]
  set d : M2 := ((Matrix.GeneralLinearGroup.map
    (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀ : G) : M2) with hd
  set S : G := Matrix.GeneralLinearGroup.scalar (Fin 2) (cv (v := v) c) with hS
  have hSc : ∀ M : M2, (S : M2) * M = M * (S : M2) := fun M => by
    rw [hS]
    show Matrix.scalar (Fin 2) ((cv (v := v) c : E)) * M = M * Matrix.scalar (Fin 2) ((cv (v := v) c : E))
    exact Matrix.scalar_commute _ (fun r' => Commute.all _ _) M
  have hSS : ((S : G) : M2) * (((S⁻¹ : G)) : M2) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  constructor
  · intro h
    calc X * (d * (S : M2)) = (X * d) * (S : M2) := (mul_assoc _ _ _).symm
      _ = (d * X.map (AutomorphicForm.sigmaTensor K L F σ)) * (S : M2) := by rw [h]
      _ = d * (X.map (AutomorphicForm.sigmaTensor K L F σ) * (S : M2)) := mul_assoc _ _ _
      _ = d * ((S : M2) * X.map (AutomorphicForm.sigmaTensor K L F σ)) := by rw [hSc]
      _ = d * (S : M2) * X.map (AutomorphicForm.sigmaTensor K L F σ) := (mul_assoc _ _ _).symm
  · intro h
    have h' : X * d * (S : M2) = d * X.map (AutomorphicForm.sigmaTensor K L F σ) * (S : M2) := by
      rw [mul_assoc, h, mul_assoc, hSc, ← mul_assoc]
    calc X * d = X * d * (S : M2) * ((S⁻¹ : G) : M2) := by rw [mul_assoc (X * d), hSS, mul_one]
      _ = d * X.map (AutomorphicForm.sigmaTensor K L F σ) * (S : M2) * ((S⁻¹ : G) : M2) := by rw [h']
      _ = d * X.map (AutomorphicForm.sigmaTensor K L F σ) := by rw [mul_assoc (d * _), hSS, mul_one]

variable {ι : Type} [Fintype ι] [DecidableEq ι] (b : ι → Matrix (Fin 2) (Fin 2) L)
  (hb : LinearIndependent K b)
  (hbspan : ∀ X : Matrix (Fin 2) (Fin 2) L,
    X * (δ₀ : Matrix (Fin 2) (Fin 2) L) = (δ₀ : Matrix (Fin 2) (Fin 2) L) * X.map σ ↔
      X ∈ Submodule.span K (Set.range b))
  (SΛ : AddSubgroup (Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)))
  (hSΛ : SΛ = (AddSubgroup.closure
        {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) | ∃ (i : ι) (a : v.adicCompletion K), a ∈ v.adicCompletionIntegers K ∧ X = (b i).map (fun l : L => l ⊗ₜ[K] a)}))

def Obox : Set (ι → F) := {a | ∀ k, a k ∈ v.adicCompletionIntegers K}

theorem isCompact_integers : IsCompact ((v.adicCompletionIntegers K : Set F)) := by
  have h := isCompact_range (continuous_subtype_val (p := fun x : F => x ∈ v.adicCompletionIntegers K))
  convert h using 1
  ext x
  simp

theorem isOpen_integers : IsOpen ((v.adicCompletionIntegers K : Set F)) := by
  have h1 : ((v.adicCompletionIntegers K : Set F)) = ((Valued.v.integer : Subring F) : Set F) := by
    ext x
    rw [SetLike.mem_coe, HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 K) K v, SetLike.mem_coe,
      Valuation.mem_integer_iff]
  rw [h1]; exact Valued.isOpen_integer F

theorem Obox_eq : (Obox (v := v) : Set (ι → F)) = Set.pi Set.univ (fun _ : ι => (v.adicCompletionIntegers K : Set F)) := by
  ext a
  exact ⟨fun h => Set.mem_univ_pi.mpr fun k => h k, fun h k => Set.mem_univ_pi.mp h k⟩

theorem isCompact_Obox : IsCompact (Obox (v := v) : Set (ι → F)) := by
  rw [Obox_eq]; exact isCompact_univ_pi fun _ => isCompact_integers (v := v)

theorem isOpen_Obox : IsOpen (Obox (v := v) : Set (ι → F)) := by
  rw [Obox_eq]; exact isOpen_set_pi Set.finite_univ fun _ _ => isOpen_integers (v := v)

theorem zero_mem_Obox : (0 : ι → F) ∈ Obox (v := v) := fun _ => ZeroMemClass.zero_mem _

def OboxSub : AddSubgroup (ι → F) where
  carrier := Obox (v := v)
  add_mem' ha hb := fun k => by rw [Pi.add_apply]; exact AddMemClass.add_mem (ha k) (hb k)
  zero_mem' := fun k => ZeroMemClass.zero_mem _
  neg_mem' ha := fun k => by rw [Pi.neg_apply]; exact NegMemClass.neg_mem (ha k)

def matHom : (ι → F) →+ M2 := (matLin (v := v) b).toAddMonoidHom

@[scoped simp] theorem matHom_apply (a : ι → F) : matHom (v := v) b a = mat (v := v) b a := rfl

include hSΛ in
theorem SΛ_eq_map : SΛ = (OboxSub (v := v)).map (matHom (v := v) b) := by
  rw [hSΛ]
  apply le_antisymm
  · rw [AddSubgroup.closure_le]
    rintro X ⟨i, a, ha, rfl⟩
    refine ⟨Pi.single i a, ?_, ?_⟩
    · intro k
      by_cases hk : k = i
      · subst hk; rw [Pi.single_eq_same]; exact ha
      · rw [Pi.single_eq_of_ne hk]; exact ZeroMemClass.zero_mem _
    · show mat (v := v) b (Pi.single i a) = _
      rw [mat_single]
      ext j k
      simp only [Matrix.smul_apply, B, Matrix.map_apply]
      exact (tmul_eq_smul_tmul_one (v := v) _ _).symm
  · rintro X ⟨a, ha, rfl⟩
    show mat (v := v) b a ∈ _
    unfold mat
    refine AddSubgroup.sum_mem _ fun i _ => AddSubgroup.subset_closure ⟨i, a i, ha i, rfl⟩

include σ δ₀ c hb hbspan hSΛ in
theorem comap_SΛ : SΛ.comap (matHom (v := v) b) = OboxSub (v := v) := by
  rw [SΛ_eq_map (v := v) b SΛ hSΛ]
  exact AddSubgroup.comap_map_eq_self_of_injective (mat_injective (v := v) σ δ₀ c b hb hbspan) _

include hSΛ in
theorem SΛ_le_range : SΛ ≤ (matHom (v := v) b).range := by
  rw [SΛ_eq_map (v := v) b SΛ hSΛ]; exact AddSubgroup.map_le_range _ _

theorem relIndex_ne_zero_of_isCompact_of_isOpen {X : Type*} [AddCommGroup X] [TopologicalSpace X]
    [IsTopologicalAddGroup X] (A B : AddSubgroup X) (hA : IsCompact (A : Set X)) (hB : IsOpen (B : Set X)) :
    B.relIndex A ≠ 0 := by
  haveI : CompactSpace A := isCompact_iff_compactSpace.1 hA
  have hBo : IsOpen ((B.addSubgroupOf A : AddSubgroup A) : Set A) := by
    show IsOpen ((fun x : A => (x : X)) ⁻¹' (B : Set X))
    exact hB.preimage continuous_subtype_val
  haveI : DiscreteTopology (A ⧸ B.addSubgroupOf A) := QuotientAddGroup.discreteTopology hBo
  haveI : Finite (A ⧸ B.addSubgroupOf A) := finite_of_compact_of_discrete
  exact AddSubgroup.index_ne_zero_of_finite

include σ δ₀ c hb hbspan in

theorem isClosedEmbedding_mat : Topology.IsClosedEmbedding (mat (v := v) b) := by
  have h : (mat (v := v) b : (ι → F) → M2) =
      (Subtype.val : ↥(Dv (v := v) σ δ₀ c) → M2) ∘ (ee (v := v) σ δ₀ c b hb hbspan) := by
    funext a; exact (coe_ee (v := v) σ δ₀ c b hb hbspan a).symm
  rw [h]
  exact (AutomorphicForm.isClosed_twistedCommutant K L F σ _).isClosedEmbedding_subtypeVal.comp
    (ee (v := v) σ δ₀ c b hb hbspan).isClosedEmbedding

def Oloc : Set M2 :=
  {x : M2 | x * ((δv (v := v) δ₀ c : G) : M2) = ((δv (v := v) δ₀ c : G) : M2) * x.map (AutomorphicForm.sigmaTensor K L F σ) ∧
    (x = 0 ∨ ∃ s : Fˣ, Valued.v (s : F) ≤ 1 ∧
      Matrix.det x = (Algebra.TensorProduct.includeRight : F →ₐ[K] E) (s : F))}

def Gen : Set M2 :=
  {X : M2 | X ∈ AutomorphicForm.twistedCommutant K L F σ
      (Matrix.GeneralLinearGroup.map (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀) ∧
    ∃ a : F, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}

theorem Gen_eq_Oloc
    (hdiv : ∀ X ∈ AutomorphicForm.twistedCommutant K L F σ
        (Matrix.GeneralLinearGroup.map (Algebra.TensorProduct.includeLeftRingHom : L →+* E) δ₀),
      X ≠ 0 → IsUnit X) :
    Gen (v := v) σ δ₀ = Oloc (v := v) σ δ₀ c := by
  ext X
  simp only [Gen, Oloc, Set.mem_setOf_eq]
  constructor
  · rintro ⟨hXD, a, ha, hdet⟩
    refine ⟨(AutomorphicForm.mem_twistedCommutant_iff _ _).1 ((mem_Dv_iff (v := v) σ δ₀ c X).1 hXD), ?_⟩
    by_cases ha0 : a = 0
    · left
      by_contra hX
      have hu := hdiv X hXD hX
      rw [Matrix.isUnit_iff_isUnit_det, hdet, ha0, TensorProduct.tmul_zero] at hu
      exact not_isUnit_zero hu
    · right
      refine ⟨Units.mk0 a ha0, ?_, ?_⟩
      · rw [Units.val_mk0]; exact (HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 K) K v).1 ha
      · rw [Units.val_mk0, Algebra.TensorProduct.includeRight_apply]; exact hdet
  · rintro ⟨hXD, h⟩
    have hXD' : X ∈ Dv (v := v) σ δ₀ c := (AutomorphicForm.mem_twistedCommutant_iff _ _).2 hXD
    refine ⟨(mem_Dv_iff (v := v) σ δ₀ c X).2 hXD', ?_⟩
    rcases h with rfl | ⟨s, hs, hdet⟩
    · exact ⟨0, ZeroMemClass.zero_mem _, by rw [Matrix.det_zero, TensorProduct.tmul_zero]⟩
    · exact ⟨(s : F), (HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 K) K v).2 hs,
        by rw [hdet, Algebra.TensorProduct.includeRight_apply]⟩

include hb hbspan in
theorem Oloc_subset_range : Oloc (v := v) σ δ₀ c ⊆ Set.range (mat (v := v) b) := by
  intro X hX
  have hXD : X ∈ Dv (v := v) σ δ₀ c := (AutomorphicForm.mem_twistedCommutant_iff _ _).2 hX.1
  exact ⟨(ee (v := v) σ δ₀ c b hb hbspan).symm ⟨X, hXD⟩, mat_ee_symm (v := v) σ δ₀ c b hb hbspan _⟩

end ISMain
p2m_reactivate "P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.L1Main P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.ISMain"

namespace ISMain

open L1Toolkit L1Main Matrix

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => v.adicCompletion K
local notation "E" => L ⊗[K] v.adicCompletion K
local notation "M2" => Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "G" => GL (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "MF" => Matrix (Fin 2) (Fin 2) (v.adicCompletion K)

attribute [local instance 9999] Algebra.toModule
attribute [local instance] isTopologicalRing_E t2Space_E locallyCompactSpace_E continuousSMul_E
  secondCountableTopology_E isScalarTower_FEE smulCommClass_FEE

set_option maxHeartbeats 3200000 in
theorem main
    (σ : L ≃ₐ[K] L) (δ₀ : GL (Fin 2) L) (c : (L ⊗[K] AdeleRing (𝓞 K) K)ˣ)
    {ι : Type} [Fintype ι] [DecidableEq ι] (b : ι → Matrix (Fin 2) (Fin 2) L)
    (hb : LinearIndependent K b)
    (hbspan : ∀ X : Matrix (Fin 2) (Fin 2) L,
      X * (δ₀ : Matrix (Fin 2) (Fin 2) L) = (δ₀ : Matrix (Fin 2) (Fin 2) L) * X.map σ ↔
        X ∈ Submodule.span K (Set.range b))
    (h2 : Module.finrank K L = 2) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (u : (AdeleRing (𝓞 K) K)ˣ)
    (hN : AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ
        (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c) =
      AutomorphicForm.toTensorGL K L (AdeleRing (𝓞 K) K) (AutomorphicForm.centralScalar (𝓞 K) K u))
    (hns : ∀ (x : GL (Fin 2) L) (z : Lˣ),
      x⁻¹ * δ₀ * Matrix.GeneralLinearGroup.map (σ : L →+* L) x ≠
        Matrix.GeneralLinearGroup.scalar (Fin 2) z)
    (SΛ SM : AddSubgroup M2)
    (hSΛ : SΛ = (AddSubgroup.closure
          {X : M2 | ∃ (i : ι) (a : F), a ∈ v.adicCompletionIntegers K ∧ X = (b i).map (fun l : L => l ⊗ₜ[K] a)}))
    (hSM : SM = AddSubgroup.closure (Gen (v := v) σ δ₀))
    (τ : Measure ↥(Tv (v := v) σ δ₀ c)) (hτ : τ.IsHaarMeasure) (tv : ℝ≥0∞)
    (hnsc : ∀ z : (L ⊗[K] v.adicCompletion K)ˣ,
        ¬ AutomorphicForm.IsSigmaConjugate K L (v.adicCompletion K) σ (δv (v := v) δ₀ c)
          (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (hshell : τ {t | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
            Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
              Units.map (Algebra.TensorProduct.includeRight :
                v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} *
          (Ideal.absNorm v.asIdeal : ENNReal) =
        tv +
          τ {t | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
            Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
              Units.map (Algebra.TensorProduct.includeRight :
                v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s}) :
    SΛ.relIndex SM ≠ 0 ∧ SM.relIndex SΛ ≠ 0 ∧
    (∫⁻ t in {t : ↥(Tv (v := v) σ δ₀ c) | ∃ a : ι → F, (∀ k, a k ∈ v.adicCompletionIntegers K) ∧
          ((t : G) : M2) = (∑ k, (b k).map fun l : L => l ⊗ₜ[K] a k)}, ENNReal.ofReal ‖Algebra.norm F (Matrix.det ((t : G) : M2))‖ ∂τ) * ((SΛ.relIndex SM : ℕ) : ℝ≥0∞) =
      (∫⁻ t in {t : ↥(Tv (v := v) σ δ₀ c) | ((t : G) : M2) ∈ (SM : Set M2)}, ENNReal.ofReal ‖Algebra.norm F (Matrix.det ((t : G) : M2))‖ ∂τ) *
        ((SM.relIndex SΛ : ℕ) : ℝ≥0∞) := by

  have hδ := AutomorphicForm.isNormOf_scalar_tensorPlace_of_normString_eq_toTensorGL_centralScalar K L σ
    (Matrix.GeneralLinearGroup.map (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
      Matrix.GeneralLinearGroup.scalar (Fin 2) c) u hN v
  obtain ⟨hO0, -, hOadd, hOneg, -, -⟩ :=
    AutomorphicForm.zero_mem_and_one_mem_and_add_mem_and_neg_mem_and_mul_mem_and_smul_mem_maximalOrder_twistedCommutant_of_not_isSigmaConjugate_scalar
      K L h2 σ hgen v _ (δv (v := v) δ₀ c) hδ hnsc (Oloc (v := v) σ δ₀ c) rfl
  obtain ⟨hOc, ⟨V, hVo, hOV⟩, -⟩ :=
    AutomorphicForm.isCompact_and_exists_isOpen_maximalOrder_twistedCommutant_of_not_isSigmaConjugate_scalar_of_finrank_eq_two
      K L h2 σ hgen v _ (δv (v := v) δ₀ c) hδ hnsc (Oloc (v := v) σ δ₀ c) rfl
  have hdiv := AutomorphicForm.isUnit_of_mem_twistedCommutant_map_of_ne_zero_of_not_isSigmaConjugate_scalar_tensorPlace
    K L h2 σ hgen δ₀ c u hN hns v τ hτ tv hnsc hshell ι b hb hbspan
  have hGen : Gen (v := v) σ δ₀ = Oloc (v := v) σ δ₀ c := Gen_eq_Oloc (v := v) σ δ₀ c hdiv
  let OlocSub : AddSubgroup M2 :=
    { carrier := Oloc (v := v) σ δ₀ c
      add_mem' := fun {x y} hx hy => hOadd x hx y hy
      zero_mem' := hO0
      neg_mem' := fun {x} hx => hOneg x hx }
  have hSM' : SM = OlocSub := by
    rw [hSM, hGen]; exact AddSubgroup.closure_eq OlocSub
  have hSM_coe : (SM : Set M2) = Oloc (v := v) σ δ₀ c := by rw [hSM']; rfl
  have hSMrange : SM ≤ (matHom (v := v) b).range := by
    intro X hX
    rw [← SetLike.mem_coe, hSM_coe] at hX
    obtain ⟨a, ha⟩ := Oloc_subset_range (v := v) σ δ₀ c b hb hbspan hX
    exact ⟨a, ha⟩

  set HM : AddSubgroup (ι → F) := SM.comap (matHom (v := v) b) with hHMdef
  set HO : AddSubgroup (ι → F) := OboxSub (v := v) with hHOdef
  have hHM_coe : (HM : Set (ι → F)) = (mat (v := v) b) ⁻¹' Oloc (v := v) σ δ₀ c := by
    rw [hHMdef, AddSubgroup.coe_comap, hSM_coe]; rfl
  have hHMc : IsCompact (HM : Set (ι → F)) := by
    rw [hHM_coe]; exact (isClosedEmbedding_mat (v := v) σ δ₀ c b hb hbspan).isCompact_preimage hOc
  have hHMo : IsOpen (HM : Set (ι → F)) := by
    rw [hHM_coe, hOV]
    have : (mat (v := v) b) ⁻¹' (V ∩ {x : M2 | x * ((δv (v := v) δ₀ c : G) : M2) =
        ((δv (v := v) δ₀ c : G) : M2) * x.map (AutomorphicForm.sigmaTensor K L F σ)}) = (mat (v := v) b) ⁻¹' V := by
      ext a
      simp only [Set.mem_preimage, Set.mem_inter_iff, Set.mem_setOf_eq, and_iff_left_iff_imp]
      intro _
      exact (AutomorphicForm.mem_twistedCommutant_iff _ _).1 (mat_mem (v := v) σ δ₀ c b hb hbspan a)
    rw [this]
    exact hVo.preimage (continuous_mat (v := v) b)
  have hHOc : IsCompact (HO : Set (ι → F)) := isCompact_Obox (v := v)
  have hHOo : IsOpen (HO : Set (ι → F)) := isOpen_Obox (v := v)
  have r1eq : SΛ.relIndex SM = HO.relIndex HM := by
    rw [hHOdef, ← comap_SΛ (v := v) σ δ₀ c b hb hbspan SΛ hSΛ, hHMdef, AddSubgroup.relIndex_comap,
      AddSubgroup.map_comap_eq_self hSMrange]
  have r2eq : SM.relIndex SΛ = HM.relIndex HO := by
    rw [hHOdef, ← comap_SΛ (v := v) σ δ₀ c b hb hbspan SΛ hSΛ, hHMdef, AddSubgroup.relIndex_comap,
      AddSubgroup.map_comap_eq_self (SΛ_le_range (v := v) b SΛ hSΛ)]
  have hr1 : HO.relIndex HM ≠ 0 := relIndex_ne_zero_of_isCompact_of_isOpen HM HO hHMc hHOo
  have hr2 : HM.relIndex HO ≠ 0 := relIndex_ne_zero_of_isCompact_of_isOpen HO HM hHOc hHMo
  refine ⟨by rw [r1eq]; exact hr1, by rw [r2eq]; exact hr2, ?_⟩

  letI mF : MeasurableSpace F := borel F
  haveI : BorelSpace F := ⟨rfl⟩
  haveI : BorelSpace (ι → F) := inferInstance
  set μ : Measure (ι → F) := Measure.addHaar with hμ
  haveI : MeasurableAdd (ι → F) := inferInstance

  haveI : T2Space M2 := inferInstanceAs (T2Space (Fin 2 → Fin 2 → E))
  have hSMclosed : IsClosed (SM : Set M2) := by
    rw [hSM_coe]; exact hOc.isClosed
  set W : Set G := {g : G | (g : M2) ∈ (SM : Set M2)} with hWdef
  have hW : MeasurableSet[AutomorphicForm.glBorelOf (L ⊗[K] v.adicCompletion K)] W := by
    letI : MeasurableSpace G := AutomorphicForm.glBorelOf (L ⊗[K] v.adicCompletion K)
    haveI : BorelSpace G := AutomorphicForm.borelSpace_glBorelOf _
    exact (hSMclosed.preimage Units.continuous_val).measurableSet

  have hL1 := AutomorphicForm.setLIntegral_twistedCentralizer_norm_det_mul_measure_pi_integers_eq_setLIntegral_lattice_mul_measure_preimage_of_isAddHaarMeasure
    K L h2 σ hgen δ₀ c u hN hns v τ hτ ι b hb hbspan μ W hW

  have hPre : {a : ι → F | ∃ t : ↥(Tv (v := v) σ δ₀ c), (t : G) ∈ W ∧ ((t : G) : M2) = (∑ k, (b k).map fun l : L => l ⊗ₜ[K] a k)} =
      good (v := v) b ∩ (HM : Set (ι → F)) := by
    ext a
    simp only [Set.mem_setOf_eq, Set.mem_inter_iff, hWdef, hHMdef, AddSubgroup.coe_comap, Set.mem_preimage,
      matHom_apply]
    constructor
    · rintro ⟨t, htW, hta⟩
      have hta' : ((t : G) : M2) = mat (v := v) b a := hta
      refine ⟨?_, ?_⟩
      · show IsUnit (mat (v := v) b a).det
        rw [← hta']; exact Matrix.isUnits_det_units _
      · show mat (v := v) b a ∈ (SM : Set M2)
        rw [← hta']; exact htW
    · rintro ⟨ha, haM⟩
      exact ⟨⟨Matrix.GeneralLinearGroup.mk'' (mat (v := v) b a) ha, mk''_mem (v := v) σ δ₀ c b hb hbspan ha⟩,
        haM, rfl⟩
  have hnull : μ (good (v := v) b)ᶜ = 0 := by
    have h := AutomorphicForm.measure_setOf_algebraNorm_det_sum_map_tmul_eq_zero_eq_zero_of_isUnit K L v ι b
      (coord (v := v) σ δ₀ c b hb hbspan 1) (coord_mem_good (v := v) σ δ₀ c b hb hbspan 1) μ
    have hset : (good (v := v) b)ᶜ = {a : ι → F |
        Algebra.norm F (Matrix.det (∑ i : ι, (b i).map fun l : L => l ⊗ₜ[K] a i : M2)) = 0} := by
      ext a
      rw [Set.mem_compl_iff, Set.mem_setOf_eq]
      show ¬ IsUnit (mat (v := v) b a).det ↔ _
      rw [isUnit_iff_norm_ne_zero, not_not]
      rfl
    rw [hset]; exact h
  have hμPre : μ (good (v := v) b ∩ (HM : Set (ι → F))) = μ (HM : Set (ι → F)) := by
    rw [Set.inter_comm]
    have h := measure_inter_add_diff (μ := μ) (HM : Set (ι → F)) (isOpen_good (v := v) b).measurableSet
    have h0 : μ ((HM : Set (ι → F)) \ good (v := v) b) = 0 := measure_mono_null (fun a ha => ha.2) hnull
    rw [h0, add_zero] at h
    exact h

  have hIm : MeasurableSet ((HO ⊓ HM : AddSubgroup (ι → F)) : Set (ι → F)) := by
    rw [AddSubgroup.coe_inf]
    exact (hHOc.isClosed.inter hHMc.isClosed).measurableSet
  have hμHO : μ (HO : Set (ι → F)) = ((HM.relIndex HO : ℕ) : ℝ≥0∞) * μ ((HO ⊓ HM : AddSubgroup (ι → F)) : Set (ι → F)) := by
    rw [← AddSubgroup.inf_relIndex_left HO HM]
    refine MeasureTheory.Measure.measure_coe_eq_relIndex_mul_of_le_of_isAddLeftInvariant μ (HO ⊓ HM) HO
      inf_le_left hIm ?_
    rw [AddSubgroup.inf_relIndex_left]; exact hr2
  have hμHM : μ (HM : Set (ι → F)) = ((HO.relIndex HM : ℕ) : ℝ≥0∞) * μ ((HO ⊓ HM : AddSubgroup (ι → F)) : Set (ι → F)) := by
    rw [← AddSubgroup.inf_relIndex_right HO HM]
    refine MeasureTheory.Measure.measure_coe_eq_relIndex_mul_of_le_of_isAddLeftInvariant μ (HO ⊓ HM) HM
      inf_le_right hIm ?_
    rw [AddSubgroup.inf_relIndex_right]; exact hr1

  have hO0 : μ (HO : Set (ι → F)) ≠ 0 := (hHOo.measure_pos μ ⟨0, zero_mem_Obox (v := v)⟩).ne'
  have hOt : μ (HO : Set (ι → F)) ≠ ⊤ := hHOc.measure_lt_top.ne

  have hOset : {a : ι → F | ∀ k, a k ∈ v.adicCompletionIntegers K} = (HO : Set (ι → F)) := rfl
  rw [hPre, hμPre, hOset] at hL1

  have hWset : {t : ↥(Tv (v := v) σ δ₀ c) | (t : G) ∈ W} =
      {t : ↥(Tv (v := v) σ δ₀ c) | ((t : G) : M2) ∈ (SM : Set M2)} := rfl
  rw [hWset] at hL1
  rw [r1eq, r2eq]
  refine (ENNReal.mul_left_inj hO0 hOt).1 ?_
  have e1 : ∀ (A R : ℝ≥0∞), A * R * μ (HO : Set (ι → F)) = R * (A * μ (HO : Set (ι → F))) := fun A R => by ring
  rw [e1, e1, hL1, hμHM, hμHO]
  ring

end ISMain
p2m_reactivate "P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.L1Main P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.ISMain"

end
p2m_reactivate "P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.L1Main P2MW.S_AutomorphicForm_setLIntegral_lattice_norm_det_mul_relIndex_eq_setLIntegral_closure_det_mem_integers_mul_relIndex_of_not_isSigmaConjugate_scalar.ISMain"

open L1Toolkit L1Main ISMain in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (δ₀ : GL (Fin 2) L) (c : (L ⊗[K] AdeleRing (𝓞 K) K)ˣ) (u : (AdeleRing (𝓞 K) K)ˣ)
    (hN : AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ
        (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c) =
      AutomorphicForm.toTensorGL K L (AdeleRing (𝓞 K) K) (AutomorphicForm.centralScalar (𝓞 K) K u))
    (hns : ∀ (x : GL (Fin 2) L) (z : Lˣ),
      x⁻¹ * δ₀ * Matrix.GeneralLinearGroup.map (σ : L →+* L) x ≠
        Matrix.GeneralLinearGroup.scalar (Fin 2) z)
    (v : HeightOneSpectrum (𝓞 K))
    (τ : Measure ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ
          (AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c))))
    (hτ : τ.IsHaarMeasure) (tv : ℝ≥0∞)
    (hnsc : ∀ z : (L ⊗[K] v.adicCompletion K)ˣ,
        ¬ AutomorphicForm.IsSigmaConjugate K L (v.adicCompletion K) σ
          (AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c))
          (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (hshell : τ {t | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
            Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
              Units.map (Algebra.TensorProduct.includeRight :
                v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} *
          (Ideal.absNorm v.asIdeal : ENNReal) =
        tv +
          τ {t | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
            Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
              Units.map (Algebra.TensorProduct.includeRight :
                v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s})
    (ι : Type) [Fintype ι] [DecidableEq ι]
    (b : ι → Matrix (Fin 2) (Fin 2) L) (hb : LinearIndependent K b)
    (hbspan : ∀ X : Matrix (Fin 2) (Fin 2) L,
      X * (δ₀ : Matrix (Fin 2) (Fin 2) L) = (δ₀ : Matrix (Fin 2) (Fin 2) L) * X.map σ ↔
        X ∈ Submodule.span K (Set.range b)) :
    (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            ∃ (i : ι) (a : v.adicCompletion K), a ∈ v.adicCompletionIntegers K ∧
              X = (b i).map (fun l : L => l ⊗ₜ[K] a)}).relIndex (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            X ∈ twistedCommutant K L (v.adicCompletion K) σ
                (Matrix.GeneralLinearGroup.map
                  (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] v.adicCompletion K) δ₀) ∧
              ∃ a : v.adicCompletion K, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}) ≠ 0 ∧
    (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            X ∈ twistedCommutant K L (v.adicCompletion K) σ
                (Matrix.GeneralLinearGroup.map
                  (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] v.adicCompletion K) δ₀) ∧
              ∃ a : v.adicCompletion K, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}).relIndex (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            ∃ (i : ι) (a : v.adicCompletion K), a ∈ v.adicCompletionIntegers K ∧
              X = (b i).map (fun l : L => l ⊗ₜ[K] a)}) ≠ 0 ∧
    (∫⁻ t in {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ
          (AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c))) |
          ∃ a : ι → v.adicCompletion K, (∀ k, a k ∈ v.adicCompletionIntegers K) ∧
            ((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)) = (∑ k, (b k).map fun l : L => l ⊗ₜ[K] a k)}, ENNReal.ofReal ‖Algebra.norm (v.adicCompletion K) (Matrix.det ((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)))‖ ∂τ) * (((AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            ∃ (i : ι) (a : v.adicCompletion K), a ∈ v.adicCompletionIntegers K ∧
              X = (b i).map (fun l : L => l ⊗ₜ[K] a)}).relIndex (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            X ∈ twistedCommutant K L (v.adicCompletion K) σ
                (Matrix.GeneralLinearGroup.map
                  (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] v.adicCompletion K) δ₀) ∧
              ∃ a : v.adicCompletion K, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}) : ℕ) : ℝ≥0∞) =
      (∫⁻ t in {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ
          (AutomorphicForm.tensorPlace K L v (Matrix.GeneralLinearGroup.map
            (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] AdeleRing (𝓞 K) K) δ₀ *
          Matrix.GeneralLinearGroup.scalar (Fin 2) c))) |
          ((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)) ∈ (((AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            X ∈ twistedCommutant K L (v.adicCompletion K) σ
                (Matrix.GeneralLinearGroup.map
                  (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] v.adicCompletion K) δ₀) ∧
              ∃ a : v.adicCompletion K, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}) : AddSubgroup (Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K))) : Set (Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)))}, ENNReal.ofReal ‖Algebra.norm (v.adicCompletion K) (Matrix.det ((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)))‖ ∂τ) * (((AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            X ∈ twistedCommutant K L (v.adicCompletion K) σ
                (Matrix.GeneralLinearGroup.map
                  (Algebra.TensorProduct.includeLeftRingHom : L →+* L ⊗[K] v.adicCompletion K) δ₀) ∧
              ∃ a : v.adicCompletion K, a ∈ v.adicCompletionIntegers K ∧ X.det = (1 : L) ⊗ₜ[K] a}).relIndex (AddSubgroup.closure
          {X : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K) |
            ∃ (i : ι) (a : v.adicCompletion K), a ∈ v.adicCompletionIntegers K ∧
              X = (b i).map (fun l : L => l ⊗ₜ[K] a)}) : ℕ) : ℝ≥0∞) := by
  exact ISMain.main (v := v) σ δ₀ c b hb hbspan h2 hgen u hN hns _ _ rfl rfl τ hτ tv hnsc hshell
