module
public import Definitions.Def_AlgebraicGeometry_FppfKummerCalculus
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_fppf_natCard_H1_muP_eq_natCard_H0_muP_of_pic_trivial
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open CategoryTheory Abelian Limits AlgebraicGeometry
open FppfCohomologyLES FppfKummerSES FppfRepresentableGroupSchemeSheaf FppfBigSiteH0Gm
theorem AlgebraicGeometry.fppf_natCard_H1_muP_eq_natCard_H0_muP_of_pic_trivial
    (p : ℕ) (hp : p ≠ 0)
    (hH1Gm : Nat.card (FppfCohomologyLES.FppfH FppfKummerSES.GmAbelianSheafLifted.{0} 1) = 1) :
    Nat.card (FppfCohomologyLES.FppfH (FppfKummerSES.muPAbelianSheafLifted.{0} p) 1) =
      Nat.card (FppfCohomologyLES.FppfH (FppfKummerSES.muPAbelianSheafLifted.{0} p) 0) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_fppf_natCard_H1_muP_eq_natCard_H0_muP_of_pic_trivial.solution
