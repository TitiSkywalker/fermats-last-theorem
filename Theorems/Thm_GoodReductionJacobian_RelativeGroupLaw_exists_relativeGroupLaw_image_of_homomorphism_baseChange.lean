module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_RelativeGroupLaw_exists_relativeGroupLaw_image_of_homomorphism_baseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem GoodReductionJacobian.RelativeGroupLaw.exists_relativeGroupLaw_image_of_homomorphism_baseChange
    {R R' : Type u} [CommRing R] [CommRing R']
    (ι : Spec (CommRingCat.of R') ⟶ Spec (CommRingCat.of R)) [Mono ι] [Flat ι] [QuasiCompact ι]
    [IsSchemeTheoreticallyDominant ι]
    {J : Scheme.{u}} {f : J ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    {X : Scheme.{u}} {g : X ⟶ Spec (CommRingCat.of R')} [Flat g] (LX : RelativeGroupLaw R' g)
    (σ : SchemeHomOver g (pullback.snd f ι))
    [QuasiCompact (σ.1 ≫ pullback.fst f ι)] [Flat ((σ.1 ≫ pullback.fst f ι).imageι ≫ f)]
    (hσ : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R')) (x y : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp (LX.mul t x y) σ =
        (L.baseChange ι).mul t (NeronModelInfra.schemeHomOverComp x σ) (NeronModelInfra.schemeHomOverComp y σ)) :
    ∃ LB : RelativeGroupLaw R ((σ.1 ≫ pullback.fst f ι).imageι ≫ f),
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t ((σ.1 ≫ pullback.fst f ι).imageι ≫ f)),
        NeronModelInfra.schemeHomOverComp (LB.mul t x y)
            (⟨(σ.1 ≫ pullback.fst f ι).imageι, rfl⟩ : SchemeHomOver ((σ.1 ≫ pullback.fst f ι).imageι ≫ f) f) =
          L.mul t (NeronModelInfra.schemeHomOverComp x ⟨(σ.1 ≫ pullback.fst f ι).imageι, rfl⟩)
            (NeronModelInfra.schemeHomOverComp y ⟨(σ.1 ≫ pullback.fst f ι).imageι, rfl⟩)) ∧
      ((∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f), L.mul t x y = L.mul t y x) →
        ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t ((σ.1 ≫ pullback.fst f ι).imageι ≫ f)),
          LB.mul t x y = LB.mul t y x) := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_relativeGroupLaw_image_of_homomorphism_baseChange.solution
