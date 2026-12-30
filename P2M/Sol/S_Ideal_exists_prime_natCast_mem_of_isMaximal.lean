module

public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.RingTheory.Ideal.MinimalPrime.Localization
public import Mathlib.RingTheory.Ideal.AssociatedPrime.Localization
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Algebra.Algebra.Tower
public import Mathlib.RingTheory.HopkinsLevitzki
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.RingTheory.Noetherian.Basic
public import P2M.Util
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.RingTheory.Ideal.Maximal
public import Mathlib.Data.Nat.Prime.Defs

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Ideal_exists_prime_natCast_mem_of_isMaximal

open Ideal

theorem solution {T : Type*} [CommRing T] [Module.Finite ℤ T] (𝔪 : Ideal T) (h𝔪 : 𝔪.IsMaximal) : ∃ p : ℕ, p.Prime ∧ (p : T) ∈ 𝔪 := by
  classical
  haveI := h𝔪
  haveI : Algebra.IsIntegral ℤ T := inferInstance
  have hmax : (𝔪.comap (algebraMap ℤ T)).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal 𝔪
  set P := 𝔪.comap (algebraMap ℤ T) with hP
  obtain ⟨n, hn⟩ : ∃ n : ℤ, P = Ideal.span {n} :=
    ⟨Submodule.IsPrincipal.generator P, (Ideal.span_singleton_generator P).symm⟩
  have hn0 : n ≠ 0 := by
    rintro rfl
    have hbot : P = ⊥ := by simpa using hn
    exact Ring.ne_bot_of_isMaximal_of_not_isField hmax Int.not_isField hbot
  have hprime : Prime n := (Ideal.span_singleton_prime hn0).mp (hn ▸ hmax.isPrime)
  refine ⟨n.natAbs, Int.prime_iff_natAbs_prime.mp hprime, ?_⟩
  have hmemP : (n.natAbs : ℤ) ∈ P := by
    rw [hn, Ideal.mem_span_singleton]
    exact Int.dvd_natAbs_self
  have := Ideal.mem_comap.mp hmemP
  simpa using this

end S_Ideal_exists_prime_natCast_mem_of_isMaximal
end P2MW
end

-- merged from Theorems/Thm_Ideal_exists_prime_natCast_mem_of_isMaximal.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ideal.exists_prime_natCast_mem_of_isMaximal {T : Type*} [CommRing T] [Module.Finite ℤ T] (𝔪 : Ideal T) (h𝔪 : 𝔪.IsMaximal) : ∃ p : ℕ, p.Prime ∧ (p : T) ∈ 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_prime_natCast_mem_of_isMaximal.solution

end
