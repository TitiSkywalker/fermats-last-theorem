module
public import Mathlib
public import Definitions.Def_MvPolynomial_CrossingQuotient
public import P2M.Util
public import P2M.Sol.S_MvPolynomial_CrossingQuotient_ringKrullDim_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry MvPolynomial

theorem MvPolynomial.CrossingQuotient.ringKrullDim_le
    (W : Type u) [CommRing W] [IsDomain W] [IsNoetherianRing W] (n : ℕ) (hW : ringKrullDim W = n)
    (t : W) (ht : t ≠ 0) :
    ringKrullDim (CrossingQuotient W t) ≤ n + 1 := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_CrossingQuotient_ringKrullDim_le.solution
