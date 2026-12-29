module
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_nuThree_mul_of_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.nuThree_mul_of_coprime {M N : ℕ} (h : Nat.Coprime M N) : nuThree (M * N) = nuThree M * nuThree N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_nuThree_mul_of_coprime.solution
