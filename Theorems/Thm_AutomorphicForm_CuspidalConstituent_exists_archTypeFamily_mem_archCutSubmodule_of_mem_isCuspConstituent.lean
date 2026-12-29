module
public import Definitions.Def_AutomorphicForm_TranslateSpanOccurrence
public import Definitions.Def_LanglandsTunnell_JLConverse
public import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
public import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Mathlib.Analysis.MellinTransform
public import Definitions.Def_LanglandsTunnell_ArchBaseChange
public import Definitions.Def_LanglandsTunnell_ArchCasimirCompanion
public import Definitions.Def_AutomorphicForm_WhittakerModelLocal
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_CuspidalConstituent_exists_archTypeFamily_mem_archCutSubmodule_of_mem_isCuspConstituent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse
open NumberField.TateGlobal NumberField.AdelicLevel NumberField.AdelicBox NumberField.InfinitePlace.Completion
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering NumberField.InfinitePlace LanglandsTunnell.RealArchParam
open scoped nonZeroDivisors

theorem AutomorphicForm.CuspidalConstituent.exists_archTypeFamily_mem_archCutSubmodule_of_mem_isCuspConstituent
    (ξ : (productionPinsGeneral ℚ).Z →* ℂˣ)
    (V : Submodule ℂ (AdelicGL2 (𝓞 ℚ) ℚ → ℂ))
    (hV : CuspidalConstituent.IsCuspConstituent ℚ (productionPinsGeneral ℚ) ξ V)
    (φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ) (hφV : φ ∈ V) :
    ∃ tys : ArchTypeFamily ℚ, φ ∈ archCutSubmodule ℚ tys := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_CuspidalConstituent_exists_archTypeFamily_mem_archCutSubmodule_of_mem_isCuspConstituent.solution
