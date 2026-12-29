module
public import Definitions.Def_FrobeniusDensity_DegOneAsymptotic
public import Mathlib.RingTheory.DedekindDomain.Factorization
public import Mathlib.Data.ZMod.QuotientRing
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_exists_finset_forall_inertia_eq_bot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField Ideal FrobeniusDensity
theorem LanglandsTunnell.exists_finset_forall_inertia_eq_bot
    (L : Type*) [Field L] [NumberField L] :
    ∃ B : Finset ℕ, ∀ ⦃ℓ : ℕ⦄, ℓ.Prime → ℓ ∉ B →
      ∀ (Q : Ideal (𝓞 L)) (_ : Q.IsPrime) (_ : Q.LiesOver (ratPrimeIdeal ℓ)),
        Q.inertia (L ≃ₐ[ℚ] L) = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_exists_finset_forall_inertia_eq_bot.solution
