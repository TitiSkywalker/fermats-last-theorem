module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_FramedPolarisedAbelianScheme
public import Definitions.Def_AlgebraicGeometry_ModulesSectionsTensorV2
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackLocalSection
public import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_ProjPresentation_exists_mem_isFrameOn
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

attribute [local instance] MvPolynomial.gradedAlgebra

theorem AlgebraicGeometry.Scheme.Modules.ProjPresentation.exists_mem_isFrameOn
    {R : Type u} [CommRing R] {X : Scheme.{u}} {f : X ⟶ Spec (CommRingCat.of R)} {M : X.Modules} {N : ℕ}
    (𝔓 : Scheme.Modules.ProjPresentation M f N) (x : ↥X) :
    ∃ (i : Fin (N + 1)) (U : X.Opens), x ∈ U ∧ Scheme.Modules.IsFrameOn (𝔓.σ i) U := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_ProjPresentation_exists_mem_isFrameOn.solution
