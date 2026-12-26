module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ReduceHom
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_reduceHom_surjective_of_henselianLocalRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.reduceHom_surjective_of_henselianLocalRing
    {L : Type*} [Field L] [DecidableEq L] {A : ValuationSubring L} [HenselianLocalRing A]
    [DecidableEq (IsLocalRing.ResidueField A)]
    {W : WeierstrassCurve A} (hΔ : (W.map (IsLocalRing.residue A)).Δ ≠ 0) :
    Function.Surjective (WeierstrassCurve.reduceHom hΔ) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_reduceHom_surjective_of_henselianLocalRing.solution
