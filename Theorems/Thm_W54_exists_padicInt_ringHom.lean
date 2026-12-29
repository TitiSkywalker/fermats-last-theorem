module
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.RingTheory.AdicCompletion.RingHom
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import P2M.Util
public import P2M.Sol.S_W54_exists_padicInt_ringHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem W54.exists_padicInt_ringHom (p : ℕ) [Fact p.Prime]
    (𝒪' : Type) [CommRing 𝒪'] [IsDomain 𝒪'] [IsDiscreteValuationRing 𝒪']
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪') 𝒪']
    (hp𝒪' : (p : 𝒪') ∈ IsLocalRing.maximalIdeal 𝒪') :
    ∃ φ : ℤ_[p] →+* 𝒪', IsLocalHom φ := by p2m_exact_reverting @_root_.P2MW.S_W54_exists_padicInt_ringHom.solution
