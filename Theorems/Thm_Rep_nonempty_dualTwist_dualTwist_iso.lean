module
public import Mathlib
public import Definitions.Def_DualSelmer_ExtConditions
public import Definitions.Def_ExtCitation_KummerBridge
public import P2M.Util
public import P2M.Sol.S_Rep_nonempty_dualTwist_dualTwist_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory Module groupCohomology ExtCitation
theorem Rep.nonempty_dualTwist_dualTwist_iso
    {p : ℕ} [Fact p.Prime] {Γ : Type} [Group Γ] (χ : Γ →* (ZMod p)ˣ)
    (M : Rep (ZMod p) Γ) [FiniteDimensional (ZMod p) M] :
    Nonempty ((M.dualTwist χ).dualTwist χ ≅ M) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_dualTwist_dualTwist_iso.solution
