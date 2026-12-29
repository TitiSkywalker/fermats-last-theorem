module
public import Definitions.Def_AlgebraicGeometry_FppfKummerProp17
public import Definitions.Def_AlgebraicGeometry_FppfAmitsurTrivial
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_fppfAmitsurTrivial_gmAbelianSheafLifted
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open CategoryTheory AlgebraicGeometry
theorem AlgebraicGeometry.Scheme.fppfAmitsurTrivial_gmAbelianSheafLifted
    (A : Type) [CommRing A] [Module.FaithfullyFlat ℤ A] :
    Scheme.FppfAmitsurTrivial FppfKummerSES.GmAbelianSheafLifted.{0} A := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_fppfAmitsurTrivial_gmAbelianSheafLifted.solution
