module
public import Definitions.Def_AlgebraicGeometry_FppfKummerProp17
public import Definitions.Def_AlgebraicGeometry_FppfAmitsurTrivial
public import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExtClass
public import Theorems.Thm_AlgebraicGeometry_fppf_extClass_surjective
public import P2M.Sol.S_CategoryTheory_ShortComplex_ShortExact_extClass_eq_zero_iff_exists_section_g
public import Theorems.Thm_AlgebraicGeometry_exists_section_of_fppfAmitsurTrivial
public import Theorems.Thm_AlgebraicGeometry_Scheme_fppfAmitsurTrivial_constantZModSheaf
public import P2M.Sol.S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_iff
public import P2M.Sol.S_PrimeSpectrum_exists_locallyConstant_forall_apply_eq_iff
public import P2M.Sol.S_PrimeSpectrum_forall_sub_apply_eq_iff
public import P2M.Sol.S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add
public import Theorems.Thm_Module_FaithfullyFlat_exists_completeOrthogonalIdempotents_eq_sum_tmul_of_isBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_subsingleton_fppfH1_constantZMod_specZ_of_prime

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Abelian CategoryTheory.Limits AlgebraicGeometry"

theorem solution (p : ℕ) [Fact p.Prime] :
    Subsingleton (FppfCohomologyLES.FppfH
      (FppfKummerSES.sheafULift.{0}.obj
        (FppfRepresentableGroupSchemeSheaf.constantZModSheaf.{0} p)) 1) := by
  refine ⟨fun x y => ?_⟩
  suffices h : ∀ e : FppfCohomologyLES.FppfH (FppfKummerSES.sheafULift.{0}.obj
        (FppfRepresentableGroupSchemeSheaf.constantZModSheaf.{0} p)) 1, e = 0 by
    rw [h x, h y]
  intro e
  obtain ⟨E, f, g, w, hS, he⟩ := AlgebraicGeometry.fppf_extClass_surjective _ e
  rw [← he, hS.extClass_eq_zero_iff_exists_section_g]
  exact AlgebraicGeometry.exists_section_of_fppfAmitsurTrivial _ E f g w hS
    (fun A _ _ _ => AlgebraicGeometry.Scheme.fppfAmitsurTrivial_constantZModSheaf p
      (Fact.out : p.Prime).ne_zero A)
