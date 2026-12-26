module
public import Mathlib
public import Definitions.Def_MvPolynomial_CrossingResolutionScheme
public import P2M.Util
public import P2M.Sol.S_MvPolynomial_CrossingQuotient_Resolution_isRegularLocalRing_stalk
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry MvPolynomial MvPolynomial.CrossingQuotient

theorem MvPolynomial.CrossingQuotient.Resolution.isRegularLocalRing_stalk
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {ϖ : R} (hϖ : Irreducible ϖ) (e : ℕ) (x : Resolution ϖ e) :
    IsRegularLocalRing ((Resolution ϖ e).presheaf.stalk x) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_CrossingQuotient_Resolution_isRegularLocalRing_stalk.solution
