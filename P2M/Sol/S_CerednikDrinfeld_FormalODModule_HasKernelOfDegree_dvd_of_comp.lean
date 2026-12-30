module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_X_pow_mem_span_of_hasKernelOfDegree
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_map
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_map_of_X_pow_mem
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp_map_of_field
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_finite_and_projective_kerAlgebra_of_X_pow_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_dvd_of_comp
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

open scoped TensorProduct
open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace HKDDvd

variable {B B' : Type} [CommRing B] [CommRing B']

theorem map_constantCoeff_eq_zero (g : B →+* B') {φ : Series B} (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) :
    ∀ i, MvPowerSeries.constantCoeff ((φ.map g) i) = 0 := fun i => by
  show MvPowerSeries.constantCoeff (MvPowerSeries.map g (φ i)) = 0
  rw [MvPowerSeries.constantCoeff_map, hφ0, map_zero]

theorem map_X_pow_mem (g : B →+* B') {φ : Series B} {N : ℕ}
    (hN : ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range φ)) :
    ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B') ^ N ∈ Ideal.span (Set.range (φ.map g)) := fun i => by
  have h := Ideal.mem_map_of_mem (MvPowerSeries.map g : MvPowerSeries (Fin 2) B →+* MvPowerSeries (Fin 2) B') (hN i)
  rw [map_pow, MvPowerSeries.map_X, Ideal.map_span] at h
  refine (Ideal.span_mono ?_) h
  rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩; exact ⟨j, rfl⟩

theorem subst_mem_span_of_constantCoeff_eq_zero {φ : Series B}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (g : MvPowerSeries (Fin 2) B) (hg : MvPowerSeries.constantCoeff g = 0) :
    MvPowerSeries.subst φ g ∈ Ideal.span (Set.range φ) := by
  have hX : g ∈ Ideal.span (Set.range (MvPowerSeries.X : Fin 2 → MvPowerSeries (Fin 2) B)) := by
    have h1 := MvPowerSeries.mem_pow_span_X_of_coeff_eq_zero 1 g (fun m hm => by
      have hm0 : m = 0 := by
        rw [Nat.lt_one_iff] at hm
        exact (Finsupp.degree_eq_zero_iff m).mp hm
      subst hm0
      rw [MvPowerSeries.coeff_zero_eq_constantCoeff_apply]
      exact hg)
    rwa [pow_one] at h1
  have ha := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0
  have h := Ideal.mem_map_of_mem ((MvPowerSeries.substAlgHom (R := B) ha).toRingHom) hX
  rw [Ideal.map_span] at h
  rw [← MvPowerSeries.coe_substAlgHom ha]
  refine (Ideal.span_mono ?_) h
  rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
  refine ⟨j, ?_⟩
  show φ j = MvPowerSeries.substAlgHom ha (MvPowerSeries.X j)
  rw [MvPowerSeries.substAlgHom_X]

theorem span_comp_le_span {φ ψ : Series B}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0) :
    Ideal.span (Set.range (ψ.comp φ)) ≤ Ideal.span (Set.range φ) :=
  Ideal.span_le.mpr (by
    rintro _ ⟨i, rfl⟩
    exact subst_mem_span_of_constantCoeff_eq_zero hφ0 (ψ i) (hψ0 i))

theorem hasKernelOfDegree_finrank_of_field {κ : Type} [Field κ] (φ : Series κ)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (hN : ∃ N : ℕ, ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) κ) ^ N ∈ Ideal.span (Set.range φ)) :
    FormalODModule.HasKernelOfDegree φ (Module.finrank κ (FormalODModule.KerAlgebra φ)) := by
  obtain ⟨hfin, hproj⟩ := CerednikDrinfeld.FormalODModule.finite_and_projective_kerAlgebra_of_X_pow_mem φ hφ0 hN
  refine ⟨hfin, hproj, fun κ' _ g => ?_⟩
  letI : Algebra κ κ' := g.toAlgebra
  haveI := hfin
  haveI : Module.Free κ (FormalODModule.KerAlgebra φ) := Module.Free.of_divisionRing κ _
  obtain ⟨e, -⟩ := MvPowerSeries.exists_algEquiv_tensorProduct_quotient_span_map_of_X_pow_mem (S := κ') φ hN
  have h1 : Module.finrank κ' (κ' ⊗[κ] FormalODModule.KerAlgebra φ) = Module.finrank κ (FormalODModule.KerAlgebra φ) :=
    Module.finrank_baseChange
  rw [← h1]
  exact (LinearEquiv.finrank_eq e.toLinearEquiv).symm

end HKDDvd

open HKDDvd in
theorem solution
    {B : Type} [CommRing B] [IsNoetherianRing B] [Nontrivial B] {φ ψ : Series B} {D e : ℕ}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0)
    (hψ : FormalODModule.HasKernelOfDegree ψ e) (hcomp : FormalODModule.HasKernelOfDegree (ψ.comp φ) D) :
    e ∣ D := by
  classical
  obtain ⟨m, hm⟩ := Ideal.exists_maximal B
  letI : Field (B ⧸ m) := Ideal.Quotient.field m
  set f : B →+* B ⧸ m := Ideal.Quotient.mk m
  have hc0 : ∀ i, MvPowerSeries.constantCoeff ((ψ.comp φ) i) = 0 := Series.constantCoeff_comp hψ0 hφ0
  obtain ⟨N, hNc⟩ := CerednikDrinfeld.FormalODModule.exists_X_pow_mem_span_of_hasKernelOfDegree (ψ.comp φ) hc0 hcomp
  have hNφ : ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range φ) :=
    fun i => span_comp_le_span hφ0 hψ0 (hNc i)
  have hψκ := CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map f ψ hψ0 hψ
  have hcκ := CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map f (ψ.comp φ) hc0 hcomp
  rw [Series.map_comp f ψ φ hφ0] at hcκ
  have hφκ := hasKernelOfDegree_finrank_of_field (φ.map f) (map_constantCoeff_eq_zero f hφ0) ⟨N, map_X_pow_mem f hNφ⟩
  set b := Module.finrank (B ⧸ m) (FormalODModule.KerAlgebra (φ.map f)) with hb
  have hmul := CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp_map_of_field (RingHom.id (B ⧸ m)) hψκ
    (map_constantCoeff_eq_zero f hφ0) hφκ
  rw [Series.map_ringHom_id] at hmul
  have e1 := hmul.2.2 (B ⧸ m) (RingHom.id (B ⧸ m))
  have e2 := hcκ.2.2 (B ⧸ m) (RingHom.id (B ⧸ m))
  exact ⟨b, by rw [← e2, e1]⟩
