module
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import Mathlib.Algebra.Category.Grp.AB
public import Mathlib.Algebra.Category.Grp.Ulift
public import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
public import Definitions.Def_AlgebraicGeometry_FppfCohomologyLES
public import Mathlib.Data.Fintype.Units
public import Mathlib.RingTheory.ClassGroup
public import Mathlib.RingTheory.PicardGroup
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_finite_fppfCohomology_of_shortExact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AlgebraicGeometry AlgebraicGeometry.Scheme CategoryTheory
universe u
theorem AlgebraicGeometry.Scheme.finite_fppfCohomology_of_shortExact
    (S : Scheme.{u}) {X : ShortComplex (Sheaf (smallFppfTopology S) Ab.{u + 1})}
    (hX : X.ShortExact) (n : ℕ)
    (h₁ : Finite (fppfCohomology S X.X₁ n)) (h₃ : Finite (fppfCohomology S X.X₃ n)) :
    Finite (fppfCohomology S X.X₂ n) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_finite_fppfCohomology_of_shortExact.solution
