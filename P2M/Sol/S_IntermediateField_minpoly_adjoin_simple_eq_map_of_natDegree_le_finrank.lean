module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
set_option autoImplicit false

p2m_open "Polynomial IntermediateField P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.IntermediateField"

namespace MinpolyOfConjugates

end MinpolyOfConjugates

namespace IntermediateField p2m_export "IntermediateField" "toAlgebra val AdjoinSimple.gen algHomAdjoinIntegralEquiv_symm_apply_gen ext algHomAdjoinIntegralEquiv equivOfEq adjoin.finrank adjoin adjoin_simple_adjoin_simple map_map restrictScalars mem_adjoin_simple_self subset_adjoin map" end IntermediateField
theorem solution
    {L F : Type*} [Field L] [Field F] [Algebra L F]
    (x y : F) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hxy : P.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom F) x) y = 0)
    (hdeg : P.natDegree ≤ Module.finrank (↥(IntermediateField.adjoin L ({x} : Set F)))
      (↥(IntermediateField.adjoin (↥(IntermediateField.adjoin L ({x} : Set F))) ({y} : Set F)))) :
    minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩) := by
  set K := IntermediateField.adjoin L ({x} : Set F)
  set xK : K := ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩
  have hmonic : (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)).Monic := hP.map _
  have hcomp : (algebraMap K F).comp (Polynomial.eval₂RingHom (Int.castRingHom K) xK) =
      Polynomial.eval₂RingHom (Int.castRingHom F) x := by
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp only [RingHom.coe_comp, Function.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
    rfl
  have haeval : Polynomial.aeval y (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)) = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_map, hcomp]
    exact hxy
  have hint : IsIntegral K y := ⟨_, hmonic, by rwa [← Polynomial.aeval_def]⟩
  symm
  refine Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) hmonic (minpoly.dvd K y haeval) ?_
  rw [hP.natDegree_map, ← IntermediateField.adjoin.finrank hint]
  exact hdeg

end S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem IntermediateField.minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
    {L F : Type*} [Field L] [Field F] [Algebra L F]
    (x y : F) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hxy : P.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom F) x) y = 0)
    (hdeg : P.natDegree ≤ Module.finrank (↥(IntermediateField.adjoin L ({x} : Set F)))
      (↥(IntermediateField.adjoin (↥(IntermediateField.adjoin L ({x} : Set F))) ({y} : Set F)))) :
    minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.solution

end
