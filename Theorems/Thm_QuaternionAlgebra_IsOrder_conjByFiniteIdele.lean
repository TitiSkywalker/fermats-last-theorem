module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_conjByFiniteIdele
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct Pointwise Quaternion
open IsDedekindDomain NumberField

theorem QuaternionAlgebra.IsOrder.conjByFiniteIdele
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : QuaternionAlgebra.IsOrder Λ) (β : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    QuaternionAlgebra.IsOrder (Submodule.conjByFiniteIdele Λ β) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_conjByFiniteIdele.solution
