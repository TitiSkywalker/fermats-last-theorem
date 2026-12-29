module
public import Definitions.Def_AutomorphicForm_TranslateSpanOccurrence
public import Definitions.Def_AutomorphicForm_ArchDerivCasimir
public import Definitions.Def_LanglandsTunnell_JLConverse
public import Definitions.Def_LanglandsTunnell_ArchCasimirCompanion
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_ArchDatumR_W_eq_zero_of_det_neg_of_discrete_of_archWeightChar_of_isCasimirEigen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.AdelicBox AutomorphicForm AutomorphicForm.WindowedSiegel
  AutomorphicForm.SiegelCovering NumberField.InfinitePlace NumberField.InfinitePlace.Completion
open LanglandsTunnell LanglandsTunnell.RealArchParam
open LanglandsTunnell.Converse

theorem LanglandsTunnell.Converse.ArchDatumR.W_eq_zero_of_det_neg_of_discrete_of_archWeightChar_of_isCasimirEigen
    (u₀ : ℂ) (m : ℕ) (hm : 1 ≤ m) (D : ArchDatumR (RealArchParam.discrete u₀ m hm)) (k : ℤ)
    (hk : (m : ℤ) + 1 ≤ k)
    (hDW : ∀ (r : rowIsometrySubgroup₀ ℝ) (x : GL (Fin 2) ℝ),
      D.W ((x * (r : GL (Fin 2) ℝ) : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
        (archWeightCharℝ k r : ℂ) * D.W (x : Matrix (Fin 2) (Fin 2) ℝ))
    (hDE : ArchCasimir.IsCasimirEigen D)
    (x : Matrix (Fin 2) (Fin 2) ℝ) (hx : x.det < 0) :
    D.W x = 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_ArchDatumR_W_eq_zero_of_det_neg_of_discrete_of_archWeightChar_of_isCasimirEigen.solution
