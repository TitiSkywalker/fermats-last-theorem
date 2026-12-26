module
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_isHaarMeasure_and_isMulRightInvariant_archMeasure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory

theorem LanglandsTunnell.Converse.isHaarMeasure_and_isMulRightInvariant_archMeasure :
    letI : MeasurableSpace (GL (Fin 2) ℝ) := borel (GL (Fin 2) ℝ)
    RSCarrier.archMeasure.IsHaarMeasure ∧ RSCarrier.archMeasure.IsMulRightInvariant := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_isHaarMeasure_and_isMulRightInvariant_archMeasure.solution
