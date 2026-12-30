module
public import Definitions.Def_LanglandsTunnell_ExplicitLift
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Algebra.Group.Submonoid.Membership
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_ExplicitLift_map_red_injOn_closure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LanglandsTunnell.ExplicitLift.map_red_injOn_closure :
    Set.InjOn (fun M : Matrix (Fin 2) (Fin 2) (ℤ√(-2)) => M.map FLT.ExplicitLift.red)
      (Submonoid.closure
        ({FLT.ExplicitLift.Slift, FLT.ExplicitLift.Tlift} : Set (Matrix (Fin 2) (Fin 2) (ℤ√(-2))))) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_ExplicitLift_map_red_injOn_closure.solution
