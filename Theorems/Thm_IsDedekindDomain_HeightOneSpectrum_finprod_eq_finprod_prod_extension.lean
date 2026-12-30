module
public import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
public import P2M.Util
public import P2M.Sol.S_IsDedekindDomain_HeightOneSpectrum_finprod_eq_finprod_prod_extension
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum

theorem IsDedekindDomain.HeightOneSpectrum.finprod_eq_finprod_prod_extension
    (E : Type) [Field E] [NumberField E] (M : Type) [Field M] [NumberField M] [Algebra E M]
    {A : Type} [CommMonoid A] (g : HeightOneSpectrum (𝓞 M) → A) (hg : (Function.mulSupport g).Finite) :
    ∏ᶠ w : HeightOneSpectrum (𝓞 M), g w =
      ∏ᶠ v : HeightOneSpectrum (𝓞 E),
        (letI := Extension.fintype (𝓞 E) E M (𝓞 M) v; ∏ w : v.Extension (𝓞 M), g w.1) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_HeightOneSpectrum_finprod_eq_finprod_prod_extension.solution
