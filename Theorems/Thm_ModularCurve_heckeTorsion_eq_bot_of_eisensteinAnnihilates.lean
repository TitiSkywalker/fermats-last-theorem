module
public import Definitions.Def_ModularCurve_AtPPackage
public import P2M.Util
public import P2M.Sol.S_ModularCurve_heckeTorsion_eq_bot_of_eisensteinAnnihilates
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace ModularCurve
theorem heckeTorsion_eq_bot_of_eisensteinAnnihilates
    {S : Finset Nat.Primes} {Φ : Type*} [AddCommGroup Φ] [Module HeckeAlg Φ]
    (hΦ : EisensteinAnnihilates S Φ)
    {𝔪 : Ideal HeckeAlg} (hmax : 𝔪.IsMaximal) {ℓ : Nat.Primes} (hℓ : ℓ ∉ S)
    (hne : heckeGen ℓ - MvPolynomial.C (((ℓ : ℕ) : ℤ) + 1) ∉ 𝔪) :
    heckeTorsion Φ 𝔪 = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_heckeTorsion_eq_bot_of_eisensteinAnnihilates.solution
end ModularCurve
