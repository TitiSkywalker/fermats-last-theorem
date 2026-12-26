module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_FLTPrelim_CofixedLine
public import P2M.Util
public import P2M.Sol.S_FreyPackage_frey_no_cofixed_small
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
open CuspForm ModularFormClass UpperHalfPlane
theorem FreyPackage.frey_no_cofixed_small (P : FreyPackage) (hp : P.p = 5 ∨ P.p = 7 ∨ P.p = 13) : ¬ HasGaloisStableCofixedLine (K := AlgebraicClosure ℚ) ℚ P.freyCurve P.p := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_frey_no_cofixed_small.solution
