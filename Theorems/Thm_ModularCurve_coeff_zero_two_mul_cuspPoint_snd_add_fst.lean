module
public import Mathlib
public import Definitions.Def_ModularCurve_TateSlots
public import Definitions.Def_ModularCurve_KatzLevelPCusps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_coeff_zero_two_mul_cuspPoint_snd_add_fst
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.coeff_zero_two_mul_cuspPoint_snd_add_fst
    (L : Type) [Field L] (N : ℕ) [NeZero N] (ξ : Lˣ) (hξ : IsPrimitiveRoot (ξ : L) N)
    (v : Fin 2 → ZMod N) (hv : v ≠ 0) :
    (2 * (ModularCurve.cuspPoint L N ξ v).2 + (ModularCurve.cuspPoint L N ξ v).1).coeff 0 =
      if v 1 = 0 then ((ξ ^ (v 0).val : Lˣ) : L) * (1 + ((ξ ^ (v 0).val : Lˣ) : L)) * ((1 - ((ξ ^ (v 0).val : Lˣ) : L))⁻¹) ^ 3
      else 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_coeff_zero_two_mul_cuspPoint_snd_add_fst.solution
