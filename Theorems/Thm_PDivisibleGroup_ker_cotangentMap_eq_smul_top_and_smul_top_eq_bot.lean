module
public import Mathlib
public import Definitions.Def_PDivisibleGroup_Dimension
public import P2M.Util
public import P2M.Sol.S_PDivisibleGroup_ker_cotangentMap_eq_smul_top_and_smul_top_eq_bot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PDivisibleGroup.ker_cotangentMap_eq_smul_top_and_smul_top_eq_bot
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h) (v : ℕ) :
    LinearMap.ker (G.cotangentMap v) = Ideal.span {(p : R) ^ v} • ⊤ ∧
      Ideal.span {(p : R) ^ v} • (⊤ : Submodule R (G.Cotangent v)) = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_PDivisibleGroup_ker_cotangentMap_eq_smul_top_and_smul_top_eq_bot.solution
