module

public import Mathlib
public import P2M.Sol.S_Algebra_Etale_exists_finite_etale_faithfullyFlat_tensorProduct_algEquiv_pi_of_rankAtStalk_eq
public import P2M.Sol.S_Algebra_finite_and_free_baseChange_of_weilRestriction_points_equiv_of_algEquiv_pi
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_finite_and_flat_of_weilRestriction_points_equiv

set_option autoImplicit false

open scoped TensorProduct

universe u

theorem solution
    (A : Type u) [CommRing A] (B : Type u) [CommRing B] [Algebra A B] [Module.Finite A B] [Module.Free A B]
    [Algebra.Etale A B]
    (H : Type u) [CommRing H] [Algebra B H] [Module.Finite B H] [Module.Free B H]
    (W : Type u) [CommRing W] [Algebra A W]
    (e : ∀ (T : Type u) [CommRing T] [Algebra A T], (W →ₐ[A] T) ≃ (H →ₐ[B] (B ⊗[A] T)))
    (he_nat : ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (u : T →ₐ[A] T')
      (f : W →ₐ[A] T), e T' (u.comp f) = (Algebra.TensorProduct.map (AlgHom.id B B) u).comp (e T f)) :
    Module.Finite A W ∧ Module.Flat A W := by

  have hrk : ∀ p : PrimeSpectrum A, Module.rankAtStalk (R := A) B p = Module.finrank A B := by
    intro p
    simp
  obtain ⟨A', _, _, hfin', het', hff', ⟨φ⟩⟩ :=
    Algebra.Etale.exists_finite_etale_faithfullyFlat_tensorProduct_algEquiv_pi_of_rankAtStalk_eq A B
      (Module.finrank A B) hrk

  obtain ⟨hfinW, hfreeW⟩ :=
    Algebra.finite_and_free_baseChange_of_weilRestriction_points_equiv_of_algEquiv_pi A B H W e he_nat A'
      (Module.finrank A B) φ
  haveI := hfinW; haveI := hfreeW
  haveI : Module.Flat A' (A' ⊗[A] W) := inferInstance

  exact ⟨Module.Finite.of_finite_tensorProduct_of_faithfullyFlat A', Module.Flat.of_flat_tensorProduct A W A'⟩

end S_Algebra_finite_and_flat_of_weilRestriction_points_equiv
end P2MW
end

-- merged from Theorems/Thm_Algebra_finite_and_flat_of_weilRestriction_points_equiv.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct

universe u

theorem Algebra.finite_and_flat_of_weilRestriction_points_equiv
    (A : Type u) [CommRing A] (B : Type u) [CommRing B] [Algebra A B] [Module.Finite A B] [Module.Free A B]
    [Algebra.Etale A B]
    (H : Type u) [CommRing H] [Algebra B H] [Module.Finite B H] [Module.Free B H]
    (W : Type u) [CommRing W] [Algebra A W]
    (e : ∀ (T : Type u) [CommRing T] [Algebra A T], (W →ₐ[A] T) ≃ (H →ₐ[B] (B ⊗[A] T)))
    (he_nat : ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (u : T →ₐ[A] T')
      (f : W →ₐ[A] T), e T' (u.comp f) = (Algebra.TensorProduct.map (AlgHom.id B B) u).comp (e T f)) :
    Module.Finite A W ∧ Module.Flat A W := by p2m_exact_reverting @_root_.P2MW.S_Algebra_finite_and_flat_of_weilRestriction_points_equiv.solution

end
