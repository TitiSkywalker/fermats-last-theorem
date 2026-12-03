import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib
import P2M.Sol.S_LinearMap_exists_int_forall_apply_ne

namespace P2MW.S_LinearMap_exists_int_forall_apply_notMem

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

theorem solution
    {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V] {r : ℕ} {ι : Type*}
    (S : Finset ι) (f : ι → (Fin r → K) →ₗ[K] V) (W : ι → Submodule K V)
    (h : ∀ t ∈ S, ∃ c : Fin r → K, f t c ∉ W t) :
    ∃ c : Fin r → ℤ, ∀ t ∈ S, f t (fun i => (c i : K)) ∉ W t := by
  classical

  have hφ : ∀ t ∈ S, ∃ φ : Module.Dual K V, φ ∘ₗ f t ≠ 0 ∧ (W t).map φ = ⊥ := by
    intro t ht
    obtain ⟨c₀, hc₀⟩ := h t ht
    obtain ⟨φ, hφ0, hφW⟩ := (W t).exists_dual_map_eq_bot_of_notMem hc₀ inferInstance
    exact ⟨φ, fun h0 => hφ0 (by simpa using LinearMap.congr_fun h0 c₀), hφW⟩
  choose! φ hφne hφW using hφ

  obtain ⟨c, hc⟩ := LinearMap.exists_int_forall_apply_ne S (fun t => φ t ∘ₗ f t) (fun _ => 0) hφne
  refine ⟨c, fun t ht hmem => hc t ht ?_⟩
  have hz : φ t (f t (fun i => (c i : K))) ∈ (W t).map (φ t) := Submodule.mem_map_of_mem hmem
  rw [hφW t ht, Submodule.mem_bot] at hz
  simpa using hz

end S_LinearMap_exists_int_forall_apply_notMem
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_int_forall_apply_notMem.lean
section
set_option autoImplicit false

theorem LinearMap.exists_int_forall_apply_notMem
    {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V] {r : ℕ} {ι : Type*}
    (S : Finset ι) (f : ι → (Fin r → K) →ₗ[K] V) (W : ι → Submodule K V)
    (h : ∀ t ∈ S, ∃ c : Fin r → K, f t c ∉ W t) :
    ∃ c : Fin r → ℤ, ∀ t ∈ S, f t (fun i => (c i : K)) ∉ W t := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_int_forall_apply_notMem.solution

end
