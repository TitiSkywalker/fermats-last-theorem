import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology
import Definitions.Def_Mathlib_Topology_Algebra_ContinuousMonoidHom
import Definitions.Def_Mathlib_Topology_Algebra_Group_Units
import Definitions.Def_Mathlib_Topology_Algebra_Module_Quotient
import Lean
import Definitions.Def_AutomorphicForm_TwistedOrbital
import Definitions.Def_AutomorphicForm_FormalBaseChange
import Definitions.Def_NumberField_PrincipalLevel
import Definitions.Def_NumberField_TateGlobalZeta
import Definitions.Def_LanglandsTunnell_ConverseData
import Definitions.Def_LocalLanglands_HeckeCosetLocal
import Definitions.Def_M4aHerbrand_GenuineDescent
import Definitions.Def_TwistedNormClasses
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
import Definitions.Def_AutomorphicForm_TwistedGeometricRemainder
import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
import Definitions.Def_AutomorphicForm_CanonicalTruncationDomain
import Definitions.Def_AutomorphicForm_GeometricRemainder
import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
import Definitions.Def_AutomorphicForm_SigmaAdelicAction
import Definitions.Def_AutomorphicForm_AdelicKernel
import Definitions.Def_NumberField_AdelicHeight
import Definitions.Def_AutomorphicForm_WeylIntertwining
import Definitions.Def_HaarQuotient
import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
import P2M.Util
namespace P2MW.S_AutomorphicForm_forall_exists_isHaarMeasure_centralizer_globalPoints_integral_eq_mul_integral_prod_diagUnits2
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering

attribute [local instance] NumberField.AdelicHaar.glBorel AutomorphicForm.centralizerBorel

open LanglandsTunnell.CubicInduction (diagUnits2)

noncomputable section

namespace K42Torus

section Fixed

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

abbrev T : L →ₗ[K] L := (σ : L →ₐ[K] L).toLinearMap - LinearMap.id

variable [FiniteDimensional K L] [IsGalois K L] (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
include hgen

end Fixed

section NormString

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

def P (δ : GL (Fin 2) (L ⊗[K] A)) (k : ℕ) : GL (Fin 2) (L ⊗[K] A) :=
  ((List.range k).map fun i => (⇑(AutomorphicForm.sigmaGL K L A σ))^[i] δ).prod

end NormString

section Iterate

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

variable [FiniteDimensional K L] [IsGalois K L] (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
include hgen

end Iterate

section Main

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L) [FiniteDimensional K L] [IsGalois K L] (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
  (a b : Aˣ) (hab : IsUnit ((b : A) - a)) (α β : (L ⊗[K] A)ˣ)
  (hN : AutomorphicForm.normString K L A σ (diagUnits2 α β) = AutomorphicForm.toTensorGL K L A (diagUnits2 a b))

local notation "E" => L ⊗[K] A
local notation "ι" => (fun y : A => (1 : L) ⊗ₜ[K] y)

theorem diagUnits2_apply_00 {R : Type} [CommRing R] (x y : Rˣ) :
    ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) 0 0 = x := rfl
theorem diagUnits2_apply_01 {R : Type} [CommRing R] (x y : Rˣ) :
    ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) 0 1 = 0 := rfl
theorem diagUnits2_apply_10 {R : Type} [CommRing R] (x y : Rˣ) :
    ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) 1 0 = 0 := rfl
theorem diagUnits2_apply_11 {R : Type} [CommRing R] (x y : Rˣ) :
    ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) 1 1 = y := rfl

theorem offdiag_eq_zero_of_commute {R : Type} [CommRing R] (x y : Rˣ) (hxy : IsUnit ((y : R) - x))
    (M : Matrix (Fin 2) (Fin 2) R)
    (h : M * ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
      ((diagUnits2 x y : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) * M) :
    M 0 1 = 0 ∧ M 1 0 = 0 := by
  have h01 := congrFun (congrFun h 0) 1
  have h10 := congrFun (congrFun h 1) 0
  simp only [Matrix.mul_apply, Fin.sum_univ_two, diagUnits2_apply_00, diagUnits2_apply_01, diagUnits2_apply_10,
    diagUnits2_apply_11, mul_zero, zero_mul, add_zero, zero_add] at h01 h10
  obtain ⟨u, hu⟩ := hxy
  constructor
  · have : M 0 1 * ((y : R) - x) = 0 := by rw [mul_sub, h01, mul_comm (x : R) (M 0 1), sub_self]
    rw [← hu] at this
    exact (Units.mul_left_eq_zero u).1 this
  · have : M 1 0 * ((y : R) - x) = 0 := by rw [mul_sub, h10, mul_comm (y : R) (M 1 0), sub_self]
    rw [← hu] at this
    exact (Units.mul_left_eq_zero u).1 this

include hgen hab hN

end Main

end K42Torus

end

namespace K42REG

open scoped TensorProduct

section Generic

variable {R : Type*} [CommRing R] (s : R →+* R)

end Generic

variable (K L : Type) [Field K] [Field L] [Algebra K L]

end K42REG

namespace K42CT

open MeasureTheory NumberField Topology AutomorphicForm
open scoped TensorProduct TensorProduct.RightActions
open LanglandsTunnell.CubicInduction (diagUnits2)

section Corr

variable {G H : Type} [Group G] [TopologicalSpace G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

end Corr

section DiagTorus

variable {A : Type} [CommRing A] [TopologicalSpace A] [IsTopologicalRing A]

omit [TopologicalSpace A] [IsTopologicalRing A] in
theorem diagUnits2_mem_centralizer (a b : Aˣ) (p : Aˣ × Aˣ) :
    diagUnits2 p.1 p.2 ∈ Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A)) := by
  rw [Subgroup.mem_centralizer_singleton_iff]
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [Units.val_mul, Units.val_mul]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, LanglandsTunnell.CubicInduction.coe_diagUnits2, mul_comm]

omit [TopologicalSpace A] [IsTopologicalRing A] in
theorem offdiag_of_mem (a b : Aˣ) (hab : IsUnit ((b : A) - a)) (s : GL (Fin 2) A)
    (hs : s ∈ Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A))) :
    (s : Matrix (Fin 2) (Fin 2) A) 0 1 = 0 ∧ (s : Matrix (Fin 2) (Fin 2) A) 1 0 = 0 := by
  rw [Subgroup.mem_centralizer_singleton_iff] at hs
  have hsM : (s : Matrix (Fin 2) (Fin 2) A) * ((diagUnits2 a b : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) =
      ((diagUnits2 a b : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) * s := by
    rw [← Units.val_mul, hs, Units.val_mul]
  exact K42Torus.offdiag_eq_zero_of_commute a b hab _ hsM

def diagEntry₀ (a b : Aˣ) (hab : IsUnit ((b : A) - a))
    (s : Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A))) : Aˣ where
  val := ((s : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 0 0
  inv := (((s : GL (Fin 2) A)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 0 0
  val_inv := by
    obtain ⟨h01, h10⟩ := offdiag_of_mem a b hab _ s.2
    have h := congrFun (congrFun ((s : GL (Fin 2) A).mul_inv) 0) 0
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq, h01, zero_mul, add_zero] at h
    exact h
  inv_val := by
    obtain ⟨h01, h10⟩ := offdiag_of_mem a b hab _ (Subgroup.inv_mem _ s.2)
    have h := congrFun (congrFun ((s : GL (Fin 2) A).inv_mul) 0) 0
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq, h01, zero_mul, add_zero] at h
    exact h

def diagEntry₁ (a b : Aˣ) (hab : IsUnit ((b : A) - a))
    (s : Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A))) : Aˣ where
  val := ((s : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 1 1
  inv := (((s : GL (Fin 2) A)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 1 1
  val_inv := by
    obtain ⟨h01, h10⟩ := offdiag_of_mem a b hab _ s.2
    have h := congrFun (congrFun ((s : GL (Fin 2) A).mul_inv) 1) 1
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq, h10, zero_mul, zero_add] at h
    exact h
  inv_val := by
    obtain ⟨h01, h10⟩ := offdiag_of_mem a b hab _ (Subgroup.inv_mem _ s.2)
    have h := congrFun (congrFun ((s : GL (Fin 2) A).inv_mul) 1) 1
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq, h10, zero_mul, zero_add] at h
    exact h

def diagTorusEquiv (a b : Aˣ) (hab : IsUnit ((b : A) - a)) :
    Aˣ × Aˣ ≃ₜ* Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A)) where
  toFun p := ⟨diagUnits2 p.1 p.2, diagUnits2_mem_centralizer a b p⟩
  invFun s := (diagEntry₀ a b hab s, diagEntry₁ a b hab s)
  left_inv p := Prod.ext (Units.ext rfl) (Units.ext rfl)
  right_inv s := by
    obtain ⟨h01, h10⟩ := offdiag_of_mem a b hab _ s.2
    refine Subtype.ext (Matrix.GeneralLinearGroup.ext fun i j => ?_)
    fin_cases i <;> fin_cases j
    · rfl
    · exact h01.symm
    · exact h10.symm
    · rfl
  map_mul' p q := Subtype.ext (Matrix.GeneralLinearGroup.ext fun i j => by
    show ((diagUnits2 (p * q).1 (p * q).2 : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) i j =
      (((diagUnits2 p.1 p.2 : GL (Fin 2) A) * diagUnits2 q.1 q.2 : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) i j
    rw [Units.val_mul]
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, LanglandsTunnell.CubicInduction.coe_diagUnits2])
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine Units.continuous_iff.mpr ⟨?_, ?_⟩
    · refine continuous_matrix fun i j => ?_
      fin_cases i <;> fin_cases j
      · exact Units.continuous_val.comp continuous_fst
      · exact continuous_const
      · exact continuous_const
      · exact Units.continuous_val.comp continuous_snd
    · refine continuous_matrix fun i j => ?_
      fin_cases i <;> fin_cases j
      · exact Units.continuous_coe_inv.comp continuous_fst
      · exact continuous_const
      · exact continuous_const
      · exact Units.continuous_coe_inv.comp continuous_snd
  continuous_invFun := by
    have hval : Continuous fun s : Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A)) =>
        ((s : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) := Units.continuous_val.comp continuous_subtype_val
    have hinv : Continuous fun s : Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) A)) =>
        (((s : GL (Fin 2) A)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) :=
      Units.continuous_coe_inv.comp continuous_subtype_val
    refine Continuous.prodMk ?_ ?_ <;>
      refine Units.continuous_iff.mpr ⟨(hval.matrix_elem _ _), (hinv.matrix_elem _ _)⟩

end DiagTorus

section Embedding

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] [T2Space A]

end Embedding

section ArchSC

variable (K : Type) [Field K] [NumberField K]

omit [NumberField K] in
theorem secondCountableTopology_completion (v : InfinitePlace K) : SecondCountableTopology v.Completion :=
  (InfinitePlace.Completion.isometry_extensionEmbedding v).isEmbedding.secondCountableTopology

theorem secondCountableTopology_infiniteAdeleRing : SecondCountableTopology (InfiniteAdeleRing K) := by
  haveI := secondCountableTopology_completion K
  exact inferInstanceAs (SecondCountableTopology ((v : InfinitePlace K) → v.Completion))

end ArchSC

end K42CT

open AutomorphicForm in

theorem solution
    (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ]
    (νZK : Measure (AdeleRing (𝓞 K) K)ˣ) [νZK.IsHaarMeasure]
    (cτK : ℝ) (hcτK : 0 < cτK) :
    ∀ γ : GL (Fin 2) K, (γ : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 → (γ : Matrix (Fin 2) (Fin 2) K) 0 1 = 0 →
      (γ : Matrix (Fin 2) (Fin 2) K) 0 0 / (γ : Matrix (Fin 2) (Fin 2) K) 1 1 ≠ 1 →
    ∃ τ : Measure (Subgroup.centralizer ({AutomorphicForm.globalPoints (𝓞 K) K γ} : Set (AdelicGL2 (𝓞 K) K))),
      τ.IsHaarMeasure ∧
      ∀ g : AdelicGL2 (𝓞 K) K → ℂ,
        ∫ s : Subgroup.centralizer ({AutomorphicForm.globalPoints (𝓞 K) K γ} : Set (AdelicGL2 (𝓞 K) K)),
            g (s : AdelicGL2 (𝓞 K) K) ∂τ =
          cτK * ∫ p : (AdeleRing (𝓞 K) K)ˣ × (AdeleRing (𝓞 K) K)ˣ, g (diagUnits2 p.1 p.2) ∂(νZK.prod νZK) := by
  classical
  intro γ hγ₁ hγ₂ hreg

  haveI hsc : SecondCountableTopology (AdeleRing (𝓞 K) K) := NumberField.AdeleRing.secondCountableTopology K
  haveI : SecondCountableTopology (AdeleRing (𝓞 K) K)ᵐᵒᵖ := MulOpposite.opHomeomorph.symm.isInducing.secondCountableTopology
  haveI : SecondCountableTopology (AdeleRing (𝓞 K) K)ˣ := Units.isInducing_embedProduct.secondCountableTopology
  haveI : LocallyCompactSpace (AdeleRing (𝓞 K) K)ᵐᵒᵖ := MulOpposite.opHomeomorph.symm.isClosedEmbedding.locallyCompactSpace
  haveI : LocallyCompactSpace (AdeleRing (𝓞 K) K)ˣ := Units.isClosedEmbedding_embedProduct.locallyCompactSpace
  haveI : BorelSpace ((AdeleRing (𝓞 K) K)ˣ × (AdeleRing (𝓞 K) K)ˣ) := Prod.borelSpace
  haveI : SigmaCompactSpace (AdeleRing (𝓞 K) K)ˣ := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : SigmaFinite νZK := Measure.IsHaarMeasure.sigmaFinite νZK
  haveI : SFinite νZK := inferInstance
  haveI : Measure.IsHaarMeasure (νZK.prod νZK) := inferInstance
  haveI : BorelSpace (AdelicGL2 (𝓞 K) K) := NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 K) K

  have hdet := Matrix.GeneralLinearGroup.det_ne_zero γ
  rw [Matrix.det_fin_two, hγ₁, mul_zero, sub_zero] at hdet
  have ha : (γ : Matrix (Fin 2) (Fin 2) K) 0 0 ≠ 0 := left_ne_zero_of_mul hdet
  have hb : (γ : Matrix (Fin 2) (Fin 2) K) 1 1 ≠ 0 := right_ne_zero_of_mul hdet
  have hne : (γ : Matrix (Fin 2) (Fin 2) K) 0 0 ≠ (γ : Matrix (Fin 2) (Fin 2) K) 1 1 := by
    intro h; apply hreg; rw [h, div_self hb]
  let a : (AdeleRing (𝓞 K) K)ˣ := Units.map (algebraMap K (AdeleRing (𝓞 K) K)).toMonoidHom (Units.mk0 _ ha)
  let b : (AdeleRing (𝓞 K) K)ˣ := Units.map (algebraMap K (AdeleRing (𝓞 K) K)).toMonoidHom (Units.mk0 _ hb)
  have hab : IsUnit ((b : AdeleRing (𝓞 K) K) - a) := by
    show IsUnit (algebraMap K (AdeleRing (𝓞 K) K) ((γ : Matrix (Fin 2) (Fin 2) K) 1 1) -
      algebraMap K (AdeleRing (𝓞 K) K) ((γ : Matrix (Fin 2) (Fin 2) K) 0 0))
    rw [← map_sub]
    exact (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne.symm)).map (algebraMap K (AdeleRing (𝓞 K) K))
  have hγ : AutomorphicForm.globalPoints (𝓞 K) K γ = diagUnits2 a b := by
    refine Matrix.GeneralLinearGroup.ext fun i j => ?_
    show algebraMap K (AdeleRing (𝓞 K) K) ((γ : Matrix (Fin 2) (Fin 2) K) i j) = _
    fin_cases i <;> fin_cases j
    · rfl
    · show algebraMap K (AdeleRing (𝓞 K) K) ((γ : Matrix (Fin 2) (Fin 2) K) 0 1) =
        ((diagUnits2 a b : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) 0 1
      rw [hγ₂, map_zero]; rfl
    · show algebraMap K (AdeleRing (𝓞 K) K) ((γ : Matrix (Fin 2) (Fin 2) K) 1 0) =
        ((diagUnits2 a b : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) 1 0
      rw [hγ₁, map_zero]; rfl
    · rfl
  rw [hγ]

  set e := K42CT.diagTorusEquiv a b hab with he
  haveI : BorelSpace (Subgroup.centralizer ({diagUnits2 a b} : Set (AdelicGL2 (𝓞 K) K))) := ⟨rfl⟩
  haveI hH : ((νZK.prod νZK).map e).IsHaarMeasure := e.isHaarMeasure_map _
  have hc0 : ENNReal.ofReal cτK ≠ 0 := by rw [ne_eq, ENNReal.ofReal_eq_zero]; push Not; exact hcτK
  refine ⟨ENNReal.ofReal cτK • (νZK.prod νZK).map e, Measure.IsHaarMeasure.smul _ hc0 ENNReal.ofReal_ne_top, fun g => ?_⟩
  rw [integral_smul_measure, ENNReal.toReal_ofReal hcτK.le,
    show (⇑e) = ⇑(e.toHomeomorph.toMeasurableEquiv) from rfl, MeasureTheory.integral_map_equiv, Complex.real_smul]
  rfl
