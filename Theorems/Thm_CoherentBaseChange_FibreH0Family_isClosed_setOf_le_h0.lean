module
public import Definitions.Def_AlgebraicGeometry_CoherentBaseChangeFamily
public import P2M.Util
public import P2M.Sol.S_CoherentBaseChange_FibreH0Family_isClosed_setOf_le_h0
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open AlgebraicGeometry CoherentBaseChange

theorem CoherentBaseChange.FibreH0Family.isClosed_setOf_le_h0 {T : Scheme.{u}}
    (F : FibreH0Family T) (n : ℕ) :
    IsClosed {t : T | n ≤ F.h0 t} := by p2m_exact_reverting @_root_.P2MW.S_CoherentBaseChange_FibreH0Family_isClosed_setOf_le_h0.solution
