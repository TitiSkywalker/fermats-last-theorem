module
public import Definitions.Def_HeckeGalois_EichlerShimura
public import Definitions.Def_ModularCurve_HeckeProj
public import P2M.Sol.S_ModularCurve_heckeProj_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.heckeProj_surjective (p : ℕ) [NeZero p] : Function.Surjective (heckeProj p) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_heckeProj_surjective.solution
