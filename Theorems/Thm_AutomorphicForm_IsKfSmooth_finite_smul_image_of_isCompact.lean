module
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_IsKfSmooth_finite_smul_image_of_isCompact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField FLT.SmoothVectors

theorem AutomorphicForm.IsKfSmooth.finite_smul_image_of_isCompact
    {F : Type} [Field F] [NumberField F] {φ : AdelicGL2 (𝓞 F) F → ℂ}
    (hφ : IsKfSmooth F φ) {K : Set ↥(finiteAdelicGL2Subgroup F)} (hK : IsCompact K) :
    Set.Finite ((· • (RightTranslationFn.mk φ :
      RightTranslationFn (AdelicGL2 (𝓞 F) F) ℂ)) '' K) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsKfSmooth_finite_smul_image_of_isCompact.solution
