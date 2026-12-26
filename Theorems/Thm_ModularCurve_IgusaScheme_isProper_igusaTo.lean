module
public import Definitions.Def_ModularCurve_IgusaScheme
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IgusaScheme_isProper_igusaTo
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicGeometry ModularCurve ModularCurve.IgusaScheme

theorem ModularCurve.IgusaScheme.isProper_igusaTo (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime]
    [Algebra.FiniteType ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ)]
    [Algebra.FiniteType ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ)] :
    IsProper (igusaTo N ℓ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_isProper_igusaTo.solution
