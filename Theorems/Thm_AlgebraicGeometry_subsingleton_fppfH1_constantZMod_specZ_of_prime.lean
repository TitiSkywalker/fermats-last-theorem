module
public import Definitions.Def_AlgebraicGeometry_FppfKummerProp17
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_subsingleton_fppfH1_constantZMod_specZ_of_prime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] Algebra.DescentCofaces.i₁_apply Algebra.DescentCofaces.i₂_apply Algebra.DescentCofaces.c₁₂_tmul Algebra.DescentCofaces.c₂₃_tmul Algebra.DescentCofaces.c₁₃_tmul
open CategoryTheory Abelian Limits AlgebraicGeometry
theorem AlgebraicGeometry.subsingleton_fppfH1_constantZMod_specZ_of_prime (p : ℕ) [Fact p.Prime] :
    Subsingleton (FppfCohomologyLES.FppfH
      (FppfKummerSES.sheafULift.{0}.obj
        (FppfRepresentableGroupSchemeSheaf.constantZModSheaf.{0} p)) 1) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_subsingleton_fppfH1_constantZMod_specZ_of_prime.solution
