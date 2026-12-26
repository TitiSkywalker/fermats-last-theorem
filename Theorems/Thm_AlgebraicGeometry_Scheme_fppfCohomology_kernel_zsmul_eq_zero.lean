module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import Definitions.Def_AlgebraicGeometry_FppfCohomologyLES
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_fppfCohomology_kernel_zsmul_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.Scheme

theorem AlgebraicGeometry.Scheme.fppfCohomology_kernel_zsmul_eq_zero
    (G : Sheaf (smallFppfTopology specInt) Ab.{1}) (n : ℤ) (k : ℕ)
    (x : fppfCohomology specInt (kernel (n • 𝟙 G)) k) : n • x = 0 := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_fppfCohomology_kernel_zsmul_eq_zero.solution
