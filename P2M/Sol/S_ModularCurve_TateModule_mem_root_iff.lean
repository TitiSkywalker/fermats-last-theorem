module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_EllipticCurve_TateModule
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_TateModule_mem_root_iff

set_option autoImplicit false

namespace TMIdentSol

theorem mem_iff (p : ℕ) (J : Type) [AddCommGroup J] [Module ModularCurve.HeckeAlg J]
    (x : ℕ → J) :
    x ∈ _root_.TateModule p J ↔ x ∈ ModularCurve.TateModule p J := by
  constructor
  · intro hx
    refine ⟨?_, fun n => ?_⟩
    · have h := (hx 0).1
      simpa using h
    · have h := (hx n).2
      rwa [natCast_zsmul] at h
  · intro hx n
    refine ⟨?_, ?_⟩
    · rw [natCast_zsmul]
      exact ModularCurve.TateModule.pow_smul_apply hx n
    · rw [natCast_zsmul]
      exact hx.2 n

end TMIdentSol

theorem solution (p : ℕ) (J : Type) [AddCommGroup J] [Module ModularCurve.HeckeAlg J]
    (x : ℕ → J) :
    x ∈ TateModule p J ↔ x ∈ ModularCurve.TateModule p J :=
  TMIdentSol.mem_iff p J x
