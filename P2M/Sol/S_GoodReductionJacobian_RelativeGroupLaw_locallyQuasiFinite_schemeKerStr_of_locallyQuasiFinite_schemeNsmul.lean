module
public import Mathlib
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_locallyQuasiFinite_schemeKerStr_of_locallyQuasiFinite_schemeNsmul

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (G : RelativeGroupLaw R f) (n : ℕ) [LocallyQuasiFinite (G.schemeNsmul n)] :
    LocallyQuasiFinite (G.schemeKerStr n) := by
  dsimp only [GoodReductionJacobian.RelativeGroupLaw.schemeKerStr]
  infer_instance
