module
public import Definitions.Def_Submodule_LocalBox
public import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
public import P2M.Util
public import P2M.Sol.S_Submodule_finiteAdeleEvalAt_finiteIdeleDiagonal_inv_mul_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct
open IsDedekindDomain NumberField

theorem Submodule.finiteAdeleEvalAt_finiteIdeleDiagonal_inv_mul_eq_one
    {D : Type*} [Ring D] [Algebra ℚ D] (w : HeightOneSpectrum (𝓞 ℚ)) (γ : Dˣ)
    (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hg : Submodule.finiteAdeleEvalAt D w (g : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = (γ : D) ⊗ₜ[ℚ] (1 : w.adicCompletion ℚ)) :
    Submodule.finiteAdeleEvalAt D w
      (((Submodule.finiteIdeleDiagonal D γ)⁻¹ * g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1 := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finiteAdeleEvalAt_finiteIdeleDiagonal_inv_mul_eq_one.solution
