module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroNeronObjectAtP
public import P2M.Sol.S_ModularCurve_JZeroNeronObjectAtP_ExtendsToPlace_inv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve.JZeroNeronObjectAtP

theorem ModularCurve.JZeroNeronObjectAtP.ExtendsToPlace.inv
    {p : ℕ} (A : ValuationSubring (AlgebraicClosure ℚ)) (σA : Spec (CommRingCat.of ↥A) ⟶ base p)
    (hσA : barPt A ≫ σA = genPt p)
    {X : Scheme.{0}} {f : X ⟶ base p} (L : RelativeGroupLaw (baseRing p) f)
    (x : SchemeHomOver (genPt p) f) (hx : ExtendsToPlace A σA x) :
    ExtendsToPlace A σA (L.inv (genPt p) x) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZeroNeronObjectAtP_ExtendsToPlace_inv.solution
