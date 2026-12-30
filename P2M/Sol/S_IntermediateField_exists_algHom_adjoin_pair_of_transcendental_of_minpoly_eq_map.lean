module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
set_option autoImplicit false

p2m_open "Polynomial IntermediateField P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.IntermediateField"

namespace MinpolyOfConjugates

end MinpolyOfConjugates

namespace IntermediateField p2m_export "IntermediateField" "toAlgebra val AdjoinSimple.gen algHomAdjoinIntegralEquiv_symm_apply_gen ext algHomAdjoinIntegralEquiv equivOfEq adjoin.finrank adjoin adjoin_simple_adjoin_simple map_map restrictScalars mem_adjoin_simple_self subset_adjoin map" end IntermediateField
theorem solution
    {L F A : Type*} [Field L] [Field F] [Field A] [Algebra L F] [Algebra L A]
    (x y : F) (hx : Transcendental L x) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hmin : minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩))
    (c z : A) (hc : Transcendental L c)
    (hz : (P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c)).IsRoot z) :
    ∃ ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A,
      ψ ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ = c ∧
      ψ ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ = z := by
  set K := IntermediateField.adjoin L ({x} : Set F) with hK
  set xK : K := ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩

  let φ₀ : K →ₐ[L] A :=
    ((IntermediateField.adjoin L ({c} : Set A)).val.comp (RatFunc.algEquivOfTranscendental c hc).toAlgHom).comp
      (RatFunc.algEquivOfTranscendental x hx).symm.toAlgHom
  have hφ₀x : φ₀ xK = c := by
    have h1 : (RatFunc.algEquivOfTranscendental x hx).symm xK = RatFunc.X :=
      RatFunc.algEquivOfTranscendental_symm_gen x hx
    show (IntermediateField.adjoin L ({c} : Set A)).val ((RatFunc.algEquivOfTranscendental c hc)
      ((RatFunc.algEquivOfTranscendental x hx).symm xK)) = c
    rw [h1]
    exact RatFunc.algEquivOfTranscendental_X c hc
  letI : Algebra K A := φ₀.toRingHom.toAlgebra
  have hamap : ∀ t, algebraMap K A t = φ₀ t := fun _ => rfl
  haveI : IsScalarTower L K A := IsScalarTower.of_algebraMap_eq' (by ext t; exact (φ₀.commutes t).symm)
  have hmonicK : (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)).Monic := hP.map _
  have hint : IsIntegral K y := by
    rw [← minpoly.ne_zero_iff, hmin]; exact hmonicK.ne_zero
  have hminmap : (minpoly K y).map (algebraMap K A) = P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c) := by
    rw [hmin, Polynomial.map_map]
    congr 1
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp only [RingHom.coe_comp, Function.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
    exact hφ₀x
  have hzroots : z ∈ (minpoly K y).aroots A := by
    rw [Polynomial.mem_aroots', Polynomial.aeval_def, ← Polynomial.eval_map, hminmap]
    exact ⟨(hP.map _).ne_zero, hz⟩
  let ψ₁ : K⟮y⟯ →ₐ[K] A := (algHomAdjoinIntegralEquiv K hint).symm ⟨z, hzroots⟩
  have hψ₁ : ψ₁ (AdjoinSimple.gen K y) = z := algHomAdjoinIntegralEquiv_symm_apply_gen K hint ⟨z, hzroots⟩
  have hadj : (K⟮y⟯).restrictScalars L = IntermediateField.adjoin L ({x, y} : Set F) := by
    rw [hK, IntermediateField.adjoin_simple_adjoin_simple]
  let ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A :=
    (ψ₁.restrictScalars L).comp (IntermediateField.equivOfEq hadj).symm.toAlgHom
  refine ⟨ψ, ?_, ?_⟩
  · have hamb : ((IntermediateField.equivOfEq hadj).symm
          ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ : K⟮y⟯) =
        algebraMap K K⟮y⟯ xK := Subtype.ext rfl
    show ψ₁ ((IntermediateField.equivOfEq hadj).symm ⟨x, _⟩) = c
    rw [hamb, ψ₁.commutes, hamap, hφ₀x]
  · have hamb : ((IntermediateField.equivOfEq hadj).symm
          ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ : K⟮y⟯) =
        AdjoinSimple.gen K y := Subtype.ext rfl
    show ψ₁ ((IntermediateField.equivOfEq hadj).symm ⟨y, _⟩) = z
    rw [hamb, hψ₁]

end S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem IntermediateField.exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
    {L F A : Type*} [Field L] [Field F] [Field A] [Algebra L F] [Algebra L A]
    (x y : F) (hx : Transcendental L x) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hmin : minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩))
    (c z : A) (hc : Transcendental L c)
    (hz : (P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c)).IsRoot z) :
    ∃ ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A,
      ψ ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ = c ∧
      ψ ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ = z := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.solution

end
