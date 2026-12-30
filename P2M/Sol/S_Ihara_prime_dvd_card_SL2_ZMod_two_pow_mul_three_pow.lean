module

public import Definitions.Def_SchurMultiplierTrivial
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.Data.Nat.Factorization.Induction
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.Tactic.LinearCombination
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow

set_option Elab.async false
set_option Elab.async true

section Inl_A3_EllStem

namespace Ihara
p2m_export "Ihara" "HasTrivialSchurMultiplier hasTrivialSchurMultiplier_of_subsingleton"
p2m_open "Ihara"

open Subgroup

open scoped commutatorElement

universe u

section Central

variable {E : Type*} [Group E]

end Central

section PerfectStem

variable {F E : Type u} [Group F] [Group E]

end PerfectStem

section Product

variable {F₁ F₂ E : Type u} [Group F₁] [Group F₂] [Group E]

variable (π : E →* F₁ × F₂) (hsurj : Function.Surjective π) (hcent : π.ker ≤ center E)

end Product

end Ihara

end Inl_A3_EllStem

section Inl_A3_SL2ZModFacts

namespace Ihara
p2m_export "Ihara" "HasTrivialSchurMultiplier hasTrivialSchurMultiplier_of_subsingleton"
p2m_open "Ihara"

open Matrix Polynomial

open scoped MatrixGroups

private theorem sl2coeZ_pow {R : Type*} [CommRing R] (A : SL(2, R)) (k : ℕ) :
    ((A ^ k : SL(2, R)) : Matrix (Fin 2) (Fin 2) R) = (A : Matrix (Fin 2) (Fin 2) R) ^ k :=
  rfl

private theorem sl2coeZ_one {R : Type*} [CommRing R] :
    ((1 : SL(2, R)) : Matrix (Fin 2) (Fin 2) R) = 1 := rfl

section CRT

variable (R S : Type*) [CommRing R] [CommRing S]

def slProdEquiv : SL(2, R × S) ≃* SL(2, R) × SL(2, S) where
  toFun := (SpecialLinearGroup.map (RingHom.fst R S)).prod (SpecialLinearGroup.map (RingHom.snd R S))
  invFun gh :=
    ⟨of fun i j => (((gh.1 : SL(2, R)) : Matrix (Fin 2) (Fin 2) R) i j,
        ((gh.2 : SL(2, S)) : Matrix (Fin 2) (Fin 2) S) i j), by
      have h1 := gh.1.prop
      have h2 := gh.2.prop
      rw [det_fin_two] at h1 h2 ⊢
      exact Prod.ext (by simpa using h1) (by simpa using h2)⟩
  left_inv g := Subtype.ext <| Matrix.ext fun _ _ => rfl
  right_inv gh := Prod.ext (Subtype.ext <| Matrix.ext fun _ _ => rfl)
    (Subtype.ext <| Matrix.ext fun _ _ => rfl)
  map_mul' := map_mul _

variable {R S} in

def slCongr (e : R ≃+* S) : SL(2, R) ≃* SL(2, S) where
  toFun := SpecialLinearGroup.map e.toRingHom
  invFun := SpecialLinearGroup.map e.symm.toRingHom
  left_inv _ := Subtype.ext <| Matrix.ext fun _ _ => e.symm_apply_apply _
  right_inv _ := Subtype.ext <| Matrix.ext fun _ _ => e.apply_symm_apply _
  map_mul' := map_mul _

noncomputable def slZModMulEquiv {a b : ℕ} (h : Nat.Coprime a b) :
    SL(2, ZMod (a * b)) ≃* SL(2, ZMod a) × SL(2, ZMod b) :=
  (slCongr (ZMod.chineseRemainder h)).trans (slProdEquiv (ZMod a) (ZMod b))

end CRT

section SmallPrimes

variable {R : Type*} [CommRing R]

theorem sq_eq_trace_smul_sub_one (A : SL(2, R)) :
    (A : Matrix (Fin 2) (Fin 2) R) * A = (Matrix.trace (A : Matrix (Fin 2) (Fin 2) R)) • (A : Matrix (Fin 2) (Fin 2) R) - 1 := by
  have hdet := A.prop
  rw [det_fin_two] at hdet
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.trace_fin_two] <;>
    first
    | ring1
    | linear_combination (-1 : R) * hdet

theorem pow_twelve_eq_one_of_sq_eq {A : Matrix (Fin 2) (Fin 2) R} {t : R}
    (ht : t = 0 ∨ t = 1 ∨ t = -1) (hA : A * A = t • A - 1) : A ^ 12 = 1 := by
  rcases ht with rfl | rfl | rfl
  · rw [zero_smul, zero_sub] at hA
    rw [show 12 = 2 * 6 from rfl, pow_mul, sq, hA]
    exact Even.neg_one_pow ⟨3, rfl⟩
  · rw [one_smul] at hA
    have h3 : A ^ 3 = -1 := by
      rw [pow_succ, sq, hA, sub_mul, one_mul, hA]; abel
    rw [show 12 = 3 * 4 from rfl, pow_mul, h3]
    exact Even.neg_one_pow ⟨2, rfl⟩
  · rw [neg_smul, one_smul] at hA
    have h3 : A ^ 3 = 1 := by
      rw [pow_succ, sq, hA, sub_mul, neg_mul, one_mul, hA]; abel
    rw [show 12 = 3 * 4 from rfl, pow_mul, h3, one_pow]

theorem pow_twelve_eq_one_SL2_ZMod {p : ℕ} (hp : p = 2 ∨ p = 3) (A : SL(2, ZMod p)) :
    A ^ 12 = 1 := by
  apply Subtype.ext
  rw [sl2coeZ_pow, sl2coeZ_one]
  refine pow_twelve_eq_one_of_sq_eq ?_ (sq_eq_trace_smul_sub_one A)
  generalize Matrix.trace (A : Matrix (Fin 2) (Fin 2) (ZMod p)) = t
  rcases hp with rfl | rfl
  · revert t; decide
  · revert t; decide

theorem pow_eq_one_of_map_castHom_eq_one {p n : ℕ} [Fact p.Prime] (hn : n ≠ 0)
    (H : SL(2, ZMod (p ^ n)))
    (hH : SpecialLinearGroup.map (ZMod.castHom (dvd_pow_self p hn) (ZMod p)) H = 1) :
    H ^ (p ^ (n - 1)) = 1 := by
  have hp : (p : ℕ).Prime := Fact.out
  haveI : NeZero (p ^ n) := ⟨pow_ne_zero n hp.ne_zero⟩
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := Nat.exists_eq_succ_of_ne_zero hn
  rw [Nat.add_sub_cancel]
  set 𝕄 := Matrix (Fin 2) (Fin 2) (ZMod (p ^ (k + 1)))

  have hentry : ∀ i j, ∃ c : ℕ, ((H : 𝕄) - 1) i j = (p : ZMod (p ^ (k + 1))) * c := by
    intro i j
    have hij := congrArg (fun M : SL(2, ZMod p) => (M : Matrix (Fin 2) (Fin 2) (ZMod p)) i j) hH
    simp only [SpecialLinearGroup.map, MonoidHom.coe_mk, OneHom.coe_mk, RingHom.mapMatrix_apply,
      Matrix.map_apply, SpecialLinearGroup.coe_one] at hij
    have h0 : ZMod.castHom (dvd_pow_self p (Nat.succ_ne_zero k)) (ZMod p) (((H : 𝕄) - 1) i j) = 0 := by
      rw [Matrix.sub_apply, map_sub, hij, sub_eq_zero]
      rcases eq_or_ne i j with rfl | hne
      · simp
      · simp [Matrix.one_apply_ne hne]
    rw [ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.natCast_eq_zero_iff] at h0
    obtain ⟨c, hc⟩ := h0
    refine ⟨c, ?_⟩
    rw [← ZMod.natCast_zmod_val (((H : 𝕄) - 1) i j), hc, Nat.cast_mul]
  choose X hX using hentry
  have hHX : (H : 𝕄) = 1 + (p : 𝕄) * of (fun i j => (X i j : ZMod (p ^ (k + 1)))) := by
    rw [← sub_eq_iff_eq_add', ← Matrix.diagonal_natCast]
    ext i j
    rw [hX i j, Matrix.diagonal_mul, of_apply]

  obtain ⟨Q, hQ⟩ : ∃ Q : ℤ[X],
      (1 + C (p : ℤ) * Polynomial.X) ^ p ^ k - 1 = ((p ^ (k + 1) : ℕ) : ℤ[X]) * Q := by
    have h := dvd_sub_pow_of_dvd_sub (p := p) (a := 1 + C (p : ℤ) * Polynomial.X) (b := 1)
      ⟨C 1 * Polynomial.X, by simp⟩ k
    rw [one_pow] at h
    obtain ⟨Q, hQ⟩ := h
    exact ⟨Q, by rw [hQ]; norm_cast⟩

  set Xm : 𝕄 := of fun i j => (X i j : ZMod (p ^ (k + 1)))
  have heval := congrArg (Polynomial.aeval (R := ℤ) Xm) hQ
  simp only [map_sub, map_pow, map_add, map_one, map_mul, aeval_X, map_natCast] at heval

  have hzero : ((p ^ (k + 1) : ℕ) : 𝕄) = 0 := by
    rw [← map_natCast (algebraMap (ZMod (p ^ (k + 1))) 𝕄), ZMod.natCast_self, map_zero]
  rw [hzero, zero_mul, sub_eq_zero, ← hHX] at heval
  exact Subtype.ext (by rw [sl2coeZ_pow, heval, sl2coeZ_one])

theorem pow_twelve_mul_eq_one_SL2_ZMod_prime_pow {p : ℕ} (hp : p = 2 ∨ p = 3) (n : ℕ)
    (g : SL(2, ZMod (p ^ n))) : g ^ (12 * p ^ n) = 1 := by
  haveI : Fact p.Prime := ⟨by rcases hp with rfl | rfl; exacts [Nat.prime_two, Nat.prime_three]⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  ·
    haveI : Subsingleton (ZMod (p ^ 0)) := ZMod.subsingleton_iff.mpr (pow_zero p)
    exact Subtype.ext (Subsingleton.elim _ _)
  · have h12 : SpecialLinearGroup.map (ZMod.castHom (dvd_pow_self p hn.ne') (ZMod p)) (g ^ 12) = 1 := by
      rw [map_pow, pow_twelve_eq_one_SL2_ZMod hp]
    have := pow_eq_one_of_map_castHom_eq_one hn.ne' (g ^ 12) h12
    rw [← pow_mul] at this
    rw [show 12 * p ^ n = 12 * p ^ (n - 1) * p by
      rw [mul_assoc, ← pow_succ, Nat.sub_add_cancel hn], pow_mul, this, one_pow]

theorem prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow_impl (a b : ℕ) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hdvd : ℓ ∣ Nat.card (SL(2, ZMod (2 ^ a * 3 ^ b)))) : ℓ = 2 ∨ ℓ = 3 := by
  haveI : Fact ℓ.Prime := ⟨hℓ⟩
  haveI : NeZero (2 ^ a * 3 ^ b) := ⟨by positivity⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' ℓ hdvd

  have hcop : Nat.Coprime (2 ^ a) (3 ^ b) := Nat.Coprime.pow _ _ (by norm_num)
  set e := slZModMulEquiv hcop
  have h1 : (e x).1 ^ (12 * 2 ^ a) = 1 := pow_twelve_mul_eq_one_SL2_ZMod_prime_pow (Or.inl rfl) a _
  have h2 : (e x).2 ^ (12 * 3 ^ b) = 1 := pow_twelve_mul_eq_one_SL2_ZMod_prime_pow (Or.inr rfl) b _
  have hex : e x ^ (12 * 2 ^ a * (12 * 3 ^ b)) = 1 := by
    refine Prod.ext ?_ ?_
    · rw [Prod.pow_fst, pow_mul, h1, one_pow, Prod.fst_one]
    · rw [Prod.pow_snd, pow_mul', h2, one_pow, Prod.snd_one]
  have hx' : x ^ (12 * 2 ^ a * (12 * 3 ^ b)) = 1 := by
    apply e.injective
    rw [map_pow, hex, map_one]
  have hord : ℓ ∣ 12 * 2 ^ a * (12 * 3 ^ b) := by
    rw [← hx]; exact orderOf_dvd_of_pow_eq_one hx'

  have h23 : ∀ {u : ℕ}, ℓ ∣ 12 * u → ℓ ∣ u ∨ ℓ = 2 ∨ ℓ = 3 := by
    intro u hu
    rcases (Nat.Prime.dvd_mul hℓ).mp hu with h | h
    · have h12 : ℓ ∣ 2 ^ 2 * 3 := by norm_num at h ⊢; exact h
      rcases (Nat.Prime.dvd_mul hℓ).mp h12 with h | h
      · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).mp
          (hℓ.dvd_of_dvd_pow h)))
      · exact Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_three).mp h))
    · exact Or.inl h
  rcases (Nat.Prime.dvd_mul hℓ).mp hord with h | h
  · rcases h23 h with h | h | h
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).mp (hℓ.dvd_of_dvd_pow h))
    · exact Or.inl h
    · exact Or.inr h
  · rcases h23 h with h | h | h
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_three).mp (hℓ.dvd_of_dvd_pow h))
    · exact Or.inl h
    · exact Or.inr h

end SmallPrimes

section LargePrimes

end LargePrimes

end Ihara

end Inl_A3_SL2ZModFacts

open scoped MatrixGroups in
theorem solution (a b : ℕ) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hdvd : ℓ ∣ Nat.card (SL(2, ZMod (2 ^ a * 3 ^ b)))) : ℓ = 2 ∨ ℓ = 3 :=
  Ihara.prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow_impl a b hℓ hdvd

end S_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow
end P2MW
end

-- merged from Theorems/Thm_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem Ihara.prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow (a b : ℕ) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hdvd : ℓ ∣ Nat.card (SL(2, ZMod (2 ^ a * 3 ^ b)))) : ℓ = 2 ∨ ℓ = 3 := by p2m_exact_reverting @_root_.P2MW.S_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow.solution

end
