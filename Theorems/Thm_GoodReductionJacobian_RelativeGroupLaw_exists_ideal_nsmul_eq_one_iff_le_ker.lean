module
public import Definitions.Def_AlgebraicGeometry_FramedPolarisedAbelianScheme
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackLocalSection
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_RelativeGroupLaw_exists_ideal_nsmul_eq_one_iff_le_ker
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

attribute [local instance] MvPolynomial.gradedAlgebra

theorem GoodReductionJacobian.RelativeGroupLaw.exists_ideal_nsmul_eq_one_iff_le_ker
    {S : Type} [CommRing S] {A : Scheme} {f : A ⟶ Spec (CommRingCat.of S)}
    (L : RelativeGroupLaw S f) (hA : AbelianSchemePropertyBundle S f) (n : ℕ)
    (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) f) :
    ∃ I : Ideal S, ∀ (S' : Type) [CommRing S'] (φ : S →+* S'),
      L.nsmul (Spec.map (CommRingCat.ofHom φ)) n
          (schemeHomOverComp (Spec.map (CommRingCat.ofHom φ)) (Category.comp_id _) P) =
        L.one (Spec.map (CommRingCat.ofHom φ)) ↔ I ≤ RingHom.ker φ := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_ideal_nsmul_eq_one_iff_le_ker.solution
