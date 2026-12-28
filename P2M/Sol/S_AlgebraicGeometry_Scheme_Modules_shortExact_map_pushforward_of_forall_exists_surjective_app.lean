module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_Hom_mono_iff_injective
public import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_exists_app_eq_of_exact_of_app_eq_zero
public import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_shortExact_of_app_injective_of_locallySurjective_of_locallyExact
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_shortExact_map_pushforward_of_forall_exists_surjective_app

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_shortExact_map_pushforward_of_forall_exists_surjective_app.AlgebraicGeometry Opposite TopologicalSpace"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Surjective Scheme.Modules.pushforward Scheme.Modules.Hom Scheme Scheme.Modules Scheme.Modules.Hom.mono_iff_injective Scheme.Modules.exists_app_eq_of_exact_of_app_eq_zero Scheme.Modules.shortExact_of_app_injective_of_locallySurjective_of_locallyExact"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Modules.pushforward Hom Γ Modules.Hom Modules Opens Modules.Hom.mono_iff_injective Modules.exists_app_eq_of_exact_of_app_eq_zero Modules.shortExact_of_app_injective_of_locallySurjective_of_locallyExact"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pushforward presheaf Hom Hom.mono_iff_injective exists_app_eq_of_exact_of_app_eq_zero shortExact_of_app_injective_of_locallySurjective_of_locallyExact"
namespace PushSES
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

variable {X T : Scheme.{u}} (π : X ⟶ T) (S : ShortComplex X.Modules)

theorem shortExact (hS : S.ShortExact)
    (hsurj : ∀ (U : T.Opens), ∀ y ∈ U, ∃ V : T.Opens, y ∈ V ∧ V ≤ U ∧
      Function.Surjective (S.g.app (π ⁻¹ᵁ V))) :
    (S.map (Scheme.Modules.pushforward π)).ShortExact := by
  haveI := hS.mono_f
  refine Scheme.Modules.shortExact_of_app_injective_of_locallySurjective_of_locallyExact _ ?_ ?_ ?_
  · intro U
    exact (Scheme.Modules.Hom.mono_iff_injective S.f).mp hS.mono_f (π ⁻¹ᵁ U)
  · intro U s x hx
    obtain ⟨V, hxV, hVU, hV⟩ := hsurj U x hx
    obtain ⟨m, hm⟩ := hV (S.X₃.presheaf.map (homOfLE (show π ⁻¹ᵁ V ≤ π ⁻¹ᵁ U from fun _ h => hVU h)).op s)
    exact ⟨V, hVU, hxV, m, hm⟩
  · intro U m hm x hx
    obtain ⟨e, he⟩ := Scheme.Modules.exists_app_eq_of_exact_of_app_eq_zero S hS.exact (π ⁻¹ᵁ U) m hm
    refine ⟨U, le_rfl, hx, e, ?_⟩
    change S.f.app (π ⁻¹ᵁ U) e = ((Scheme.Modules.pushforward π).obj S.X₂).presheaf.map (homOfLE le_rfl).op m
    have hid : ((Scheme.Modules.pushforward π).obj S.X₂).presheaf.map (homOfLE (le_refl U)).op = 𝟙 _ := by
      rw [show (homOfLE (le_refl U)).op = 𝟙 (op U) from Subsingleton.elim _ _]
      exact CategoryTheory.Functor.map_id _ _
    rw [he, hid]
    rfl

end AlgebraicGeometry.Scheme.Modules.PushSES

theorem solution
    {X T : Scheme.{u}} (π : X ⟶ T) (S : ShortComplex X.Modules) (hS : S.ShortExact)
    (hsurj : ∀ (U : T.Opens), ∀ y ∈ U, ∃ V : T.Opens, y ∈ V ∧ V ≤ U ∧
      Function.Surjective (S.g.app (π ⁻¹ᵁ V))) :
    (S.map (Scheme.Modules.pushforward π)).ShortExact :=
  AlgebraicGeometry.Scheme.Modules.PushSES.shortExact π S hS hsurj

end S_AlgebraicGeometry_Scheme_Modules_shortExact_map_pushforward_of_forall_exists_surjective_app
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Modules_shortExact_map_pushforward_of_forall_exists_surjective_app.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite TopologicalSpace

theorem AlgebraicGeometry.Scheme.Modules.shortExact_map_pushforward_of_forall_exists_surjective_app
    {X T : Scheme.{u}} (π : X ⟶ T) (S : ShortComplex X.Modules) (hS : S.ShortExact)
    (hsurj : ∀ (U : T.Opens), ∀ y ∈ U, ∃ V : T.Opens, y ∈ V ∧ V ≤ U ∧
      Function.Surjective (S.g.app (π ⁻¹ᵁ V))) :
    (S.map (Scheme.Modules.pushforward π)).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_shortExact_map_pushforward_of_forall_exists_surjective_app.solution

end
