module
public import Definitions.Def_AlgebraicGeometry_ThetaReframe
public import P2M.Sol.S_AlgebraicGeometry_FramedPolarisedAbelianScheme_IsReframe_isUnit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
open scoped BigOperators

attribute [local instance] MvPolynomial.gradedAlgebra

