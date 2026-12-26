module
public import Definitions.Def_IharaGamma0Fin
public import P2M.Util
public import P2M.Sol.S_Ihara_gamma0Fin_hom_factor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ihara.gamma0Fin_hom_factor {N M : ℕ} [NeZero M] (hNM : N ∣ M) {A : Type*} [AddCommGroup A]
    (h2 : ∀ a : A, a + a = 0 → a = 0) (h3 : ∀ a : A, a + a + a = 0 → a = 0)
    (Φ : Ihara.Gamma0Fin N M →* Multiplicative A) :
    ∃ χ : (ZMod N)ˣ →* Multiplicative A, Φ = χ.comp (Ihara.gamma0FinUnitsChar N M hNM) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_gamma0Fin_hom_factor.solution
