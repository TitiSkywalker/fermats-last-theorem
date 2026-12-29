module
public import Definitions.Def_EllipticCurve_FrobeniusEndo
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Algebra.Lie.OfAssociative
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FrobeniusEndo_galoisRepModuleEnd_eq_of_forall_eq

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point FrobeniusEndo

theorem solution {R : Type*} [CommRing R] {S : Type*} [CommRing S] {S' : Type*} [CommRing S']
    {k : Type*} [Field k] [DecidableEq k] [Algebra R S] [Algebra R S'] [Algebra R k] [Algebra S k] [Algebra S' k]
    [IsScalarTower R S k] [IsScalarTower R S' k]
    (W : WeierstrassCurve R) (σ : k ≃ₐ[S] k) (τ : k ≃ₐ[S'] k) (h : ∀ x : k, σ x = τ x) (p : ℕ) :
    galoisRepModuleEnd S W p σ = galoisRepModuleEnd S' W p τ ∧
      galoisTrace S W p σ = galoisTrace S' W p τ ∧
      LinearMap.det (galoisRepModuleEnd S W p σ) = LinearMap.det (galoisRepModuleEnd S' W p τ) := by

  have hs : ∀ P : (W⁄k).Point, σ • P = τ • P := by
    intro P
    rcases P with _ | ⟨x, y, hP⟩
    · rfl
    · rw [algEquiv_smul_def, algEquiv_smul_def, Point.map_some, Point.map_some]
      have hx : σ.toAlgHom x = τ.toAlgHom x := h x
      have hy : σ.toAlgHom y = τ.toAlgHom y := h y
      simp only [hx, hy]
  have hRep : galoisRepModuleEnd S W p σ = galoisRepModuleEnd S' W p τ := by
    apply LinearMap.ext
    intro P
    apply Subtype.ext
    exact hs P
  refine ⟨hRep, ?_, ?_⟩
  · rw [galoisTrace_def, galoisTrace_def, hRep]
  · rw [hRep]
