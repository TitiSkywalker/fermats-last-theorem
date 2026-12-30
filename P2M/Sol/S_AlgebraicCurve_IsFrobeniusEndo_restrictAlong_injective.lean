module
public import Definitions.Def_AlgebraicCurve_FrobeniusEndo
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Mathlib.RingTheory.Norm.Basic
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_IsFrobeniusEndo_restrictAlong_injective

open AlgebraicCurve

private theorem _root_.ValuationSubring.pow_mem_iff' {F : Type*} [Field F]
    (A : ValuationSubring F) {n : ℕ} (hn : n ≠ 0) (x : F) :
    x ^ n ∈ A ↔ x ∈ A := by
  refine ⟨fun hxn => ?_, fun hx => pow_mem hx n⟩
  rcases A.mem_or_inv_mem x with hx | hxi
  · exact hx
  · rcases eq_or_ne x 0 with rfl | hx0
    · exact zero_mem A
    · have hkey : x = x ^ n * (x⁻¹) ^ (n - 1) := by
        rw [inv_pow, eq_comm, mul_inv_eq_iff_eq_mul₀ (pow_ne_zero _ hx0), ← pow_succ']
        congr 1; omega
      rw [hkey]; exact mul_mem hxn (pow_mem hxi _)

p2m_alias "P2MW.S_AlgebraicCurve_IsFrobeniusEndo_restrictAlong_injective.ValuationSubring.pow_mem_iff'" "ValuationSubring.pow_mem_iff'"
