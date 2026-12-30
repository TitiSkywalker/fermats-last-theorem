module
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import Mathlib.Algebra.Category.Grp.AB
public import Mathlib.Algebra.Category.Grp.Ulift
public import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_small_fppfCohomology_zero_of_small_sections
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Opposite AlgebraicGeometry AlgebraicGeometry.Scheme

universe v u

theorem AlgebraicGeometry.Scheme.small_fppfCohomology_zero_of_small_sections
    {S : Scheme.{u}} (F : Sheaf (smallFppfTopology S) Ab.{u + 1})
    [Small.{v} (F.1.obj (op (fppfTerminal S)))] :
    Small.{v} (fppfCohomology S F 0) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_small_fppfCohomology_zero_of_small_sections.solution
