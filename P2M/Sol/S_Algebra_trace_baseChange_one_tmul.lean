module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_trace_baseChange_one_tmul

open scoped TensorProduct

namespace Ws10Flat

section
variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] (S : Type*) [CommRing S] [Algebra A S]

theorem trace_baseChange_one_tmul [Module.Free A B] [Module.Finite A B] (x : B) :
    Algebra.trace S (S ⊗[A] B) (1 ⊗ₜ x) = algebraMap A S (Algebra.trace A B x) := by
  rw [Algebra.trace_apply, Algebra.trace_apply, ← LinearMap.trace_baseChange]
  congr 1
  refine TensorProduct.AlgebraTensorModule.ext fun s y => ?_
  change (1 ⊗ₜ[A] x) * (s ⊗ₜ[A] y) = LinearMap.baseChange S (Algebra.lmul A B x) (s ⊗ₜ[A] y)
  rw [LinearMap.baseChange_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul]
  rfl

end

end Ws10Flat

theorem solution {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] (S : Type*) [CommRing S] [Algebra A S]
    [Module.Free A B] [Module.Finite A B] (x : B) :
    Algebra.trace S (TensorProduct A S B) (1 ⊗ₜ[A] x) = algebraMap A S (Algebra.trace A B x) :=
  Ws10Flat.trace_baseChange_one_tmul S x

end S_Algebra_trace_baseChange_one_tmul
end P2MW
end

-- merged from Theorems/Thm_Algebra_trace_baseChange_one_tmul.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open scoped TensorProduct

theorem Algebra.trace_baseChange_one_tmul {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] (S : Type*) [CommRing S] [Algebra A S]
    [Module.Free A B] [Module.Finite A B] (x : B) :
    Algebra.trace S (TensorProduct A S B) (1 ⊗ₜ[A] x) = algebraMap A S (Algebra.trace A B x) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_trace_baseChange_one_tmul.solution

end
