module
public import Definitions.Def_AutomorphicForm_WhittakerModelMultiplicityOne
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Definitions.Def_NumberField_StandardGlobalAddCharRat
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_WhittakerModel_localSpaceAt_comp_mul_right_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm

theorem AutomorphicForm.WhittakerModel.localSpaceAt_comp_mul_right_mem
    (pins : CarrierPins ℚ) (ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ)
    (p : HeightOneSpectrum (𝓞 ℚ))
    (φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ) :
    ∀ W ∈ AutomorphicForm.WhittakerModel.localSpaceAt ℚ pins ψ p φ,
      ∀ h : GL (Fin 2) (p.adicCompletion ℚ), (fun g => W (g * h)) ∈ AutomorphicForm.WhittakerModel.localSpaceAt ℚ pins ψ p φ := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_WhittakerModel_localSpaceAt_comp_mul_right_mem.solution
