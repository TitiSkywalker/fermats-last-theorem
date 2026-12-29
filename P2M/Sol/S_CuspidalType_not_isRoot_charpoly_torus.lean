module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspidalType_not_isRoot_charpoly_torus

set_option autoImplicit false

open Polynomial CuspidalType
set_option maxHeartbeats 1600000

namespace Ws23NV3

open Polynomial CuspidalType

variable (q : ℕ) [Fact q.Prime]

theorem coe_torus (α : (GaloisField q 2)ˣ) :
    ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) =
      LinearMap.toMatrix (quadBasis q) (quadBasis q) (Algebra.lmul (ZMod q) (GaloisField q 2) (α : GaloisField q 2)) :=
  rfl

theorem lmul_apply' (x y : GaloisField q 2) : Algebra.lmul (ZMod q) (GaloisField q 2) x y = x * y := rfl

end Ws23NV3

namespace Ws23NV3

open Polynomial CuspidalType

variable (q : ℕ) [Fact q.Prime]

theorem main_d {α : (GaloisField q 2)ˣ}
    (hα : (α : GaloisField q 2) ∉ Set.range (algebraMap (ZMod q) (GaloisField q 2))) (x : ZMod q) :
    ¬ ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)).charpoly.IsRoot x := by
  intro hx
  rw [coe_torus, LinearMap.charpoly_toMatrix] at hx
  have hev := (Module.End.hasEigenvalue_iff_isRoot_charpoly
    (Algebra.lmul (ZMod q) (GaloisField q 2) (α : GaloisField q 2)) x).mpr hx
  obtain ⟨v, hv⟩ := hev.exists_hasEigenvector
  have h1 : (α : GaloisField q 2) * v = algebraMap (ZMod q) (GaloisField q 2) x * v := by
    rw [← Algebra.smul_def, ← lmul_apply' q]
    exact hv.apply_eq_smul
  exact hα ⟨x, (mul_right_cancel₀ hv.2 h1).symm⟩

end Ws23NV3

open Polynomial CuspidalType in
theorem solution (q : ℕ) [Fact q.Prime] {α : (GaloisField q 2)ˣ}
    (hα : (α : GaloisField q 2) ∉ Set.range (algebraMap (ZMod q) (GaloisField q 2))) (x : ZMod q) :
    ¬ ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)).charpoly.IsRoot x :=
  Ws23NV3.main_d q hα x
