module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspidalType_torus_injective

set_option autoImplicit false

p2m_open "Polynomial CuspidalType P2MW.S_CuspidalType_torus_injective.CuspidalType"

namespace CuspidalType
p2m_export "CuspidalType" "GL2 scalarElem quadBasis torus"
namespace TorusAPI
p2m_open "CuspidalType"

variable (q : ℕ) [Fact q.Prime]

theorem coe_torus (α : (GaloisField q 2)ˣ) :
    ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) =
      LinearMap.toMatrix (quadBasis q) (quadBasis q) (Algebra.lmul (ZMod q) (GaloisField q 2) (α : GaloisField q 2)) :=
  rfl

theorem torus_injective : Function.Injective (torus q) := by
  intro α β h
  apply Units.ext
  have h1 := congrArg (fun g : GL2 q => (g : Matrix (Fin 2) (Fin 2) (ZMod q))) h
  simp only [coe_torus] at h1
  exact Algebra.lmul_injective ((LinearMap.toMatrix (quadBasis q) (quadBasis q)).injective h1)

variable {q}

end CuspidalType.TorusAPI

theorem solution (q : ℕ) [Fact q.Prime] : Function.Injective (torus q) :=
  CuspidalType.TorusAPI.torus_injective q
