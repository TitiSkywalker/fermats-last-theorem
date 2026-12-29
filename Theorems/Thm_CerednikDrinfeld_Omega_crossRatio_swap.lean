module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Omega_crossRatio_swap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

theorem CerednikDrinfeld.Omega.crossRatio_swap
    {K : Type*} [Field K] (z z₀ x y : K) :
    crossRatio z z₀ x y = crossRatio x y z z₀ := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Omega_crossRatio_swap.solution
