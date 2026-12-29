module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import Mathlib.RingTheory.RingHom.Smooth
public import P2M.Util
public import P2M.Sol.S_WeierstrassProjModel_projModelStrCR_smooth_of_zChartBridge_of_yChartSmooth
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

attribute [local instance] MvPolynomial.gradedAlgebra in
theorem WeierstrassProjModel.projModelStrCR_smooth_of_zChartBridge_of_yChartSmooth
    {R : Type} [CommRing R] (V : WeierstrassCurve.Projective R) [V.IsElliptic]
    (hbr : ∃ f : HomogeneousLocalization.Away (WeierstrassProjModel.projModelGradingCR V)
          (Ideal.Quotient.mk (WeierstrassProjModel.projModelHomogeneousIdealCR V).toIdeal
            (MvPolynomial.X 2 : MvPolynomial (Fin 3) R)) →+*
        (Polynomial (Polynomial R) ⧸ Ideal.span {V.toAffine.polynomial}),
      Function.Bijective f ∧
        f.comp ((HomogeneousLocalization.fromZeroRingHom
              (WeierstrassProjModel.projModelGradingCR V)
              (Submonoid.powers (Ideal.Quotient.mk
                (WeierstrassProjModel.projModelHomogeneousIdealCR V).toIdeal
                (MvPolynomial.X 2 : MvPolynomial (Fin 3) R)))).comp
            (algebraMap R (WeierstrassProjModel.projModelGradingCR V 0))) =
          algebraMap R (Polynomial (Polynomial R) ⧸ Ideal.span {V.toAffine.polynomial}))
    (hy : RingHom.Smooth ((HomogeneousLocalization.fromZeroRingHom
            (WeierstrassProjModel.projModelGradingCR V)
            (Submonoid.powers (Ideal.Quotient.mk
              (WeierstrassProjModel.projModelHomogeneousIdealCR V).toIdeal
              (MvPolynomial.X 1 : MvPolynomial (Fin 3) R)))).comp
          (algebraMap R (WeierstrassProjModel.projModelGradingCR V 0)))) :
    AlgebraicGeometry.Smooth (WeierstrassProjModel.projModelStrCR V) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassProjModel_projModelStrCR_smooth_of_zChartBridge_of_yChartSmooth.solution
