module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_AdelicKernel
public import Definitions.Def_AutomorphicForm_CanonicalTruncationDomain
public import Definitions.Def_AutomorphicForm_GeometricRemainder
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_EtaFamily
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_AutomorphicForm_SlabProfile
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_AutomorphicForm_ArchKFinite
public import Definitions.Def_AutomorphicForm_ResidualSpan
public import Definitions.Def_NumberField_NormPowChar
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem AutomorphicForm.exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem
    {Kc : Type*} [Group Kc] [TopologicalSpace Kc] [IsTopologicalGroup Kc] [CompactSpace Kc] [T2Space Kc]
    [SecondCountableTopology Kc] [MeasurableSpace Kc] [BorelSpace Kc]
    (μ : Measure Kc) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [μ.IsOpenPosMeasure]
    (E : Submodule ℂ (Kc → ℂ)) [FiniteDimensional ℂ E]
    (hEc : ∀ v ∈ E, Continuous v)
    (hEr : ∀ k : Kc, ∀ v ∈ E, (fun x => v (x * k)) ∈ E)
    (hEl : ∀ k : Kc, ∀ v ∈ E, (fun x => v (k * x)) ∈ E)
    (hEs : ∀ v ∈ E, (fun x => conj (v x⁻¹)) ∈ E) :
    ∃ e : Kc → ℂ, Continuous e ∧ (fun k => e k⁻¹) ∈ E ∧
      (∀ k : Kc, e k⁻¹ = conj (e k)) ∧
      (∀ k : Kc, ∫ k', e k' * e (k'⁻¹ * k) ∂μ = e k) ∧
      (∀ v ∈ E, ∀ x : Kc, ∫ k, e k * v (x * k) ∂μ = v x) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem.solution
