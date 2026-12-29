module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_QuaternionAlgebra_ClassSetHecke
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_exists_relIndex_map_mulLeft_localBox_eq_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions

set_option autoImplicit false
open scoped Quaternion TensorProduct NumberField Pointwise
open QuaternionAlgebra IsDedekindDomain NumberField

theorem QuaternionAlgebra.IsOrder.exists_relIndex_map_mulLeft_localBox_eq_pow
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ)
    (v : HeightOneSpectrum (𝓞 ℚ)) {ℓ : ℕ} (hℓ : ℓ.Prime) (hv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (g : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (hg : g ∈ Submodule.localBox Λ v) (hgu : IsUnit g) :
    ∃ f : ℕ, ((Submodule.localBox Λ v).map (AddMonoidHom.mulLeft g)).relIndex (Submodule.localBox Λ v) = ℓ ^ f := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_exists_relIndex_map_mulLeft_localBox_eq_pow.solution
