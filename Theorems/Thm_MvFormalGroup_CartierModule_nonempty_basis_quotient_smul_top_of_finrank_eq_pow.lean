module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import P2M.Util
public import P2M.Sol.S_MvFormalGroup_CartierModule_nonempty_basis_quotient_smul_top_of_finrank_eq_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instTopologicallyFGOfFiniteType
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

universe u

theorem MvFormalGroup.CartierModule.nonempty_basis_quotient_smul_top_of_finrank_eq_pow
    (p : ℕ) [Fact p.Prime] {k : Type u} [Field k] [CharP k p] [PerfectRing k p] {d : ℕ}
    (Φ : MvFormalGroup d k) [Φ.IsComm] (h : ℕ)
    (hdeg : Module.finrank k
      (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range (Φ.nthSeries p))) = p ^ h) :
    Nonempty (Module.Basis (Fin h) (WittVector p k ⧸ Ideal.span {(p : WittVector p k)})
      (MvFormalGroup.CartierModule p Φ ⧸
        (Ideal.span {(p : WittVector p k)} • ⊤ :
          Submodule (WittVector p k) (MvFormalGroup.CartierModule p Φ)))) := by p2m_exact_reverting @_root_.P2MW.S_MvFormalGroup_CartierModule_nonempty_basis_quotient_smul_top_of_finrank_eq_pow.solution
