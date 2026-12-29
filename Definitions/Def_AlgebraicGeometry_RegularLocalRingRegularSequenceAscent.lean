module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RegularLocalRingQuotientNonZeroDivisorAscent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 400000

noncomputable section

open IsLocalRing RingTheory Pointwise

namespace RegularLocalRingQuotientAscent

universe u

section Preliminaries

variable {A : Type*} [CommRing A]

theorem spanFinrank_ofList_le_length (rs : List A) :
    (Ideal.ofList rs).spanFinrank ≤ rs.length := by
  classical

  have hset : {r : A | r ∈ rs} = (↑rs.toFinset : Set A) := by
    ext r
    simp
  have hfin : Set.Finite {r : A | r ∈ rs} := by
    rw [hset]
    exact rs.toFinset.finite_toSet
  have hcard : ({r : A | r ∈ rs}).ncard ≤ rs.length := by
    rw [hset, Set.ncard_coe_finset]
    exact rs.toFinset_card_le

  have hspan : (Submodule.span A {r : A | r ∈ rs}).spanFinrank ≤ ({r : A | r ∈ rs}).ncard :=
    Submodule.spanFinrank_span_le_ncard_of_finite hfin
  rw [Ideal.submodule_span_eq] at hspan
  exact hspan.trans hcard

end Preliminaries

section Ascent

variable {A : Type*} [CommRing A] [IsLocalRing A] [IsNoetherianRing A]

theorem spanFinrank_maximalIdeal_le_quotient_ofList_add_length (rs : List A)
    [IsLocalRing (A ⧸ Ideal.ofList rs)] :
    (maximalIdeal A).spanFinrank
      ≤ (maximalIdeal (A ⧸ Ideal.ofList rs)).spanFinrank + rs.length := by

  have hker_eq : RingHom.ker (Ideal.Quotient.mk (Ideal.ofList rs)) = Ideal.ofList rs :=
    Ideal.mk_ker
  have hkerfg : Submodule.FG (RingHom.ker (Ideal.Quotient.mk (Ideal.ofList rs))) := by
    rw [hker_eq]
    exact IsNoetherian.noetherian _
  have hker_le : (RingHom.ker (Ideal.Quotient.mk (Ideal.ofList rs))).spanFinrank
      ≤ rs.length := by
    rw [hker_eq]
    exact spanFinrank_ofList_le_length rs

  have h1 := spanFinrank_maximalIdeal_le_of_surjective (Ideal.Quotient.mk (Ideal.ofList rs))
    Ideal.Quotient.mk_surjective hkerfg
  omega

theorem isRegularLocalRing_of_isRegularLocalRing_quotient_ofList (rs : List A)
    (hreg : Sequence.IsRegular A rs)
    (hquot : IsRegularLocalRing (A ⧸ Ideal.ofList rs)) :
    IsRegularLocalRing A := by
  haveI := hquot

  have hkey : (maximalIdeal A).spanFinrank
      ≤ (maximalIdeal (A ⧸ Ideal.ofList rs)).spanFinrank + rs.length :=
    spanFinrank_maximalIdeal_le_quotient_ofList_add_length rs

  have hq : ((maximalIdeal (A ⧸ Ideal.ofList rs)).spanFinrank : WithBot ℕ∞)
      = ringKrullDim (A ⧸ Ideal.ofList rs) := hquot.spanFinrank_maximalIdeal

  have hdim : ringKrullDim (A ⧸ Ideal.ofList rs) + rs.length = ringKrullDim A :=
    ringKrullDim_add_length_eq_ringKrullDim_of_isRegular rs hreg

  refine IsRegularLocalRing.of_spanFinrank_maximalIdeal_le A ?_
  rw [← hdim, ← hq]
  exact_mod_cast hkey

theorem isRegularLocalRing_of_isRegularLocalRing_quotient_isWeaklyRegular (rs : List A)
    (hmem : ∀ r ∈ rs, r ∈ maximalIdeal A)
    (hreg : Sequence.IsWeaklyRegular A rs)
    (hquot : IsRegularLocalRing (A ⧸ Ideal.ofList rs)) :
    IsRegularLocalRing A :=
  isRegularLocalRing_of_isRegularLocalRing_quotient_ofList rs
    (Sequence.IsRegular.of_isWeaklyRegular_of_mem_maximalIdeal A hmem hreg) hquot

end Ascent

section IteratedAscent

end IteratedAscent

section Gates

variable (p : ℕ) [Fact p.Prime]

end Gates

section Teeth

end Teeth

end RegularLocalRingQuotientAscent

end
