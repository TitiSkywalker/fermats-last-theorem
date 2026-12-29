module
public import Definitions.Def_AlgebraicGeometry_ThetaGroupLaw
public import Definitions.Def_AlgebraicGeometry_ThetaLevelGroup
public import P2M.Sol.S_AlgebraicGeometry_Polarisation_ThetaPt_act_add_and_act_baseScalar_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation
open scoped BigOperators

theorem AlgebraicGeometry.Polarisation.ThetaPt.act_add_and_act_baseScalar_smul
    {S : Type} [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S)) (L : RelativeGroupLaw S f) (𝓛 : A.Modules)
    {R : Type} [CommRing R] (t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)) (θ : ThetaPt f L 𝓛 t) :
    (∀ s s' : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤), θ.act (s + s') = θ.act s + θ.act s') ∧
      ∀ (r : R) (s : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤)),
        θ.act (baseScalar f t r • s) = baseScalar f t r • θ.act s := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_act_add_and_act_baseScalar_smul.solution
