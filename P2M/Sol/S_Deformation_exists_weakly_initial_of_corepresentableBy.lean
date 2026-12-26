module
public import Mathlib
public import Definitions.Def_Deformations_LiftFunctor
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Deformation_exists_weakly_initial_of_corepresentableBy

set_option autoImplicit false
open CategoryTheory

universe u

theorem solution
    {n : Type} [Fintype n] [DecidableEq n] {G : Type u} [Group G] [TopologicalSpace G]
    {𝓞 : Type u} [CommRing 𝓞] [IsLocalRing 𝓞]
    {F : Subfunctor (Deformation.repnFunctor n G 𝓞)} {R : Deformation.ProartinianCat 𝓞}
    (e : F.toFunctor.CorepresentableBy R) :
    ∃ T : F.toFunctor.Elements, ∀ X : F.toFunctor.Elements, Nonempty (T ⟶ X) :=
  ⟨Functor.Elements.initialOfCorepresentableBy e,
    fun X => ⟨(Functor.Elements.isInitialOfCorepresentableBy e).to X⟩⟩
