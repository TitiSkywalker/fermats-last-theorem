module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import P2M.Util
public import P2M.Sol.S_MvFormalGroup_CartierModule_nonempty_basis_span_frobenius_of_finite_quotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

universe u

theorem MvFormalGroup.CartierModule.nonempty_basis_span_frobenius_of_finite_quotient
    (p : ℕ) [Fact p.Prime] {k : Type u} [Field k] [CharP k p] [PerfectRing k p] {d : ℕ}
    (Φ : MvFormalGroup d k) [Φ.IsComm]
    (hfin : Module.Finite k
      (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range (Φ.nthSeries p)))) :
    Nonempty (Module.Basis (Fin d) (WittVector p k ⧸ Ideal.span {(p : WittVector p k)})
      (Submodule.span (WittVector p k ⧸ Ideal.span {(p : WittVector p k)})
        (Set.range fun f : MvFormalGroup.CartierModule p Φ =>
          (Submodule.Quotient.mk (MvFormalGroup.CartierModule.frobenius f) :
            MvFormalGroup.CartierModule p Φ ⧸
              (Ideal.span {(p : WittVector p k)} • ⊤ :
                Submodule (WittVector p k) (MvFormalGroup.CartierModule p Φ)))))) := by p2m_exact_reverting @_root_.P2MW.S_MvFormalGroup_CartierModule_nonempty_basis_span_frobenius_of_finite_quotient.solution
