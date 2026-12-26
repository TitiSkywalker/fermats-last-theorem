module
public import Definitions.Def_HeckeCharacter_FiniteOrder
public import Definitions.Def_DirichletCharacter_DirichletIdeleChar
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_DirichletCharacter_admitsModulus_dirichletIdeleChar

set_option autoImplicit false

set_option autoImplicit false

noncomputable section

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum WithZero
open Rat.HeightOneSpectrum NumberField.AdelicLevel RatIdele
open scoped Topology

namespace P124

local notation "𝔸ℚ" => AdeleRing (𝓞 ℚ) ℚ
local notation "𝔸ℚf" => FiniteAdeleRing (𝓞 ℚ) ℚ

attribute [local instance] RatIdele.fact_prime_of_mem_primeFactors

def finCongr (N : ℕ) : Set 𝔸ℚf :=
  {y | y ∈ integralFiniteAdeles (𝓞 ℚ) ℚ ∧ ∀ v : HeightOneSpectrum (𝓞 ℚ), natGenerator v ∣ N →
    Valued.v (y v - 1) ≤ Valued.v (((N : ℕ) : v.adicCompletion ℚ))}

def congrNhd (N : ℕ) : Set (𝔸ℚ)ˣ :=
  {x | (x : 𝔸ℚ).2 ∈ finCongr N ∧ ((x⁻¹ : (𝔸ℚ)ˣ) : 𝔸ℚ).2 ∈ integralFiniteAdeles (𝓞 ℚ) ℚ ∧ 0 < archCoord x}

variable {N : ℕ} {x : (𝔸ℚ)ˣ}

theorem valued_snd_eq_one (hx : x ∈ congrNhd N) (v : HeightOneSpectrum (𝓞 ℚ)) :
    Valued.v ((x : 𝔸ℚ).2 v) = 1 := by
  rw [valued_snd_eq, ordAt_eq_zero_of_le_one ((mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mp (hx.1.1 v))
    ((mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mp (hx.2.1 v))]
  rfl

theorem ρ_eq_one (hx : x ∈ congrNhd N) : ρ x = 1 :=
  ρ_eq_of_isNormalizer ⟨fun v => by rw [valued_snd_eq_one hx v, map_one],
    by rw [Rat.cast_one, mul_one]; exact hx.2.2⟩

theorem valued_natCast_eq_valued_pow (N : ℕ) [NeZero N] (p : ℕ) [hp : Fact p.Prime] :
    Valued.v (((N : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ))
      = Valued.v ((((p : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ)) ^ N.factorization p) := by
  set v := (primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩ with hv
  have hgen : natGenerator v = p := natGenerator_primesEquiv_symm ⟨p, hp.out⟩
  conv_lhs => rw [← Nat.ordProj_mul_ordCompl_eq_self N p]
  rw [Nat.cast_mul, map_mul, Nat.cast_pow]
  have hm : Valued.v (((N / p ^ N.factorization p : ℕ) : v.adicCompletion ℚ)) = 1 := by
    rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ)), valued_algebraMap_rat]
    refine valuation_natCast_of_not_dvd v ?_
    rw [hgen]
    exact Nat.not_dvd_ordCompl hp.out (NeZero.ne N)
  rw [hm, mul_one]

set_option maxHeartbeats 3200000 in

theorem toZModPow_unitPadicAt_eq_one {p : ℕ} [hp : Fact p.Prime] {k : ℕ} (hρ : ρ x = 1)
    (hv : Valued.v ((x : 𝔸ℚ).2 ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩) - 1)
      ≤ Valued.v ((((p : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ)) ^ k)) :
    PadicInt.toZModPow k (unitPadicAt p x) = 1 := by
  set v := (primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩ with hvdef
  set e := (PadicInt.adicCompletionIntegersEquiv (𝓞 ℚ) ⟨p, hp.out⟩).symm.toAlgEquiv.toRingEquiv with he
  have hp0 : ((p : ℕ) : v.adicCompletion ℚ) ≠ 0 := natCast_adicCompletion_ne_zero v hp.out.ne_zero
  have hpk0 : ((p : ℕ) : v.adicCompletion ℚ) ^ k ≠ 0 := pow_ne_zero _ hp0

  have hw : ((x : 𝔸ℚ).2 v - 1) * (((p : ℕ) : v.adicCompletion ℚ) ^ k)⁻¹ ∈ v.adicCompletionIntegers ℚ := by
    rw [mem_adicCompletionIntegers, map_mul, map_inv₀]
    exact mul_inv_le_one_of_le₀ hv zero_le'
  set w : v.adicCompletionIntegers ℚ := ⟨_, hw⟩ with hwdef
  have hunit : unitIntAt v x - 1 = ((p : ℕ) : v.adicCompletionIntegers ℚ) ^ k * w := by
    apply Subtype.ext
    show unitAt v x - 1 = (((p : ℕ) : v.adicCompletion ℚ)) ^ k * (((x : 𝔸ℚ).2 v - 1) * (((p : ℕ) : v.adicCompletion ℚ) ^ k)⁻¹)
    rw [mul_comm, inv_mul_cancel_right₀ hpk0]
    unfold unitAt
    rw [hρ, map_one, inv_one, mul_one]
  have hker : unitPadicAt p x - 1 ∈ RingHom.ker (PadicInt.toZModPow (p := p) k) := by
    rw [PadicInt.ker_toZModPow, Ideal.mem_span_singleton']
    refine ⟨e w, ?_⟩
    show e w * (p : ℤ_[p]) ^ k = e (unitIntAt v x) - 1
    rw [← map_one e, ← map_sub, hunit, map_mul, map_pow, map_natCast, mul_comm]
  rwa [RingHom.mem_ker, map_sub, map_one, sub_eq_zero] at hker

theorem unitResidue_eq_one_of_mem_congrNhd [NeZero N] (hx : x ∈ congrNhd N) : unitResidue N x = 1 := by
  apply (ZMod.equivPi N (NeZero.ne N)).injective
  rw [equivPi_unitResidue, map_one]
  funext p
  show PadicInt.toZModPow (N.factorization p) (unitPadicAt p x) = 1
  have hdvd : natGenerator ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, (fact_prime_of_mem_primeFactors p).out⟩) ∣ N := by
    rw [natGenerator_primesEquiv_symm]
    exact Nat.dvd_of_mem_primeFactors p.2
  refine toZModPow_unitPadicAt_eq_one (ρ_eq_one hx) ?_
  rw [← valued_natCast_eq_valued_pow N p]
  exact hx.1.2 _ hdvd

theorem valued_natCast_eq_exp_neg_idealMultiplicity (N : ℕ) [NeZero N] (v : HeightOneSpectrum (𝓞 ℚ)) :
    Valued.v (((N : ℕ) : v.adicCompletion ℚ))
      = exp (-(HeckeCharacter.idealMultiplicity ℚ v (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) : ℤ)) := by
  rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ)), valued_algebraMap_rat,
    show ((N : ℕ) : ℚ) = algebraMap (𝓞 ℚ) ℚ ((N : ℕ) : 𝓞 ℚ) from (map_natCast (algebraMap (𝓞 ℚ) ℚ) N).symm,
    valuation_of_algebraMap, intValuation_if_neg v (Nat.cast_ne_zero.mpr (NeZero.ne N))]
  rfl

theorem mem_congrNhd_of_modulus {N : ℕ} [NeZero N] {u : (𝔸ℚ)ˣ} (hu : (u : 𝔸ℚ).1 = 1)
    (hv : ∀ v : HeightOneSpectrum (𝓞 ℚ), Valued.v ((u : 𝔸ℚ).2 v) = 1 ∧
      Valued.v ((u : 𝔸ℚ).2 v - 1)
        ≤ exp (-(HeckeCharacter.idealMultiplicity ℚ v (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) : ℤ))) :
    u ∈ congrNhd N := by
  refine ⟨⟨fun v => (mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mpr (hv v).1.le, fun v _ => ?_⟩, fun v => ?_, ?_⟩
  · rw [valued_natCast_eq_exp_neg_idealMultiplicity]
    exact (hv v).2
  · rw [mem_adicCompletionIntegers]
    have h := valued_snd_inv_mul u v
    rw [(hv v).1, mul_one] at h
    exact h.le
  · unfold archCoord
    rw [hu, show (1 : InfiniteAdeleRing ℚ) Rat.infinitePlace = 1 from rfl, map_one]
    exact one_pos

section Thm

variable [NeZero N] (χ : DirichletCharacter ℂ N)

theorem admitsModulus_dirichletIdeleChar_port :
    HeckeCharacter.AdmitsModulus ℚ (DirichletCharacter.dirichletIdeleChar χ) (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) := fun _ hu hv =>
  DirichletCharacter.dirichletIdeleChar_eq_one_of_unitResidue_eq_one χ (unitResidue_eq_one_of_mem_congrNhd (mem_congrNhd_of_modulus hu hv))

end Thm

end P124

end

open NumberField IsDedekindDomain

theorem solution {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) :
    HeckeCharacter.AdmitsModulus ℚ χ.dirichletIdeleChar (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) :=
  P124.admitsModulus_dirichletIdeleChar_port χ
