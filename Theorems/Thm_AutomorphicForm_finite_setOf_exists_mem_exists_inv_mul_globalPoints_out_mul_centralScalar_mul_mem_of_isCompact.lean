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
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_finite_setOf_exists_mem_exists_inv_mul_globalPoints_out_mul_centralScalar_mul_mem_of_isCompact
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

theorem AutomorphicForm.finite_setOf_exists_mem_exists_inv_mul_globalPoints_out_mul_centralScalar_mul_mem_of_isCompact
    (K : Type) [Field K] [NumberField K]
    (C Cx Cy : Set (AdelicGL2 (𝓞 K) K)) (hC : IsCompact C) (hCx : IsCompact Cx) (hCy : IsCompact Cy) :
    {q : GL (Fin 2) K ⧸ Subgroup.center (GL (Fin 2) K) |
        ∃ x ∈ Cx, ∃ y ∈ Cy, ∃ z : (AdeleRing (𝓞 K) K)ˣ,
          x⁻¹ * AutomorphicForm.globalPoints (𝓞 K) K q.out *
            (AutomorphicForm.centralScalar (𝓞 K) K z * y) ∈ C}.Finite := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_finite_setOf_exists_mem_exists_inv_mul_globalPoints_out_mul_centralScalar_mul_mem_of_isCompact.solution
