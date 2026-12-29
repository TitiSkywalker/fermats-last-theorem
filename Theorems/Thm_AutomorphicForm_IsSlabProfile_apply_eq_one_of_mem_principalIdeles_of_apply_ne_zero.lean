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
public import P2M.Sol.S_AutomorphicForm_IsSlabProfile_apply_eq_one_of_mem_principalIdeles_of_apply_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm
open scoped NNReal ENNReal Topology

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

noncomputable section

theorem AutomorphicForm.IsSlabProfile.apply_eq_one_of_mem_principalIdeles_of_apply_ne_zero
    (F : Type) [Field F] [NumberField F]
    (Z : Subgroup (AdeleRing (𝓞 F) F)ˣ) (ξ : Z →* ℂˣ)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (_hφ : AutomorphicForm.IsSlabProfile F Z ξ φ)
    (g₀ : AdelicGL2 (𝓞 F) F) (_hg₀ : φ g₀ ≠ 0)
    (z : Z) (_hz : (z : (AdeleRing (𝓞 F) F)ˣ) ∈ M4aHerbrand.principalIdeles (𝓞 F) F) :
    ξ z = 1 := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsSlabProfile_apply_eq_one_of_mem_principalIdeles_of_apply_ne_zero.solution

end
