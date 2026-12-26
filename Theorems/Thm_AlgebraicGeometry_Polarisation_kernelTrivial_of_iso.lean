module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawTranslate
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import P2M.Sol.S_AlgebraicGeometry_Polarisation_kernelTrivial_of_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation

theorem AlgebraicGeometry.Polarisation.kernelTrivial_of_iso
    (S : Type) [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S)) (L : RelativeGroupLaw S f)
    (M M' : A.Modules) (e : M ≅ M') (h : KernelTrivial f L M) :
    KernelTrivial f L M' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Polarisation_kernelTrivial_of_iso.solution
