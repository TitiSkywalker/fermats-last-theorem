module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
public import P2M.Util
public import P2M.Sol.S_WeierstrassProjModel_negMor_over
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory AlgebraicGeometry NeronModelInfra WeierstrassProjModel

theorem WeierstrassProjModel.negMor_over {R : Type*} [CommRing R]
    (W : WeierstrassCurve R) :
    kw_lrAddNegDiag_negMor W ≫ projModelStrCR W.toProjective
      = projModelStrCR W.toProjective := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassProjModel_negMor_over.solution
