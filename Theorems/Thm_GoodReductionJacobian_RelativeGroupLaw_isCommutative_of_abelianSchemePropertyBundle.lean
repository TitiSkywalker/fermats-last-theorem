module
public import Mathlib
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Definitions.Def_JacJ1Iface
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_RelativeGroupLaw_isCommutative_of_abelianSchemePropertyBundle
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] AlgebraicGeometry.schemeFibreEndo_snd AlgebraicGeometry.schemeFibreEndo_fst RegularLocalRingQuotientAscent.dualNumberFst_apply

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry GoodReductionJacobian

theorem GoodReductionJacobian.RelativeGroupLaw.isCommutative_of_abelianSchemePropertyBundle
    {R : Type} [CommRing R] [IsDomain R] [IsLocalRing R] [IsNoetherianRing R]
    {J : Scheme.{0}} {f : J ⟶ Spec (CommRingCat.of R)}
    (hJ : AbelianSchemePropertyBundle R f) (L : RelativeGroupLaw R f) :
    L.IsCommutative := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isCommutative_of_abelianSchemePropertyBundle.solution
