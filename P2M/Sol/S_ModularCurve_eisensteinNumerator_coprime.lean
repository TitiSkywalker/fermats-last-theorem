module
public import Definitions.Def_ModularCurve_ModularUnit
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_eisensteinNumerator_coprime

open ModularCurve

theorem solution (p : ℕ) (hp : p ≠ 0) : (eisensteinNumerator p).Coprime p := by
  refine Nat.Coprime.coprime_dvd_left (eisensteinNumerator_dvd p) ?_
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp
  rw [Nat.succ_sub_one, Nat.succ_eq_add_one]
  exact Nat.coprime_self_add_right.mpr (Nat.coprime_one_right k)
