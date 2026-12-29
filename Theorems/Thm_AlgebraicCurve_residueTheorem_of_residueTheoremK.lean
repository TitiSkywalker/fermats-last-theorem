module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_WeilOfKaehler
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_residueTheorem_of_residueTheoremK
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.residueTheorem_of_residueTheoremK
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    [AlgebraicCurve.HasCanonicalLocalResidueKStar K F]
    [AlgebraicCurve.HasCanonicalDivisor (K := K) (F := F)]
    [∀ v : AlgebraicCurve.Place K F, v.DCoordGenerates] [Nontrivial Ω[F⁄K]]
    (h : AlgebraicCurve.ResidueTheoremK K F) :
    AlgebraicCurve.ResidueTheorem K F := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_residueTheorem_of_residueTheoremK.solution
