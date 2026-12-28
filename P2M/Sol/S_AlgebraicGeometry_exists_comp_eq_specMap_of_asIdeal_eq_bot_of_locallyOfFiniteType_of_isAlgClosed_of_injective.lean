module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_exists_comp_eq_of_surjective_of_locallyOfFiniteType_of_isAlgClosed
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_comp_eq_specMap_of_asIdeal_eq_bot_of_locallyOfFiniteType_of_isAlgClosed_of_injective

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry
open CategoryTheory.Limits Topology

theorem solution
    (R : Type) [CommRing R] [IsDomain R]
    (X : Scheme.{0}) (f : X ⟶ Spec (CommRingCat.of R)) [LocallyOfFiniteType f]
    (x : X) (hx : (f.base x).asIdeal = ⊥)
    (K : Type) [Field K] [IsAlgClosed K] (φ : R →+* K) (hφ : Function.Injective φ) :
    ∃ σ : Spec (CommRingCat.of K) ⟶ X, σ ≫ f = Spec.map (CommRingCat.ofHom φ) := by
  classical
  let g := Spec.map (CommRingCat.ofHom φ)
  obtain ⟨pt⟩ := (inferInstance : Nonempty ↥(Spec (CommRingCat.of K)))
  have hpt : g.base pt = f.base x := by
    show PrimeSpectrum.comap φ pt = f.base x
    apply PrimeSpectrum.ext
    rw [hx]
    show Ideal.comap φ pt.asIdeal = ⊥
    rw [Ideal.eq_bot_of_prime pt.asIdeal, Ideal.comap_bot_of_injective φ hφ]

  obtain ⟨z, hz1, hz2⟩ :=
    Scheme.Pullback.exists_preimage_pullback (f := f) (g := g) x pt hpt.symm
  haveI : Surjective (pullback.snd f g) := ⟨fun y ↦ by
    obtain rfl : y = pt := Subsingleton.elim y pt
    exact ⟨z, hz2⟩⟩
  obtain ⟨τ, hτ⟩ :=
    AlgebraicGeometry.exists_comp_eq_of_surjective_of_locallyOfFiniteType_of_isAlgClosed
      (pullback.snd f g) (𝟙 _)
  refine ⟨τ ≫ pullback.fst f g, ?_⟩
  rw [Category.assoc, pullback.condition, ← Category.assoc, hτ, Category.id_comp]

end S_AlgebraicGeometry_exists_comp_eq_specMap_of_asIdeal_eq_bot_of_locallyOfFiniteType_of_isAlgClosed_of_injective
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_exists_comp_eq_specMap_of_asIdeal_eq_bot_of_locallyOfFiniteType_of_isAlgClosed_of_injective.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

p2m_open "CategoryTheory AlgebraicGeometry~exists_comp_eq_of_surjective_of_locallyOfFiniteType_of_isAlgClosed"

theorem AlgebraicGeometry.exists_comp_eq_specMap_of_asIdeal_eq_bot_of_locallyOfFiniteType_of_isAlgClosed_of_injective
    (R : Type) [CommRing R] [IsDomain R]
    (X : Scheme.{0}) (f : X ⟶ Spec (CommRingCat.of R)) [LocallyOfFiniteType f]
    (x : X) (hx : (f.base x).asIdeal = ⊥)
    (K : Type) [Field K] [IsAlgClosed K] (φ : R →+* K) (hφ : Function.Injective φ) :
    ∃ σ : Spec (CommRingCat.of K) ⟶ X, σ ≫ f = Spec.map (CommRingCat.ofHom φ) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_comp_eq_specMap_of_asIdeal_eq_bot_of_locallyOfFiniteType_of_isAlgClosed_of_injective.solution

end
