module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_fin_eq_of_isClosedImmersion_of_finite_pullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {X Y Z : Scheme.{u}} (i₁ : Y ⟶ X) (i₂ : Z ⟶ X) [IsClosedImmersion i₂]
    [Finite ↥(pullback i₁ i₂)] :
    ∃ (n : ℕ) (y : Fin n → Y) (z : Fin n → Z), Function.Injective y ∧
      (∀ r, i₁.base (y r) = i₂.base (z r)) ∧
      ∀ (P : Y) (Q : Z), i₁.base P = i₂.base Q → ∃ r, P = y r ∧ Q = z r := by
  classical
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ↥(pullback i₁ i₂)
  refine ⟨n, fun r => (pullback.fst i₁ i₂).base (e.symm r), fun r => (pullback.snd i₁ i₂).base (e.symm r), ?_, ?_, ?_⟩
  · intro r s hrs
    have hinj := (pullback.fst i₁ i₂).isClosedEmbedding.injective
    exact e.symm.injective (hinj hrs)
  · intro r
    have h := congrArg (fun φ => φ.base (e.symm r)) (pullback.condition (f := i₁) (g := i₂))
    exact h
  · intro P Q hPQ
    obtain ⟨t, ht1, ht2⟩ := AlgebraicGeometry.Scheme.Pullback.exists_preimage_pullback (f := i₁) (g := i₂) P Q hPQ
    refine ⟨e t, ?_, ?_⟩
    · simp only [Equiv.symm_apply_apply]; exact ht1.symm
    · simp only [Equiv.symm_apply_apply]; exact ht2.symm

end S_AlgebraicGeometry_exists_fin_eq_of_isClosedImmersion_of_finite_pullback
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_exists_fin_eq_of_isClosedImmersion_of_finite_pullback.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_fin_eq_of_isClosedImmersion_of_finite_pullback
    {X Y Z : Scheme.{u}} (i₁ : Y ⟶ X) (i₂ : Z ⟶ X) [IsClosedImmersion i₂]
    [Finite ↥(pullback i₁ i₂)] :
    ∃ (n : ℕ) (y : Fin n → Y) (z : Fin n → Z), Function.Injective y ∧
      (∀ r, i₁.base (y r) = i₂.base (z r)) ∧
      ∀ (P : Y) (Q : Z), i₁.base P = i₂.base Q → ∃ r, P = y r ∧ Q = z r := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_fin_eq_of_isClosedImmersion_of_finite_pullback.solution

end
