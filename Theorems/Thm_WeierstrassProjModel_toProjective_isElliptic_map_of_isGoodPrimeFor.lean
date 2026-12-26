module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_GaloisRep_Flat
public import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Basic
public import P2M.Util
public import P2M.Sol.S_WeierstrassProjModel_toProjective_isElliptic_map_of_isGoodPrimeFor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve GaloisRep

theorem WeierstrassProjModel.toProjective_isElliptic_map_of_isGoodPrimeFor
    (W : WeierstrassCurve ℤ) (p : ℕ) [Fact p.Prime] (hgood : W.IsGoodPrimeFor p) :
    (W.map (algebraMap ℤ (ratLocalizedAt p))).toProjective.IsElliptic := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassProjModel_toProjective_isElliptic_map_of_isGoodPrimeFor.solution
