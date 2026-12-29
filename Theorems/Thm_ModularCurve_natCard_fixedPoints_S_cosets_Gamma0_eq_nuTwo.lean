module
public import Mathlib
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_natCard_fixedPoints_S_cosets_Gamma0_eq_nuTwo
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem ModularCurve.natCard_fixedPoints_S_cosets_Gamma0_eq_nuTwo (N : ℕ) [NeZero N] :
    Nat.card {x : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N // ModularGroup.S • x = x} =
      ModularCurve.nuTwo N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_natCard_fixedPoints_S_cosets_Gamma0_eq_nuTwo.solution
