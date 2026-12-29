module
public import Definitions.Def_AutomorphicForm_ArchDerivCasimir
public import Definitions.Def_AutomorphicForm_WhittakerCoefficient
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_NumberField_AdelicBox
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_isArchSmoothAt_whittakerCoefficient_and_archDerivAt_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField IsDedekindDomain AutomorphicForm NumberField.AdelicBox

theorem LanglandsTunnell.isArchSmoothAt_whittakerCoefficient_and_archDerivAt_comm
    (D : Set (AdelicGL2 (𝓞 ℚ) ℚ))
    (U : Ideal (𝓞 ℚ) → Subgroup (AdelicGL2 (𝓞 ℚ) ℚ))
    (gen : HeightOneSpectrum (𝓞 ℚ) → AdelicGL2 (𝓞 ℚ) ℚ)
    (ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ) (hψ : Continuous ψ)
    (w : InfinitePlace ℚ) (hw : w.IsReal)
    (φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ) (hsm : IsArchSmoothAt hw φ) (hKf : IsKfSmooth ℚ φ) (α : ℚ) :
    IsArchSmoothAt hw (whittakerCoefficient ℚ (productionPinsOf ℚ D U gen (adelicBox ℚ)) ψ φ α) ∧
      (∀ d : ArchDir,
        archDerivAt hw d (whittakerCoefficient ℚ (productionPinsOf ℚ D U gen (adelicBox ℚ)) ψ φ α)
          = whittakerCoefficient ℚ (productionPinsOf ℚ D U gen (adelicBox ℚ)) ψ (archDerivAt hw d φ) α) ∧
      archCasimirAt hw (whittakerCoefficient ℚ (productionPinsOf ℚ D U gen (adelicBox ℚ)) ψ φ α)
        = whittakerCoefficient ℚ (productionPinsOf ℚ D U gen (adelicBox ℚ)) ψ (archCasimirAt hw φ) α := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_isArchSmoothAt_whittakerCoefficient_and_archDerivAt_comm.solution
