import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.Primrec.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Theorems.Thm_Algebra_FormallySmooth_of_maximalIdeal_eq_span_of_perfectField
import P2M.Sol.S_IsRegularLocalRing_isDomain

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_mem_smoothLocus_of_isRegularLocalRing_stalk_of_ringKrullDim_le_one_of_perfectField

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry
set_option backward.isDefEq.respectTransparency false in

theorem solution
    {K : Type u} [Field K] [PerfectField K] {Y : Scheme.{u}}
    (g : Y ⟶ Spec (CommRingCat.of K)) [LocallyOfFinitePresentation g]
    (y : ↥Y) (hreg : IsRegularLocalRing (Y.presheaf.stalk y))
    (hdim : ringKrullDim (Y.presheaf.stalk y) ≤ 1) :
    y ∈ g.smoothLocus := by
  have hft := LocallyOfFiniteType.stalkMap g y
  rw [Scheme.Hom.mem_smoothLocus]
  algebraize [(g.stalkMap y).hom]

  let K' := (Spec.structureSheaf K).presheaf.stalk (g y)
  let e : K ≃ₐ[K] K' := IsLocalization.atUnits _ (g y).asIdeal.primeCompl
      (fun x hx ↦ by aesop (add simp IsUnit.mem_submonoid_iff))
  have : Algebra.IsAlgebraic K K' :=
    .of_injective e.symm.toAlgHom e.symm.injective
  let iF : Field K' := (e.toRingEquiv.symm.isField (Field.toIsField K)).toField
  let iF' : Field ((Spec (.of K)).presheaf.stalk (g y)) := iF
  have : PerfectField ((Spec (.of K)).presheaf.stalk (g y)) :=
    Algebra.IsAlgebraic.perfectField (K := K)
      (L := (Spec.structureSheaf K).presheaf.stalk (g y))
  show Algebra.FormallySmooth ((Spec (.of K)).presheaf.stalk (g y)) (Y.presheaf.stalk y)

  haveI := hreg
  haveI : IsDomain ↥(Y.presheaf.stalk y) := IsRegularLocalRing.isDomain _
  have hfg : (IsLocalRing.maximalIdeal ↥(Y.presheaf.stalk y)).FG := IsNoetherian.noetherian _
  have hle : ((IsLocalRing.maximalIdeal ↥(Y.presheaf.stalk y)).spanFinrank : WithBot ℕ∞) ≤ 1 := by
    rw [IsRegularLocalRing.spanFinrank_maximalIdeal]; exact hdim
  have hle' : (IsLocalRing.maximalIdeal ↥(Y.presheaf.stalk y)).spanFinrank ≤ 1 := by
    exact_mod_cast hle
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hle' with h0 | h1
  ·
    have hbot : IsLocalRing.maximalIdeal ↥(Y.presheaf.stalk y) = ⊥ :=
      (Submodule.spanFinrank_eq_zero_iff_eq_bot hfg).mp h0
    let _ : Field ↥(Y.presheaf.stalk y) :=
      ((IsLocalRing.isField_iff_maximalIdeal_eq).mpr hbot).toField
    exact Algebra.FormallySmooth.of_perfectField
  ·
    obtain ⟨s, hs, hspan⟩ := Submodule.FG.exists_span_finset_card_eq_spanFinrank hfg
    rw [h1, Finset.card_eq_one] at hs
    obtain ⟨u, rfl⟩ := hs
    rw [Finset.coe_singleton] at hspan
    have hu0 : u ≠ 0 := by
      rintro rfl
      have : (IsLocalRing.maximalIdeal ↥(Y.presheaf.stalk y)).spanFinrank = 0 := by
        rw [← hspan]; simp
      omega
    exact Algebra.FormallySmooth.of_maximalIdeal_eq_span_of_perfectField _ _ u hu0 hspan.symm

end S_AlgebraicGeometry_Scheme_Hom_mem_smoothLocus_of_isRegularLocalRing_stalk_of_ringKrullDim_le_one_of_perfectField
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_mem_smoothLocus_of_isRegularLocalRing_stalk_of_ringKrullDim_le_one_of_perfectField.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk_of_ringKrullDim_le_one_of_perfectField
    {K : Type u} [Field K] [PerfectField K] {Y : Scheme.{u}}
    (g : Y ⟶ Spec (CommRingCat.of K)) [LocallyOfFinitePresentation g]
    (y : ↥Y) (hreg : IsRegularLocalRing (Y.presheaf.stalk y))
    (hdim : ringKrullDim (Y.presheaf.stalk y) ≤ 1) :
    y ∈ g.smoothLocus := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_mem_smoothLocus_of_isRegularLocalRing_stalk_of_ringKrullDim_le_one_of_perfectField.solution

end
