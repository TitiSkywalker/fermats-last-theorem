module
public import Definitions.Def_AlgebraicGeometry_FppfKummerCalculus
public import Mathlib.Algebra.Category.Grp.AB
public import Mathlib.Algebra.Exact
public import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
public import Mathlib.CategoryTheory.Sites.SubcanonicalOver
public import Mathlib.Data.Fintype.Units
public import Mathlib.RingTheory.ClassGroup
public import Mathlib.RingTheory.Flat.Rank
public import Mathlib.RingTheory.PicardGroup
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_fppf_natCard_H1_muP_eq_natCard_H0_muP_of_pic_trivial
p2m_open "CategoryTheory CategoryTheory.Abelian CategoryTheory.Limits AlgebraicGeometry"
theorem solution (p : ℕ) (hp : p ≠ 0)
    (hH1Gm : Nat.card (FppfCohomologyLES.FppfH FppfKummerSES.GmAbelianSheafLifted.{0} 1) = 1) :
    Nat.card (FppfCohomologyLES.FppfH (FppfKummerSES.muPAbelianSheafLifted.{0} p) 1) =
      Nat.card (FppfCohomologyLES.FppfH (FppfKummerSES.muPAbelianSheafLifted.{0} p) 0) :=
  FppfBigSiteH0Gm.kummer_h1_card_eq_h0_card_of_pic_trivial_specZ p hp hH1Gm
