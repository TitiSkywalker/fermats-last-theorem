module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsPrimitiveRoot_existsUnique_eq_pow_val

set_option autoImplicit false
open scoped IntermediateField Pointwise

theorem solution
    {R ι : Type*} [CommRing R] [IsDomain R] {ζ : Rˣ} {p : ℕ} [NeZero p] (hζ : IsPrimitiveRoot ζ p) (f : ι → Rˣ) (hf : ∀ i, f i ^ p = 1) :
    ∃! c : ι → ZMod p, ∀ i, f i = ζ ^ (c i).val := by
  have hex : ∀ i, ∃ k : ℕ, k < p ∧ ζ ^ k = f i := fun i =>
    hζ.eq_pow_of_mem_rootsOfUnity (by rw [mem_rootsOfUnity]; exact hf i)
  choose k hk hkf using hex
  refine ⟨fun i => (k i : ZMod p), fun i => ?_, fun c' hc' => ?_⟩
  · rw [ZMod.val_natCast_of_lt (hk i), hkf]
  · funext i
    have h := hc' i
    rw [← hkf i] at h
    have hv : (c' i).val = k i :=
      (hζ.pow_inj (ZMod.val_lt _) (hk i) h.symm)
    rw [← hv, ZMod.natCast_zmod_val]

end S_IsPrimitiveRoot_existsUnique_eq_pow_val
end P2MW
end

-- merged from Theorems/Thm_IsPrimitiveRoot_existsUnique_eq_pow_val.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem IsPrimitiveRoot.existsUnique_eq_pow_val
    {R ι : Type*} [CommRing R] [IsDomain R] {ζ : Rˣ} {p : ℕ} [NeZero p] (hζ : IsPrimitiveRoot ζ p) (f : ι → Rˣ) (hf : ∀ i, f i ^ p = 1) :
    ∃! c : ι → ZMod p, ∀ i, f i = ζ ^ (c i).val := by p2m_exact_reverting @_root_.P2MW.S_IsPrimitiveRoot_existsUnique_eq_pow_val.solution

end
