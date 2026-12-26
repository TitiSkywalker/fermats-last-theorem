module
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_NumberField_AdelicFourier
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_NumberField_AdelicBox
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_unipotentAverage_globalPoints_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar MeasureTheory
open AutomorphicForm IsDedekindDomain NumberField.TateGlobal

theorem AutomorphicForm.unipotentAverage_globalPoints_mul
    (F : Type) [Field F] [NumberField F]
    (G : AdelicGL2 (𝓞 F) F → ℂ)
    (hleft : ∀ (γ : Matrix.GeneralLinearGroup (Fin 2) F) (g : AdelicGL2 (𝓞 F) F),
      G (globalPoints (𝓞 F) F γ * g) = G g)
    (B : AdeleRing (𝓞 F) F → ℂ)
    (Φ : AdelicGL2 (𝓞 F) F → ℂ)
    (hΦ : ∀ h : AdelicGL2 (𝓞 F) F, Φ h = (letI := adeleBorel (𝓞 F) F
        ∫ x, B x * G (h * unipotentGL2 x) ∂(adelicAddHaar (𝓞 F) F)))
    (γ : Matrix.GeneralLinearGroup (Fin 2) F) (h : AdelicGL2 (𝓞 F) F) :
    Φ (globalPoints (𝓞 F) F γ * h) = Φ h := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_unipotentAverage_globalPoints_mul.solution
