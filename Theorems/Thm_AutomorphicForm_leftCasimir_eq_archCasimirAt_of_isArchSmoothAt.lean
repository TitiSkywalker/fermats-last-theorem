module
public import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Definitions.Def_AutomorphicForm_ArchDerivCasimir
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_leftCasimir_eq_archCasimirAt_of_isArchSmoothAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering IsDedekindDomain
open AutomorphicForm.CuspidalConstituent

theorem AutomorphicForm.leftCasimir_eq_archCasimirAt_of_isArchSmoothAt
    (K : Type) [Field K] [NumberField K]
    (w : InfinitePlace K) (hw : w.IsReal)
    (θ : AdelicGL2 (𝓞 K) K → ℂ) (hθ : IsArchSmoothAt hw θ) :
    let L : ArchDir → (AdelicGL2 (𝓞 K) K → ℂ) → (AdelicGL2 (𝓞 K) K → ℂ) :=
      fun d γ y => deriv (fun t : ℝ => γ (archFlowAt hw d (-t) * y)) 0
    ∀ y : AdelicGL2 (𝓞 K) K,
      -((1 / 4 : ℂ) * L .H (L .H θ) y - (1 / 2 : ℂ) * L .H θ y + L .E (L .Fm θ) y) = archCasimirAt hw θ y := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_leftCasimir_eq_archCasimirAt_of_isArchSmoothAt.solution
