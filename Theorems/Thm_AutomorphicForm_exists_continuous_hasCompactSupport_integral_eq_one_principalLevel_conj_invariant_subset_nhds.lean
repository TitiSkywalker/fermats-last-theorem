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
public import P2M.Sol.S_AutomorphicForm_exists_continuous_hasCompactSupport_integral_eq_one_principalLevel_conj_invariant_subset_nhds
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

theorem AutomorphicForm.exists_continuous_hasCompactSupport_integral_eq_one_principalLevel_conj_invariant_subset_nhds
    (K : Type) [Field K] [NumberField K] (N : Ideal (𝓞 K)) (hN : N ≠ ⊥)
    (U : Set (AdelicGL2 (𝓞 K) K)) (hU : U ∈ nhds (1 : AdelicGL2 (𝓞 K) K)) :
    ∃ f : AdelicGL2 (𝓞 K) K → ℂ, Continuous f ∧ HasCompactSupport f ∧
      (∀ x, ((f x).re : ℂ) = f x ∧ 0 ≤ (f x).re) ∧
      (∫ x, f x ∂(adelicGLHaar (Fin 2) (𝓞 K) K) = 1) ∧
      (∀ u ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, ∀ y : AdelicGL2 (𝓞 K) K, f (u * y) = f y) ∧
      (∀ (w : InfinitePlace K) (k : rowIsometrySubgroup₀ w.Completion) (y : AdelicGL2 (𝓞 K) K),
        f (rowIsometryInclAt₀ K w k * y * (rowIsometryInclAt₀ K w k)⁻¹) = f y) ∧
      (∀ x : AdelicGL2 (𝓞 K) K, f x ≠ 0 →
        ∃ a u : AdelicGL2 (𝓞 K) K, a ∈ U ∧ glFin (𝓞 K) K a = 1 ∧
          u ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K ∧ x = a * u) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_continuous_hasCompactSupport_integral_eq_one_principalLevel_conj_invariant_subset_nhds.solution
