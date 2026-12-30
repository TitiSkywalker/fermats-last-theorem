module

public import Mathlib.FieldTheory.Relrank
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Defs
public import Mathlib.Algebra.Polynomial.Reverse
public import Mathlib.Algebra.Polynomial.Eval.Degree
public import Mathlib.Algebra.Polynomial.Monic
public import Mathlib.Algebra.Polynomial.Bivariate
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IntermediateField.Algebraic
public import Mathlib.RingTheory.AlgebraTower
public import Mathlib.RingTheory.Algebraic.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.Algebra.Polynomial.Div
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.IsIntegral
public import Mathlib.RingTheory.Valuation.LocalSubring
public import Mathlib.RingTheory.IntegralClosure.GoingDown
public import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown

set_option autoImplicit false

noncomputable section

open Polynomial

namespace CharpS10bB

namespace KerAbs

open Ideal Polynomial

section Unique

variable {P₀ B κ : Type*} [CommRing P₀] [CommRing B] [Field κ] [Algebra P₀ B]

theorem prime_over_eq_ker [Algebra.IsIntegral P₀ B] (π : B →+* κ) (𝔭₀ : Ideal P₀)
    (hK : (RingHom.ker π).comap (algebraMap P₀ B) = 𝔭₀)
    (R : Subring B) (halg : ∀ p : P₀, algebraMap P₀ B p ∈ R)
    (hpres : ∀ b : B, ∃ r ∈ R, ∃ s ∈ R, π s ≠ 0 ∧ b * s = r)
    (hfree : ∀ r ∈ R, π r = 0 → ∃ c ∈ 𝔭₀, ∃ r' ∈ R, r = algebraMap P₀ B c * r')
    (P : Ideal B) [P.IsPrime] (hP : P.comap (algebraMap P₀ B) = 𝔭₀) :
    P = RingHom.ker π := by
  letI : Algebra P₀ R := ((algebraMap P₀ B).codRestrict R halg).toAlgebra
  haveI : IsScalarTower P₀ R B := IsScalarTower.of_algebraMap_eq fun _ => rfl
  have halgR : R.subtype.comp (algebraMap P₀ R) = algebraMap P₀ B := RingHom.ext fun _ => rfl
  have hintR : ∀ r : R, IsIntegral P₀ r := fun r =>
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom P₀ R B) Subtype.val_injective).1
      (Algebra.IsIntegral.isIntegral (r : B))
  set K := RingHom.ker π with hKdef
  haveI hKp : K.IsPrime := RingHom.ker_isPrime π
  haveI hKR : (K.comap R.subtype).IsPrime := Ideal.comap_isPrime _ _
  haveI hPR : (P.comap R.subtype).IsPrime := Ideal.comap_isPrime _ _
  have hKR_le : K.comap R.subtype ≤ P.comap R.subtype := by
    intro r hr
    have hr0 : π (r : B) = 0 := hr
    obtain ⟨c, hc, r', -, hrr⟩ := hfree r r.2 hr0
    show (r : B) ∈ P
    rw [hrr]
    refine P.mul_mem_right _ ?_
    have : c ∈ P.comap (algebraMap P₀ B) := by rw [hP]; exact hc
    exact this
  have hcomapKR : (K.comap R.subtype).comap (algebraMap P₀ R) = 𝔭₀ := by
    rw [Ideal.comap_comap, halgR]; exact hK
  have hcomapPR : (P.comap R.subtype).comap (algebraMap P₀ R) = 𝔭₀ := by
    rw [Ideal.comap_comap, halgR]; exact hP
  have hPR_le : P.comap R.subtype ≤ K.comap R.subtype := by
    intro r hr
    by_contra hrK
    have hlt := Ideal.comap_lt_comap_of_integral_mem_sdiff hKR_le
      ((Set.mem_diff _).2 ⟨hr, hrK⟩) (hintR r)
    rw [hcomapKR, hcomapPR] at hlt
    exact lt_irrefl _ hlt
  have hPK : P ≤ K := by
    intro b hb
    obtain ⟨r, hr, s, hs, hπs, hbs⟩ := hpres b
    have hrP : r ∈ P := by rw [← hbs]; exact P.mul_mem_right _ hb
    have hrK : (⟨r, hr⟩ : R) ∈ K.comap R.subtype :=
      hPR_le (show (⟨r, hr⟩ : R) ∈ P.comap R.subtype from hrP)
    have hπr : π r = 0 := hrK
    rw [RingHom.mem_ker]
    have : π b * π s = 0 := by rw [← map_mul, hbs, hπr]
    exact (mul_eq_zero.1 this).resolve_right hπs
  refine le_antisymm hPK fun b hb => ?_
  by_contra hbP
  have hlt := Ideal.comap_lt_comap_of_integral_mem_sdiff hPK ((Set.mem_diff _).2 ⟨hb, hbP⟩)
    (Algebra.IsIntegral.isIntegral (R := P₀) b)
  rw [hP, hK] at hlt
  exact lt_irrefl _ hlt

theorem ker_le_map [Algebra.HasGoingDown P₀ B] (π : B →+* κ) (𝔭₀ : Ideal P₀) [𝔭₀.IsPrime]
    (hunique : ∀ P : Ideal B, P.IsPrime → P.comap (algebraMap P₀ B) = 𝔭₀ → P = RingHom.ker π)
    (hrad : ∀ (b : B) (n : ℕ), 0 < n → b ^ n ∈ 𝔭₀.map (algebraMap P₀ B) →
      b ∈ 𝔭₀.map (algebraMap P₀ B)) :
    RingHom.ker π ≤ 𝔭₀.map (algebraMap P₀ B) := by
  set I := 𝔭₀.map (algebraMap P₀ B) with hI
  intro b hb
  suffices hrI : b ∈ I.radical by
    obtain ⟨n, hn⟩ := Ideal.mem_radical_iff.1 hrI
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · rw [pow_zero] at hn
      have hT : I = ⊤ := Ideal.eq_top_of_isUnit_mem I hn isUnit_one
      rw [hT]; exact Submodule.mem_top
    · exact hrad b n hpos hn
  rw [Ideal.radical_eq_sInf, Ideal.mem_sInf]
  rintro Q ⟨hIQ, hQ⟩
  haveI := hQ
  have hle : 𝔭₀ ≤ Q.comap (algebraMap P₀ B) := Ideal.map_le_iff_le_comap.1 hIQ
  haveI : Q.LiesOver (Q.under P₀) := ⟨rfl⟩
  obtain ⟨P, hPQ, hP, hPover⟩ :=
    Q.exists_ideal_le_liesOver_of_le (p := 𝔭₀) (q := Q.under P₀) hle
  have hPcomap : P.comap (algebraMap P₀ B) = 𝔭₀ := hPover.over.symm
  have hPK : P = RingHom.ker π := hunique P hP hPcomap
  exact hPQ (by rw [hPK]; exact hb)

end Unique

end KerAbs

end CharpS10bB

end

theorem solution
    {P₀ : Type*} [CommRing P₀] {B : Type*} [CommRing B] [Algebra P₀ B]
    [Algebra.IsIntegral P₀ B] [Algebra.HasGoingDown P₀ B]
    {κ : Type*} [Field κ] (π : B →+* κ) (𝔭₀ : Ideal P₀) [𝔭₀.IsPrime]
    (hK : (RingHom.ker π).comap (algebraMap P₀ B) = 𝔭₀)
    (R : Subring B) (halg : ∀ p : P₀, algebraMap P₀ B p ∈ R)
    (hpres : ∀ b : B, ∃ r ∈ R, ∃ s ∈ R, π s ≠ 0 ∧ b * s = r)
    (hfree : ∀ r ∈ R, π r = 0 → ∃ c ∈ 𝔭₀, ∃ r' ∈ R, r = algebraMap P₀ B c * r')
    (hrad : ∀ (b : B) (n : ℕ), 0 < n → b ^ n ∈ 𝔭₀.map (algebraMap P₀ B) →
      b ∈ 𝔭₀.map (algebraMap P₀ B)) :
    RingHom.ker π = 𝔭₀.map (algebraMap P₀ B) := by
  apply le_antisymm
  · exact CharpS10bB.KerAbs.ker_le_map π 𝔭₀
      (fun P hP hPc => by
        haveI := hP
        exact CharpS10bB.KerAbs.prime_over_eq_ker π 𝔭₀ hK R halg hpres hfree P hPc)
      hrad
  · rw [Ideal.map_le_iff_le_comap, hK]

end S_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown
end P2MW
end

-- merged from Theorems/Thm_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ModularCurve.CharPModel.ker_eq_map_of_hasGoingDown
    {P₀ : Type*} [CommRing P₀] {B : Type*} [CommRing B] [Algebra P₀ B]
    [Algebra.IsIntegral P₀ B] [Algebra.HasGoingDown P₀ B]
    {κ : Type*} [Field κ] (π : B →+* κ) (𝔭₀ : Ideal P₀) [𝔭₀.IsPrime]
    (hK : (RingHom.ker π).comap (algebraMap P₀ B) = 𝔭₀)
    (R : Subring B) (halg : ∀ p : P₀, algebraMap P₀ B p ∈ R)
    (hpres : ∀ b : B, ∃ r ∈ R, ∃ s ∈ R, π s ≠ 0 ∧ b * s = r)
    (hfree : ∀ r ∈ R, π r = 0 → ∃ c ∈ 𝔭₀, ∃ r' ∈ R, r = algebraMap P₀ B c * r')
    (hrad : ∀ (b : B) (n : ℕ), 0 < n → b ^ n ∈ 𝔭₀.map (algebraMap P₀ B) →
      b ∈ 𝔭₀.map (algebraMap P₀ B)) :
    RingHom.ker π = 𝔭₀.map (algebraMap P₀ B) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown.solution

end
