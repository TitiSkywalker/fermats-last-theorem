import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
import Theorems.Thm_Rep_card_smul_eq_zero_of_tateCohomology

namespace P2MW.S_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int
attribute [-simp] Rep.coe_tateδneg2_apply

set_option autoImplicit false
universe u
open CategoryTheory groupCohomology

set_option maxHeartbeats 1600000

private theorem P2mS26K1.moduleFinite_groupCohomology {k G : Type u} [CommRing k] [IsNoetherianRing k] [Group G] [Finite G]
    (L : Rep.{u} k G) [Module.Finite k L] (n : ℕ) : Module.Finite k (groupCohomology L n) := by
  haveI : Module.Finite k ((groupCohomology.inhomogeneousCochains L).X n) := by
    change Module.Finite k ((Fin n → G) → L)
    infer_instance
  haveI : IsNoetherian k ((groupCohomology.inhomogeneousCochains L).X n) := isNoetherian_of_isNoetherianRing_of_finite k _
  haveI : Module.Finite k (groupCohomology.cocycles L n) :=
    Module.Finite.of_injective (groupCohomology.iCocycles L n).hom ((ModuleCat.mono_iff_injective _).1 inferInstance)
  exact Module.Finite.of_surjective (groupCohomology.π L n).hom
    (fun x => groupCohomology_induction_on x fun y => ⟨y, rfl⟩)

theorem solution {G : Type} [Group G] [Finite G]
    (L : Rep ℤ G) [Module.Finite ℤ L] (n : ℕ) :
    Finite (groupCohomology L (n + 1)) := by
  classical
  haveI := Fintype.ofFinite G
  have hL : Module.Finite ℤ L := ‹_›
  haveI hH : Module.Finite ℤ (groupCohomology L (n + 1)) :=
    @P2mS26K1.moduleFinite_groupCohomology ℤ G _ _ _ _ L (by convert hL <;> first | rfl | exact Subsingleton.elim _ _) (n + 1)

  refine Module.finite_of_fg_torsion _ fun x => ⟨⟨(Fintype.card G : ℤ), mem_nonZeroDivisors_of_ne_zero
    (by exact_mod_cast Fintype.card_ne_zero)⟩, ?_⟩
  exact Rep.card_smul_eq_zero_of_tateCohomology L ((n + 1 : ℕ) : ℤ) x

end S_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int
end P2MW

-- merged from Theorems/Thm_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int.lean
section
attribute [-simp] Rep.coe_tateδneg2_apply

set_option autoImplicit false
universe u
open CategoryTheory groupCohomology
theorem groupCohomology.finite_groupCohomology_succ_of_moduleFinite_int {G : Type} [Group G] [Finite G]
    (L : Rep ℤ G) [Module.Finite ℤ L] (n : ℕ) :
    Finite (groupCohomology L (n + 1)) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int.solution

end
