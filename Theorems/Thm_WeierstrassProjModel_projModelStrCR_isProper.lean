module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Mathlib.AlgebraicGeometry.Morphisms.Proper
public import P2M.Util
public import P2M.Sol.S_WeierstrassProjModel_projModelStrCR_isProper
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassProjModel.projModelStrCR_isProper {R : Type*} [CommRing R]
    (V : WeierstrassCurve.Projective R) :
    AlgebraicGeometry.IsProper (WeierstrassProjModel.projModelStrCR V) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassProjModel_projModelStrCR_isProper.solution
