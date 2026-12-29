module
public import Definitions.Def_AutomorphicForm_RowIsometryInvariance
public import Definitions.Def_AutomorphicForm_AutomorphicFnAt
public import Definitions.Def_AutomorphicForm_SlabProfile
public import Definitions.Def_AutomorphicForm_ResidualSpan
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_EtaFamily
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_AutomorphicForm_ArchKFinite
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_NumberField_AdelicBox
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_AutomorphicForm_RationalTorusUnipotentQuotient
public import Mathlib.Analysis.Meromorphic.NormalForm
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_IsSlabProfile_apply_eq_one_of_mem_principalIdeles_of_apply_ne_zero

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm
open scoped NNReal ENNReal Topology

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

noncomputable section

theorem solution
    (F : Type) [Field F] [NumberField F]
    (Z : Subgroup (AdeleRing (𝓞 F) F)ˣ) (ξ : Z →* ℂˣ)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (_hφ : AutomorphicForm.IsSlabProfile F Z ξ φ)
    (g₀ : AdelicGL2 (𝓞 F) F) (_hg₀ : φ g₀ ≠ 0)
    (z : Z) (_hz : (z : (AdeleRing (𝓞 F) F)ˣ) ∈ M4aHerbrand.principalIdeles (𝓞 F) F) :
    ξ z = 1 := by
  obtain ⟨u, hu⟩ := _hz
  have hγ : (Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) F) ∈ borelSubgroup F := by
    rw [AutomorphicForm.mem_borelSubgroup_iff]
    simp
  have hmap : globalPoints (𝓞 F) F (Matrix.GeneralLinearGroup.scalar (Fin 2) u) =
      centralScalar (𝓞 F) F (z : (AdeleRing (𝓞 F) F)ˣ) := by
    rw [← hu]
    ext i j
    simp [AutomorphicForm.globalPoints, AutomorphicForm.centralScalar, Matrix.GeneralLinearGroup.map, Matrix.diagonal_apply]
    split_ifs <;> simp
  have h1 := _hφ.borel_mul _ hγ g₀
  have h2 := _hφ.central_transform z g₀
  rw [hmap] at h1
  rw [h1] at h2
  have h3 : ((ξ z : ℂˣ) : ℂ) = 1 := by
    have h4 : ((ξ z : ℂˣ) : ℂ) * φ g₀ = 1 * φ g₀ := by rw [one_mul]; exact h2.symm
    exact mul_right_cancel₀ _hg₀ h4
  exact Units.val_eq_one.mp h3
end
