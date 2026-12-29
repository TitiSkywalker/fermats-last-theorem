module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ResolvedModelGlueComponents
public import P2M.Util
public import P2M.Sol.S_V3Glue_ChartInput_isReduced_Y
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem V3Glue.ChartInput.isReduced_Y {X : Scheme.{0}} {N : Type} (C : V3Glue.ChartInput X N) (n : N)
    [IsReduced (C.Res n)] [IsLocallyNoetherian (C.Res n)] : IsReduced (C.Y n) := by p2m_exact_reverting @_root_.P2MW.S_V3Glue_ChartInput_isReduced_Y.solution
