module
public import Definitions.Def_AlgebraicGeometry_PolarisationPicZero
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import P2M.Sol.S_AlgebraicGeometry_Polarisation_inPicZero_tensorUnit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  AlgebraicGeometry.Polarisation

theorem AlgebraicGeometry.Polarisation.inPicZero_tensorUnit
    (k : Type) [Field k] [IsAlgClosed k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) :
    InPicZero f L (𝟙_ A.Modules) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Polarisation_inPicZero_tensorUnit.solution
