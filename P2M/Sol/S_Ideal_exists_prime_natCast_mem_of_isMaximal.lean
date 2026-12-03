import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.Algebra.Category.Ring.Basic
import Mathlib.Algebra.Category.Grp.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Units.Opposite
import Mathlib.Order.Filter.EventuallyConst
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Directed
import Mathlib.Algebra.Group.Pointwise.Set.Card
import Mathlib.Data.Fintype.Order
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Logic.Encodable.Pi
import Mathlib.Analysis.BoxIntegral.Box.Basic
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Bochner.L1
import Mathlib.RingTheory.Int.Basic
import Mathlib.Data.Nat.Prime.Int
import P2M.Util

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

-- merged from Theorems/Thm_Ideal_exists_prime_natCast_mem_of_isMaximal.lean
section
theorem Ideal.exists_prime_natCast_mem_of_isMaximal {T : Type*} [CommRing T] [Module.Finite ℤ T] (𝔪 : Ideal T) (h𝔪 : 𝔪.IsMaximal) : ∃ p : ℕ, p.Prime ∧ (p : T) ∈ 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_prime_natCast_mem_of_isMaximal.solution

end
