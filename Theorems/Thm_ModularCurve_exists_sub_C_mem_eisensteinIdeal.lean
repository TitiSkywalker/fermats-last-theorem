module
public import Definitions.Def_HeckeGalois_EichlerShimura
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_sub_C_mem_eisensteinIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.exists_sub_C_mem_eisensteinIdeal (N : ℕ) (t : HeckeAlg) : ∃ n : ℤ, t - MvPolynomial.C n ∈ eisensteinIdeal N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_sub_C_mem_eisensteinIdeal.solution
