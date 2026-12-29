module
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archDualCutSubmodule
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField AutomorphicForm AutomorphicForm.CuspidalConstituent
open scoped BigOperators

theorem AutomorphicForm.finiteDimensional_span_rightTranslate_of_mem_archDualCutSubmodule
    (F : Type) [Field F] [NumberField F] (tys : ArchTypeFamily F)
    {f : AdelicGL2 (𝓞 F) F → ℂ} (hf : f ∈ archDualCutSubmodule F tys) :
    FiniteDimensional ℂ (Submodule.span ℂ
          {ψ : AdelicGL2 (𝓞 F) F → ℂ | ∃ k ∈ (⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range), ψ = rightTranslate F k f}) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archDualCutSubmodule.solution
