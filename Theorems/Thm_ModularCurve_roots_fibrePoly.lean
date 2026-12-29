module
public import Mathlib
public import Definitions.Def_ModularCurve_FibrePoly
public import P2M.Util
public import P2M.Sol.S_ModularCurve_roots_fibrePoly
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial
theorem ModularCurve.roots_fibrePoly {k : Type*} [Field k] {ℓ : ℕ} [Fact ℓ.Prime]
    [CharP k ℓ] [PerfectRing k ℓ] (data : ModularCurve.ModularPolynomialData ℓ)
    (hK : ModularCurve.KroneckerCongruence ℓ data) (a : k) :
    (ModularCurve.fibrePoly data.Φ a).roots =
      {a ^ ℓ} + ℓ • {(frobeniusEquiv k ℓ).symm a} := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_roots_fibrePoly.solution
