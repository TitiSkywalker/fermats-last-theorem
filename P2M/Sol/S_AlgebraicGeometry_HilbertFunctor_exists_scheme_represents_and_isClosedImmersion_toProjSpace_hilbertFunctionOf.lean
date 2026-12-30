module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ProjSpace
public import Definitions.Def_AlgebraicGeometry_HilbertFunctor
public import Theorems.Thm_AlgebraicGeometry_HilbertFunctor_exists_scheme_represents_and_isClosedImmersion_toProjSpace_of_maximal_growth
public import P2M.Sol.S_AlgebraicGeometry_Scheme_exists_isClosedImmersion_represents_of_forall_exists_ideal
public import P2M.Sol.S_Module_Grassmannian_exists_chart_equiv_algHom_symmetricAlgebra_quotient
public import P2M.Sol.S_Module_Grassmannian_exists_injective_and_bijective_of_span_eq_top
public import P2M.Sol.S_Module_Grassmannian_exists_pluckerCoordinate_eq_det_and_bijective_iff_isUnit
public import P2M.Sol.S_Module_Grassmannian_exists_scheme_represents_and_isAffineOpen_chart_cover
public import P2M.Sol.S_Module_exists_ideal_forall_projective_and_rankAtStalk_eq_iff
public import Theorems.Thm_AlgebraicGeometry_HilbertFunctor_Point_I_eq_span_of_forall_finrank_piece_succ_le
public import Theorems.Thm_AlgebraicGeometry_HilbertFunctor_exists_ideal_forall_projective_piece_succ_iff
public import Theorems.Thm_AlgebraicGeometry_HilbertFunctor_exists_point_I_eq_map
public import Theorems.Thm_AlgebraicGeometry_HilbertFunctor_free_piece_of_isLocalRing_of_forall_relation_mem_span
public import Theorems.Thm_AlgebraicGeometry_ProjSpace_specMap_comp_awayInclusion_eq_of_forall_apply_ratio_mul_eq
public import Theorems.Thm_AlgebraicGeometry_Scheme_exists_isOpenImmersion_presheaf_overTotal_of_isOpen_of_chart
public import Theorems.Thm_Module_Grassmannian_existsUnique_forall_map_toAlgHom_eq_of_isLocalization_away
public import Theorems.Thm_MvPolynomial_relation_mem_span_of_forall_finrank_piece_succ_le
public import Theorems.Thm_MvPolynomial_exists_forall_finrank_piece_succ_le_eval_and_exists_eq_eval
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_HilbertFunctor_exists_scheme_represents_and_isClosedImmersion_toProjSpace_hilbertFunctionOf
attribute [-simp] CategoryTheory.Functor.OverTotal.ofFibre_fst CategoryTheory.Functor.overTotal_map_fst

set_option autoImplicit false

open MvPolynomial CategoryTheory AlgebraicGeometry AlgebraicGeometry.HilbertFunctor
open scoped TensorProduct

attribute [local instance] MvPolynomial.gradedAlgebra

theorem solution
    (n : ℕ) (P : Polynomial ℚ)
    (hP : ∃ (K : Type) (_ : Field K) (I : Ideal (MvPolynomial (Fin (n + 1)) K)),
      (∀ p ∈ I, ∀ d : ℕ, homogeneousComponent d p ∈ I) ∧
      ∃ d₁ : ℕ, ∀ d : ℕ, d₁ ≤ d → (Module.finrank K (piece I d) : ℚ) = P.eval (d : ℚ)) :
    ∃ D₀ : ℕ, ∀ m : ℕ, D₀ ≤ m →
      (∀ (A B : Type) [CommRing A] [CommRing B] (φ : A →+* B)
          (x : Point A n (hilbertFunctionOf n P m)),
          ∃ y : Point B n (hilbertFunctionOf n P m), y.I = Ideal.map (MvPolynomial.map φ) x.I) ∧
      ∃ (Hilb : Scheme.{0})
        (pt : ∀ (A : Type) [CommRing A],
          Point A n (hilbertFunctionOf n P m) ≃ (Spec (CommRingCat.of A) ⟶ Hilb)),
        (∀ (A B : Type) [CommRing A] [CommRing B] (φ : A →+* B)
            (x : Point A n (hilbertFunctionOf n P m)) (y : Point B n (hilbertFunctionOf n P m)),
            y.I = Ideal.map (MvPolynomial.map φ) x.I →
            pt B y = Spec.map (CommRingCat.ofHom φ) ≫ pt A x) ∧
        ∃ (N : ℕ) (ι : Hilb ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) ℤ)),
          IsClosedImmersion ι := by
  obtain ⟨D₀, hD⟩ := MvPolynomial.exists_forall_finrank_piece_succ_le_eval_and_exists_eq_eval n P hP
  refine ⟨D₀, fun m hm => ?_⟩

  have hlow : ∀ d, d < m → hilbertFunctionOf n P m d = Nat.choose (n + d) n := by
    intro d hd
    simp [hilbertFunctionOf, hd]
  have hcast : ∀ e, m ≤ e → (hilbertFunctionOf n P m e : ℚ) = P.eval (e : ℚ) := by
    intro e he
    obtain ⟨K, _, J, -, hJe, -⟩ := (hD e (le_trans hm he)).2
    have hnot : ¬ e < m := not_lt.mpr he
    simp only [hilbertFunctionOf, hnot, if_false]
    rw [← hJe, Int.floor_natCast, Int.toNat_natCast]
  have hcast' : ∀ e, m ≤ e → (hilbertFunctionOf n P m (e + 1) : ℚ) = P.eval ((e : ℚ) + 1) := by
    intro e he
    have := hcast (e + 1) (by omega)
    simpa [Nat.cast_succ] using this
  have h₂ : ∀ e, m ≤ e → ∀ (K : Type) [Field K] (J : Ideal (MvPolynomial (Fin (n + 1)) K)),
      (∃ s : Set (MvPolynomial (Fin (n + 1)) K), (∀ p ∈ s, p.IsHomogeneous e) ∧ J = Ideal.span s) →
      Module.finrank K (piece J e) = hilbertFunctionOf n P m e →
      Module.finrank K (piece J (e + 1)) ≤ hilbertFunctionOf n P m (e + 1) := by
    intro e he K _ J hs hJe
    have h1 := (hD e (le_trans hm he)).1 K J hs (by rw [hJe, hcast e he])
    rw [← hcast' e he] at h1
    exact_mod_cast h1
  have h₃ : ∀ e, m ≤ e → ∃ (K : Type) (_ : Field K) (J : Ideal (MvPolynomial (Fin (n + 1)) K)),
      (∃ s : Set (MvPolynomial (Fin (n + 1)) K), (∀ p ∈ s, p.IsHomogeneous e) ∧ J = Ideal.span s) ∧
      Module.finrank K (piece J e) = hilbertFunctionOf n P m e ∧
      Module.finrank K (piece J (e + 1)) = hilbertFunctionOf n P m (e + 1) := by
    intro e he
    obtain ⟨K, inst, J, hs, hJe, hJe1⟩ := (hD e (le_trans hm he)).2
    refine ⟨K, inst, J, hs, ?_, ?_⟩
    · have : (Module.finrank K (piece J e) : ℚ) = hilbertFunctionOf n P m e := by rw [hJe, hcast e he]
      exact_mod_cast this
    · have : (Module.finrank K (piece J (e + 1)) : ℚ) = hilbertFunctionOf n P m (e + 1) := by
        rw [hJe1, hcast' e he]
      exact_mod_cast this
  exact AlgebraicGeometry.HilbertFunctor.exists_scheme_represents_and_isClosedImmersion_toProjSpace_of_maximal_growth
    n m (hilbertFunctionOf n P m) hlow h₂ h₃
