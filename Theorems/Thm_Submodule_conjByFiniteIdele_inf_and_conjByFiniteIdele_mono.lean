module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_Submodule_FiniteAdeleBox
public import P2M.Util
public import P2M.Sol.S_Submodule_conjByFiniteIdele_inf_and_conjByFiniteIdele_mono
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.instAlgebraRatAdicCompletion IsDedekindDomain.HeightOneSpectrum.instModuleRatAdicCompletion
attribute [-simp] Submodule.finiteAdeleEvalAt_tmul

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open IsDedekindDomain NumberField QuaternionAlgebra

theorem Submodule.conjByFiniteIdele_inf_and_conjByFiniteIdele_mono
    {a b : ℚ} (Λ Λ' : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsOrder Λ) (hΛ' : IsOrder Λ')
    (g : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    Submodule.conjByFiniteIdele (Λ ⊓ Λ') g = Submodule.conjByFiniteIdele Λ g ⊓ Submodule.conjByFiniteIdele Λ' g ∧
    (Λ ≤ Λ' → Submodule.conjByFiniteIdele Λ g ≤ Submodule.conjByFiniteIdele Λ' g) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_conjByFiniteIdele_inf_and_conjByFiniteIdele_mono.solution
