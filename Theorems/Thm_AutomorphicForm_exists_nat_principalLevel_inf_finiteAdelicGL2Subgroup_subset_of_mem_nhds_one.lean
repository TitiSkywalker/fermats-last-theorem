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
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_nat_principalLevel_inf_finiteAdelicGL2Subgroup_subset_of_mem_nhds_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

p2m_open "MeasureTheory NumberField NumberField.AdelicLevel~exists_finset_forall_mem_of_valued_sub_le_of_mem_nhds_one NumberField.AdelicBox NumberField.AdelicHaar"
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

open Topology in

theorem AutomorphicForm.exists_nat_principalLevel_inf_finiteAdelicGL2Subgroup_subset_of_mem_nhds_one
    (K : Type) [Field K] [NumberField K]
    (V : Set (AdelicGL2 (𝓞 K) K)) (_hV : V ∈ 𝓝 (1 : AdelicGL2 (𝓞 K) K)) :
    ∃ m : ℕ, ((principalLevel (𝓞 K) K (Ideal.span {((m + 1 : ℕ) : 𝓞 K)}) ⊓ finiteAdelicGL2Subgroup K :
        Subgroup (AdelicGL2 (𝓞 K) K)) : Set (AdelicGL2 (𝓞 K) K)) ⊆ V := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_nat_principalLevel_inf_finiteAdelicGL2Subgroup_subset_of_mem_nhds_one.solution
