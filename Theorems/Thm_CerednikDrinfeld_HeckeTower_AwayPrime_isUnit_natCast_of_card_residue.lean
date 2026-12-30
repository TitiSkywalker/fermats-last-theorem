module
public import Definitions.Def_CerednikDrinfeld_HeckeTower
public import Mathlib.RingTheory.Norm.Basic
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_HeckeTower_AwayPrime_isUnit_natCast_of_card_residue
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld

theorem CerednikDrinfeld.HeckeTower.AwayPrime.isUnit_natCast_of_card_residue
    {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = q)
    (ℓ : HeckeTower.AwayPrime q q') :
    IsUnit (((ℓ.1 : ℕ) : ℕ) : 𝒪) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_HeckeTower_AwayPrime_isUnit_natCast_of_card_residue.solution
