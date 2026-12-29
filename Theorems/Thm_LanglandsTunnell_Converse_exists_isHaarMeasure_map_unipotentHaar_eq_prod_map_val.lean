module
public import Definitions.Def_AutomorphicForm_UnipotentQuotient
public import Definitions.Def_LanglandsTunnell_DeltaLift
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_exists_isHaarMeasure_map_unipotentHaar_eq_prod_map_val
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] M4aHerbrand.Bridge.sigmaCompactSpace_finiteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_adeleRing M4aHerbrand.Bridge.sigmaCompactSpace_infiniteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_completion M4aHerbrand.Bridge.instT2SpaceAdeleRing

set_option autoImplicit false

open NumberField AutomorphicForm MeasureTheory

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem LanglandsTunnell.Converse.exists_isHaarMeasure_map_unipotentHaar_eq_prod_map_val :
    letI : MeasurableSpace (GL (Fin 2) ℝ) := borel (GL (Fin 2) ℝ)
    ∃ (μNArch : Measure RSCarrier.realUnipotent) (μNFin : Measure RSCarrier.finUnipotent),
      μNArch.IsHaarMeasure ∧ μNFin.IsHaarMeasure ∧
        Measure.map
            (fun n : adelicUnipotent ℚ => (LanglandsTunnell.ratArchGL2 n, RSCarrier.finFactor n))
            (unipotentHaar ℚ) =
          (Measure.map Subtype.val μNArch).prod (Measure.map Subtype.val μNFin) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_exists_isHaarMeasure_map_unipotentHaar_eq_prod_map_val.solution
