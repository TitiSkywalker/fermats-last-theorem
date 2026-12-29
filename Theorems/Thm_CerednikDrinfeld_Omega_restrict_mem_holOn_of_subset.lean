module
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Omega_restrict_mem_holOn_of_subset
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.Omega

theorem CerednikDrinfeld.Omega.restrict_mem_holOn_of_subset
    (K : Type) [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]
    {S T : Set K} (hTS : T ⊆ S) {f : ↥S → K} (hf : f ∈ holOn K S) :
    (fun z : ↥T => f ⟨(z : K), hTS z.2⟩) ∈ holOn K T := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Omega_restrict_mem_holOn_of_subset.solution
