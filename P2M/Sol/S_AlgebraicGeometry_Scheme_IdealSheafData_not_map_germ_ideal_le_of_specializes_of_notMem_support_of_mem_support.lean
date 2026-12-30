module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_ideal_eq_and_ext_and_support_dichotomy
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_not_map_germ_ideal_le_of_specializes_of_notMem_support_of_mem_support

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing

universe u

theorem solution
    {X : Scheme.{u}} (I J : X.IdealSheafData) (U : X.affineOpens) (x ξ : ↥X) (hx : x ∈ (U : X.Opens)) (hξx : ξ ⤳ x)
    (hξI : ξ ∉ (I.support : Set ↥X)) (hξJ : ξ ∈ (J.support : Set ↥X)) :
    ¬ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom ≤ (J.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom := by
  intro hle
  have hξU : ξ ∈ (U : X.Opens) := hξx.mem_open U.1.isOpen hx
  obtain ⟨-, -, hdich⟩ := AlgebraicGeometry.Scheme.IdealSheafData.map_germ_ideal_eq_and_ext_and_support_dichotomy (X := X)
  obtain ⟨hIξ, -⟩ := hdich I U ξ hξU
  obtain ⟨-, hJξ⟩ := hdich J U ξ hξU

  have hgerm : (X.presheaf.germ (U : X.Opens) ξ hξU).hom =
      (X.presheaf.stalkSpecializes hξx).hom.comp (X.presheaf.germ (U : X.Opens) x hx).hom := by
    rw [← CommRingCat.hom_comp, TopCat.Presheaf.germ_stalkSpecializes]
  have hle' : (I.ideal U).map (X.presheaf.germ (U : X.Opens) ξ hξU).hom ≤
      (J.ideal U).map (X.presheaf.germ (U : X.Opens) ξ hξU).hom := by
    rw [hgerm, ← Ideal.map_map, ← Ideal.map_map]
    exact Ideal.map_mono hle
  rw [hIξ hξI] at hle'
  have := (hJξ hξJ).trans' hle'
  exact (IsLocalRing.maximalIdeal.isMaximal _).ne_top (top_le_iff.mp this)

end S_AlgebraicGeometry_Scheme_IdealSheafData_not_map_germ_ideal_le_of_specializes_of_notMem_support_of_mem_support
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_not_map_germ_ideal_le_of_specializes_of_notMem_support_of_mem_support.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing

universe u

theorem AlgebraicGeometry.Scheme.IdealSheafData.not_map_germ_ideal_le_of_specializes_of_notMem_support_of_mem_support
    {X : Scheme.{u}} (I J : X.IdealSheafData) (U : X.affineOpens) (x ξ : ↥X) (hx : x ∈ (U : X.Opens)) (hξx : ξ ⤳ x)
    (hξI : ξ ∉ (I.support : Set ↥X)) (hξJ : ξ ∈ (J.support : Set ↥X)) :
    ¬ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom ≤ (J.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_not_map_germ_ideal_le_of_specializes_of_notMem_support_of_mem_support.solution

end
