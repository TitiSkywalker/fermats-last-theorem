module
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_eq_of_comap_toValuationSubring_eq_of_isRational
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

noncomputable section

open AlgebraicCurve

theorem
AlgebraicCurve.Place.eq_of_comap_toValuationSubring_eq_of_isRational
    {K K' F F' : Type*} [Field K] [Field K'] [Field F] [Field F'] [Algebra K F] [Algebra K' F'] [Algebra K K']
    [Algebra F F'] [Algebra K F'] [IsScalarTower K K' F'] [IsScalarTower K F F']
    (hgen : IntermediateField.adjoin K' (Set.range (algebraMap F F')) = ⊤)
    (V : Place K F) (hV : V.IsRational) (w w' : Place K' F')
    (hw : w.toValuationSubring.comap (algebraMap F F') = V.toValuationSubring)
    (hw' : w'.toValuationSubring.comap (algebraMap F F') = V.toValuationSubring) :
    w = w' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_eq_of_comap_toValuationSubring_eq_of_isRational.solution

end
