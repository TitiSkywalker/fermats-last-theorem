module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_FormalGroup
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_exists_map_fstHom_eq_and_snd_hasseInvariant_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup

theorem WeierstrassCurve.exists_map_fstHom_eq_and_snd_hasseInvariant_ne_zero
    (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (k : Type) [Field k] [CharP k q]
    (E₀ : WeierstrassCurve k) [E₀.IsElliptic] (hH : E₀.hasseInvariant q = 0) :
    ∃ E₁ : WeierstrassCurve (DualNumber k),
      E₁.map (TrivSqZeroExt.fstHom k k k).toRingHom = E₀ ∧
      TrivSqZeroExt.snd (E₁.hasseInvariant q) ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_map_fstHom_eq_and_snd_hasseInvariant_ne_zero.solution
