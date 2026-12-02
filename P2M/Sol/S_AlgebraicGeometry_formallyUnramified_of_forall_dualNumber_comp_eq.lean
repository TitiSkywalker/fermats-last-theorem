import Mathlib
import P2M.Sol.S_AlgebraicGeometry_etale_pullback_snd_of_forall_dualNumber_comp_eq
import P2M.Sol.S_AlgebraicGeometry_formallyUnramified_of_forall_etale_pullback_snd
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_formallyUnramified_of_forall_dualNumber_comp_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    (k : Type u) [Field k] [IsAlgClosed k] {X Y : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    (g : Y ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType g]
    (φ : X ⟶ Y) (hφ : φ ≫ g = f)
    (hinj : ∀ P Q : Spec (CommRingCat.of (DualNumber k)) ⟶ X,
      P ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k (DualNumber k))) →
      Q ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k (DualNumber k))) →
      P ≫ φ = Q ≫ φ → P = Q) :
    FormallyUnramified φ :=
  AlgebraicGeometry.formallyUnramified_of_forall_etale_pullback_snd k f g φ hφ
    (fun y hy => AlgebraicGeometry.etale_pullback_snd_of_forall_dualNumber_comp_eq k f g φ hφ hinj y hy)

end S_AlgebraicGeometry_formallyUnramified_of_forall_dualNumber_comp_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_formallyUnramified_of_forall_dualNumber_comp_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.formallyUnramified_of_forall_dualNumber_comp_eq
    (k : Type u) [Field k] [IsAlgClosed k] {X Y : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    (g : Y ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType g]
    (φ : X ⟶ Y) (hφ : φ ≫ g = f)
    (hinj : ∀ P Q : Spec (CommRingCat.of (DualNumber k)) ⟶ X,
      P ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k (DualNumber k))) →
      Q ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k (DualNumber k))) →
      P ≫ φ = Q ≫ φ → P = Q) :
    FormallyUnramified φ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_formallyUnramified_of_forall_dualNumber_comp_eq.solution

end
