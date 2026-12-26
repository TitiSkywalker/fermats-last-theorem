module
public import Definitions.Def_HeckeGalois_EichlerShimura
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eigenIdeal_isMaximal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.eigenIdeal_isMaximal {k : Type*} [Field k] [Finite k] (a : Nat.Primes → k) : (ModularCurve.eigenIdeal a).IsMaximal := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eigenIdeal_isMaximal.solution
