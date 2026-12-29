module
public import Mathlib
public import Definitions.Def_MvPolynomial_CrossingQuotient
public import P2M.Util
public import P2M.Sol.S_MvPolynomial_CrossingQuotient_isRegularRing_of_irreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MvPolynomial MvPolynomial.CrossingQuotient

theorem MvPolynomial.CrossingQuotient.isRegularRing_of_irreducible
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {ϖ : R} (hϖ : Irreducible ϖ) :
    IsRegularRing (CrossingQuotient R ϖ) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_CrossingQuotient_isRegularRing_of_irreducible.solution
