module
public import Mathlib
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_RelativeGroupLaw_isCommutative_of_isCommutative_genericFibre
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

theorem GoodReductionJacobian.RelativeGroupLaw.isCommutative_of_isCommutative_genericFibre
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {B : Scheme.{u}} {g : B ⟶ Spec (CommRingCat.of R)} [IsSeparated g] [Flat g]
    (LB : RelativeGroupLaw R g) (h : (LB.genericFibre K).IsCommutative) :
    LB.IsCommutative := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isCommutative_of_isCommutative_genericFibre.solution
