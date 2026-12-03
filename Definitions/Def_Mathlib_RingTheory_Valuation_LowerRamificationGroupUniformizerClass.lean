import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroup

set_option autoImplicit false

open scoped Pointwise

namespace Ideal

variable {R : Type*} [CommRing R] {G : Type*} [Group G] [MulSemiringAction G R]

theorem pointwise_smul_span_singleton (g : G) (a : R) :
    g • Ideal.span {a} = Ideal.span {g • a} := by
  rw [Ideal.pointwise_smul_def, Ideal.map_span, Set.image_singleton]
  rfl

end Ideal

namespace IsLocalRing

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

theorem maximalIdeal_eq_span_smul_of_eq_span {ϖ : R}
    (hϖ : maximalIdeal R = Ideal.span {ϖ}) (σ : G) :
    maximalIdeal R = Ideal.span {σ • ϖ} := by
  conv_lhs => rw [← pointwise_smul_maximalIdeal (G := G) σ, hϖ]
  rw [Ideal.pointwise_smul_span_singleton]

theorem exists_smul_uniformizer_eq_unit_mul [IsDomain R] {ϖ : R}
    (hϖ : maximalIdeal R = Ideal.span {ϖ}) (σ : G) :
    ∃ u : Rˣ, σ • ϖ = (u : R) * ϖ := by
  obtain ⟨u, hu⟩ := Ideal.span_singleton_eq_span_singleton.mp
    (hϖ.symm.trans (maximalIdeal_eq_span_smul_of_eq_span hϖ σ))
  exact ⟨u, by rw [← hu, mul_comm]⟩

omit [IsLocalRing R] in

theorem exists_smul_uniformizer_eq_unit_mul_of_irreducible [IsDomain R]
    [IsDiscreteValuationRing R] {ϖ : R} (hϖ : Irreducible ϖ) (σ : G) :
    ∃ u : Rˣ, σ • ϖ = (u : R) * ϖ :=
  exists_smul_uniformizer_eq_unit_mul hϖ.maximalIdeal_eq σ

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_unique [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {σ : G} {u u' : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) (hu' : σ • ϖ = (u' : R) * ϖ) : u = u' :=
  Units.ext (mul_right_cancel₀ hϖ0 (hu.symm.trans hu'))

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_one [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {u : Rˣ}
    (hu : (1 : G) • ϖ = (u : R) * ϖ) : u = 1 := by
  refine smul_uniformizer_unit_unique hϖ0 hu ?_
  rw [one_smul, Units.val_one, one_mul]

theorem smul_uniformizer_unit_sub_one_mem_pow_of_mem_lowerRamificationGroup [IsDomain R]
    {ϖ : R} (hϖ : maximalIdeal R = Ideal.span {ϖ}) (hϖ0 : ϖ ≠ 0) {σ : G} {u : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) {i : ℕ} (hσ : σ ∈ lowerRamificationGroup R G i) :
    (u : R) - 1 ∈ maximalIdeal R ^ i := by
  have hmem : σ • ϖ - ϖ ∈ maximalIdeal R ^ (i + 1) := (mem_lowerRamificationGroup.mp hσ) ϖ
  rw [hϖ, Ideal.span_singleton_pow, Ideal.mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  have hkey : ((u : R) - 1) * ϖ = (ϖ ^ i * c) * ϖ := by
    have h1 : (u : R) * ϖ - ϖ = ϖ ^ (i + 1) * c := by rw [← hu]; exact hc
    calc ((u : R) - 1) * ϖ = (u : R) * ϖ - ϖ := by ring
      _ = ϖ ^ (i + 1) * c := h1
      _ = (ϖ ^ i * c) * ϖ := by ring
  rw [hϖ, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
  exact ⟨c, mul_right_cancel₀ hϖ0 hkey⟩

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_cocycle [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {σ τ : G}
    {u v w : Rˣ} (hu : σ • ϖ = (u : R) * ϖ) (hv : τ • ϖ = (v : R) * ϖ)
    (hw : (σ * τ) • ϖ = (w : R) * ϖ) :
    (w : R) = (u : R) * (σ • (v : R)) := by
  have h1 : (σ * τ) • ϖ = (σ • (v : R)) * ((u : R) * ϖ) := by
    rw [mul_smul, hv, smul_mul', hu]
  have h2 : (w : R) * ϖ = ((u : R) * (σ • (v : R))) * ϖ := by
    rw [← hw, h1]; ring
  exact mul_right_cancel₀ hϖ0 h2

theorem mem_lowerRamificationGroup_of_smul_uniformizer_unit_sub_one_mem_pow {ϖ : R}
    (hϖm : ϖ ∈ maximalIdeal R) {σ : G} (hdvd : ∀ x : R, σ • ϖ - ϖ ∣ σ • x - x) {u : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) {i : ℕ} (hmem : (u : R) - 1 ∈ maximalIdeal R ^ i) :
    σ ∈ lowerRamificationGroup R G i := by
  have hϖstep : σ • ϖ - ϖ ∈ maximalIdeal R ^ (i + 1) := by
    have hexp : σ • ϖ - ϖ = ((u : R) - 1) * ϖ := by rw [hu]; ring
    rw [hexp, pow_succ]
    exact Ideal.mul_mem_mul hmem hϖm
  rw [mem_lowerRamificationGroup]
  intro x
  obtain ⟨d, hd⟩ := hdvd x
  rw [hd]
  exact Ideal.mul_mem_right _ _ hϖstep

end IsLocalRing

namespace ValuationSubring

variable {K L : Type*} [Field K] [Field L] [Algebra K L] {A : ValuationSubring L}

end ValuationSubring

section Gates

example (σ : ℤ_[3] ≃ₐ[ℤ] ℤ_[3]) :
    ∃ u : ℤ_[3]ˣ, σ • ((3 : ℕ) : ℤ_[3]) = (u : ℤ_[3]) * ((3 : ℕ) : ℤ_[3]) :=
  IsLocalRing.exists_smul_uniformizer_eq_unit_mul PadicInt.maximalIdeal_eq_span_p σ

end Gates

