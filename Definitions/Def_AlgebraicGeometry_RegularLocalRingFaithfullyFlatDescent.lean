module
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

universe u v

open IsLocalRing

namespace FaithfullyFlatRegularDescent

section StructureDescent

variable (A : Type u) (B : Type v) [CommRing A] [CommRing B] [Algebra A B]

theorem isNoetherianRing_of_faithfullyFlat [Module.FaithfullyFlat A B] [IsNoetherianRing B] :
    IsNoetherianRing A := by
  rw [isNoetherianRing_iff, isNoetherian_iff'] at *
  exact StrictMono.wellFoundedGT (f := fun I : Ideal A => I.map (algebraMap A B))
    (fun I J h => lt_of_le_of_ne (Ideal.map_mono h.le)
      (fun heq => h.ne (by
        have heq' : Ideal.map (algebraMap A B) I = Ideal.map (algebraMap A B) J := heq
        rw [← Ideal.comap_map_eq_self_of_faithfullyFlat (B := B) I,
          ← Ideal.comap_map_eq_self_of_faithfullyFlat (B := B) J, heq'])))

theorem isLocalRing_of_faithfullyFlat [Module.FaithfullyFlat A B] [IsLocalRing B] :
    IsLocalRing A := by
  haveI : Nontrivial A := (algebraMap A B).domain_nontrivial

  have key : ∀ m : Ideal A, m.IsMaximal → m = (maximalIdeal B).comap (algebraMap A B) := by
    intro m hm
    obtain ⟨P, hcomap⟩ := PrimeSpectrum.comap_surjective_of_faithfullyFlat (A := A) (B := B)
      ⟨m, hm.isPrime⟩
    have hPm : P.asIdeal.comap (algebraMap A B) = m := by
      have := congrArg PrimeSpectrum.asIdeal hcomap
      exact this
    have hle : m ≤ (maximalIdeal B).comap (algebraMap A B) := by
      rw [← hPm]
      exact Ideal.comap_mono (IsLocalRing.le_maximalIdeal P.isPrime.ne_top)
    refine hm.eq_of_le ?_ hle
    intro htop
    have h1 : (1 : A) ∈ (maximalIdeal B).comap (algebraMap A B) := htop ▸ Submodule.mem_top
    rw [Ideal.mem_comap, map_one] at h1
    exact (maximalIdeal B).ne_top_iff_one.mp (Ideal.IsPrime.ne_top inferInstance) h1
  apply IsLocalRing.of_unique_max_ideal
  obtain ⟨m₀, hm₀⟩ := Ideal.exists_maximal A
  exact ⟨m₀, hm₀, fun J hJ => (key J hJ).trans (key m₀ hm₀).symm⟩

end StructureDescent

section ValuationTargetEngine

variable (A : Type u) (B : Type v) [CommRing A] [CommRing B] [Algebra A B]

theorem exists_span_image_eq_span_singleton [IsDomain B] [ValuationRing B]
    (s : Finset A) (hs : s.Nonempty) :
    ∃ x ∈ s, Ideal.span ((algebraMap A B) '' s) = Ideal.span {algebraMap A B x} := by
  classical
  induction s using Finset.induction_on with
  | empty => exact absurd hs (by simp)
  | insert a t ha ih =>
    by_cases ht : t.Nonempty
    · obtain ⟨x, hxt, hx⟩ := ih ht
      have htot := (ValuationRing.iff_ideal_total.mp ‹_›).total
        (Ideal.span {algebraMap A B a}) (Ideal.span {algebraMap A B x})
      have himg : (algebraMap A B) '' (insert a t : Finset A) =
          insert (algebraMap A B a) ((algebraMap A B) '' t) := by
        simp [Set.image_insert_eq]
      rcases htot with hle | hle
      · refine ⟨x, by simp [hxt], ?_⟩
        rw [himg, Ideal.span_insert, hx, sup_eq_right.mpr hle]
      · refine ⟨a, by simp, ?_⟩
        rw [himg, Ideal.span_insert, hx, sup_eq_left.mpr hle]
    · rw [Finset.not_nonempty_iff_eq_empty] at ht
      subst ht
      exact ⟨a, by simp, by simp⟩

theorem maximalIdeal_isPrincipal_of_faithfullyFlat [Module.FaithfullyFlat A B]
    [IsNoetherianRing A] [IsLocalRing A] [IsDomain B] [ValuationRing B] :
    (maximalIdeal A).IsPrincipal := by
  classical
  obtain ⟨s, hs⟩ := IsNoetherian.noetherian (maximalIdeal A)
  by_cases hs0 : s = ∅
  · refine ⟨⟨0, ?_⟩⟩
    rw [← hs, hs0]
    simp
  · obtain ⟨x, hxs, hx⟩ :=
      exists_span_image_eq_span_singleton A B s (Finset.nonempty_of_ne_empty hs0)
    refine ⟨⟨x, ?_⟩⟩
    have h1 : (maximalIdeal A).map (algebraMap A B) = (Ideal.span {x}).map (algebraMap A B) := by
      rw [← hs, Ideal.submodule_span_eq, Ideal.map_span, Ideal.map_span, Set.image_singleton, hx]
    have h2 := Ideal.comap_map_eq_self_of_faithfullyFlat (B := B) (maximalIdeal A)
    have h3 := Ideal.comap_map_eq_self_of_faithfullyFlat (B := B) (Ideal.span {x})
    rw [← h2, h1, h3, Ideal.submodule_span_eq]

theorem isRegularLocalRing_of_faithfullyFlat_of_valuationRing [Module.FaithfullyFlat A B]
    [IsNoetherianRing A] [IsLocalRing A] [IsDomain B] [ValuationRing B] :
    IsRegularLocalRing A := by
  haveI : IsDomain A := IsDomain.of_faithfulSMul A B
  have hp : (maximalIdeal A).IsPrincipal := maximalIdeal_isPrincipal_of_faithfullyFlat A B
  haveI : IsPrincipalIdealRing A :=
    ((tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain A).out 4 0).mp hp
  infer_instance

theorem isRegularLocalRing_of_faithfullyFlat_of_valuationRing' [Module.FaithfullyFlat A B]
    [IsDomain B] [ValuationRing B] [IsNoetherianRing B] :
    IsRegularLocalRing A := by
  haveI : IsLocalRing B := ValuationRing.isLocalRing B
  haveI : IsLocalRing A := isLocalRing_of_faithfullyFlat A B
  haveI : IsNoetherianRing A := isNoetherianRing_of_faithfullyFlat A B
  exact isRegularLocalRing_of_faithfullyFlat_of_valuationRing A B

end ValuationTargetEngine

section Corollaries

variable (A : Type u) (B : Type v) [CommRing A] [CommRing B] [Algebra A B]

theorem valuationRing_of_isRegularLocalRing_of_ringKrullDim_le_one (R : Type v) [CommRing R]
    [IsRegularLocalRing R] [IsDomain R] (hdim : ringKrullDim R ≤ 1) : ValuationRing R := by
  have hspan := IsRegularLocalRing.spanFinrank_maximalIdeal (R := R)
  have hle : ((maximalIdeal R).spanFinrank : WithBot ℕ∞) ≤ 1 := hspan.le.trans hdim
  have hle' : (maximalIdeal R).spanFinrank ≤ 1 := by exact_mod_cast hle
  have hcot : Module.finrank (ResidueField R) (CotangentSpace R) ≤ 1 := by
    rw [← spanFinrank_maximalIdeal_eq_finrank_cotangentSpace]
    exact hle'
  exact ((tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain R).out 5 1).mp hcot

theorem isRegularLocalRing_of_faithfullyFlat_of_ringKrullDim_le_one
    [Module.FaithfullyFlat A B] [IsRegularLocalRing B] [IsDomain B]
    (hdim : ringKrullDim B ≤ 1) : IsRegularLocalRing A := by
  haveI : ValuationRing B := valuationRing_of_isRegularLocalRing_of_ringKrullDim_le_one B hdim
  exact isRegularLocalRing_of_faithfullyFlat_of_valuationRing' A B

end Corollaries

section Carrier

end Carrier

section KMWiring

variable (A : Type u) (B : Type v) [CommRing A] [CommRing B] [Algebra A B]

end KMWiring

section SatGates

end SatGates

section Teeth

open DualNumber

end Teeth

end FaithfullyFlatRegularDescent

end
