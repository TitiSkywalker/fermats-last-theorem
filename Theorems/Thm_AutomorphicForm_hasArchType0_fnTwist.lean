module
public import Definitions.Def_AutomorphicForm_ArchWeightChar
public import Definitions.Def_AutomorphicForm_FnTwist
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_hasArchType0_fnTwist
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField AutomorphicForm

theorem AutomorphicForm.hasArchType0_fnTwist
    (F : Type) [Field F] [NumberField F]
    (η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    (χ : ∀ w : InfinitePlace F, rowIsometrySubgroup₀ w.Completion →* ℂˣ)
    {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : HasArchType₀ F χ φ) :
    HasArchType₀ F χ (fnTwist F η φ) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_hasArchType0_fnTwist.solution
