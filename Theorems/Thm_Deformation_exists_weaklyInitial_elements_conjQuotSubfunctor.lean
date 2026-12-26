module
public import Mathlib
public import Definitions.Def_Deformations_ConjQuotSubfunctor
public import P2M.Util
public import P2M.Sol.S_Deformation_exists_weaklyInitial_elements_conjQuotSubfunctor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory IsLocalRing

universe u v
theorem Deformation.exists_weaklyInitial_elements_conjQuotSubfunctor (n : Type) [Fintype n] [DecidableEq n] {G : Type u} [Group G]
  [TopologicalSpace G] {𝓞 : Type u} [CommRing 𝓞] [IsLocalRing 𝓞]
  {F : CategoryTheory.Subfunctor (Deformation.repnFunctor n G 𝓞)} (T : F.toFunctor.Elements)
  (hT : ∀ (X : F.toFunctor.Elements), Nonempty (T ⟶ X)) :
  ∃ T', ∀ (X : (Deformation.conjQuotSubfunctor n F).toFunctor.Elements), Nonempty (T' ⟶ X) := by p2m_exact_reverting @_root_.P2MW.S_Deformation_exists_weaklyInitial_elements_conjQuotSubfunctor.solution
