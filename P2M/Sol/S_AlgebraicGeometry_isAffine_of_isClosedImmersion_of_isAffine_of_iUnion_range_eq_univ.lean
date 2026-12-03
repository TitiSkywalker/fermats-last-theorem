import Mathlib.Algebra.Quandle
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_isReduced_subscheme_vanishingIdeal_and_le_ker
import Theorems.Thm_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_range_union_range

namespace P2MW.S_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

namespace UnionAffine29

p2m_open "AlgebraicGeometry.Scheme.IdealSheafData TopologicalSpace"

noncomputable abbrev red (Z : Scheme.{0}) : Scheme.{0} := (vanishingIdeal (⊤ : Closeds ↥Z)).subscheme

noncomputable abbrev redι (Z : Scheme.{0}) : red Z ⟶ Z := (vanishingIdeal (⊤ : Closeds ↥Z)).subschemeι

theorem range_redι (Z : Scheme.{0}) : Set.range (redι Z).base = Set.univ := by
  rw [redι, range_subschemeι, coe_support_vanishingIdeal]; rfl

scoped instance (Z : Scheme.{0}) : IsReduced (red Z) := (isReduced_subscheme_vanishingIdeal_and_le_ker _).1

theorem main : ∀ (n : ℕ) (X : Scheme.{0}) (Z : Fin n → Scheme.{0}) (i : ∀ j : Fin n, Z j ⟶ X),
    (∀ j, IsClosedImmersion (i j)) → (∀ j, IsAffine (Z j)) → IsReduced X →
    (⋃ j, Set.range (i j).base = Set.univ) → IsAffine X := by
  intro n
  induction n with
  | zero =>
    intro X Z i hci haff hred hcov
    haveI : IsEmpty ↥X := ⟨fun x => by
      have hx := hcov.symm ▸ Set.mem_univ x
      simp at hx⟩
    infer_instance
  | succ n ih =>
    intro X Z i hci haff hred hcov
    haveI := hred
    haveI := hci

    let W : Closeds ↥X := ⟨⋃ j : Fin n, Set.range (i j.castSucc).base,
      isClosed_iUnion_of_finite fun j => (i j.castSucc).isClosedEmbedding.isClosed_range⟩
    obtain ⟨hX'red, hker⟩ := isReduced_subscheme_vanishingIdeal_and_le_ker W
    haveI := hX'red
    have hrangeι : Set.range (vanishingIdeal W).subschemeι.base = (W : Set ↥X) := by
      rw [range_subschemeι, coe_support_vanishingIdeal]

    have hle : ∀ j : Fin n, (vanishingIdeal W).subschemeι.ker ≤ (redι (Z j.castSucc) ≫ i j.castSucc).ker := by
      intro j
      rw [ker_subschemeι]
      refine hker _ ?_
      rintro _ ⟨t, rfl⟩
      exact Set.mem_iUnion.mpr ⟨j, (redι (Z j.castSucc)).base t, rfl⟩
    let i' : ∀ j : Fin n, red (Z j.castSucc) ⟶ (vanishingIdeal W).subscheme := fun j =>
      IsClosedImmersion.lift (vanishingIdeal W).subschemeι (redι (Z j.castSucc) ≫ i j.castSucc) (hle j)
    have hi'fac : ∀ j, i' j ≫ (vanishingIdeal W).subschemeι = redι (Z j.castSucc) ≫ i j.castSucc := fun j =>
      IsClosedImmersion.lift_fac _ _ _
    have hci' : ∀ j, IsClosedImmersion (i' j) := by
      intro j
      haveI : IsClosedImmersion (i' j ≫ (vanishingIdeal W).subschemeι) := by rw [hi'fac]; infer_instance
      exact IsClosedImmersion.of_comp_isClosedImmersion (i' j) (vanishingIdeal W).subschemeι
    have haff' : ∀ j : Fin n, IsAffine (red (Z j.castSucc)) := by
      intro j; haveI := haff j.castSucc
      exact isAffine_of_isAffineHom (redι (Z j.castSucc))
    have hcov' : ⋃ j, Set.range (i' j).base = Set.univ := by
      refine Set.eq_univ_of_forall fun x' => Set.mem_iUnion.mpr ?_
      have hx : (vanishingIdeal W).subschemeι.base x' ∈ (W : Set ↥X) := hrangeι ▸ ⟨x', rfl⟩
      obtain ⟨j, y, hy⟩ := Set.mem_iUnion.mp hx
      obtain ⟨t, rfl⟩ : y ∈ Set.range (redι (Z j.castSucc)).base := by rw [range_redι]; trivial
      refine ⟨j, t, (vanishingIdeal W).subschemeι.isClosedEmbedding.injective ?_⟩
      rw [← hy]
      change (i' j ≫ (vanishingIdeal W).subschemeι).base t = (redι (Z j.castSucc) ≫ i j.castSucc).base t
      rw [hi'fac]
    have hX' : IsAffine (vanishingIdeal W).subscheme := ih _ _ i' hci' haff' hX'red hcov'

    refine AlgebraicGeometry.isAffine_of_isClosedImmersion_of_isAffine_of_range_union_range X
      (vanishingIdeal W).subscheme (Z (Fin.last n)) (vanishingIdeal W).subschemeι (i (Fin.last n))
      inferInstance (hci _) hX' (haff _) hred ?_
    rw [hrangeι]
    refine Set.eq_univ_of_forall fun x => ?_
    have hx := hcov.symm ▸ Set.mem_univ x
    obtain ⟨j, hj⟩ := Set.mem_iUnion.mp hx
    rcases Fin.eq_castSucc_or_eq_last j with ⟨j', rfl⟩ | rfl
    · exact Or.inl (Set.mem_iUnion.mpr ⟨j', hj⟩)
    · exact Or.inr hj

end UnionAffine29
p2m_reactivate "P2MW.S_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ.UnionAffine29"

theorem solution
    (X : Scheme.{0}) (n : ℕ) (Z : Fin n → Scheme.{0}) (i : ∀ j : Fin n, Z j ⟶ X)
    (hci : ∀ j : Fin n, IsClosedImmersion (i j)) (haff : ∀ j : Fin n, IsAffine (Z j))
    (hred : IsReduced X)
    (hcov : ⋃ j : Fin n, Set.range (i j).base = Set.univ) :
    IsAffine X :=
  UnionAffine29.main n X Z i hci haff hred hcov

end S_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ.lean
section
set_option autoImplicit false

p2m_open "CategoryTheory AlgebraicGeometry~isAffine_of_isClosedImmersion_of_isAffine_of_range_union_range"

theorem AlgebraicGeometry.isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ
    (X : Scheme.{0}) (n : ℕ) (Z : Fin n → Scheme.{0}) (i : ∀ j : Fin n, Z j ⟶ X)
    (hci : ∀ j : Fin n, IsClosedImmersion (i j)) (haff : ∀ j : Fin n, IsAffine (Z j))
    (hred : IsReduced X)
    (hcov : ⋃ j : Fin n, Set.range (i j).base = Set.univ) :
    IsAffine X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isAffine_of_isClosedImmersion_of_isAffine_of_iUnion_range_eq_univ.solution

end
