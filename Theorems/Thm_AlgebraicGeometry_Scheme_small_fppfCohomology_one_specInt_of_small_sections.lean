module
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_small_fppfCohomology_one_specInt_of_small_sections
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Opposite AlgebraicGeometry AlgebraicGeometry.Scheme

theorem AlgebraicGeometry.Scheme.small_fppfCohomology_one_specInt_of_small_sections
    (F : Sheaf (smallFppfTopology specInt) Ab.{1})
    [∀ U : specInt.Fppf, Small.{0} (F.1.obj (op U))] :
    Small.{0} (fppfCohomology specInt F 1) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_small_fppfCohomology_one_specInt_of_small_sections.solution
