module
public import Definitions.Def_CerednikDrinfeld_QMFineModuli
public import Definitions.Def_AlgebraicGeometry_PolarisedAbelianScheme
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Definitions.Def_CerednikDrinfeld_QMCanonicalPol
public import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
public import P2M.Sol.S_CerednikDrinfeld_QM_FakeEllipticCurve_IsPullbackVia_comp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct Quaternion
open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
  NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation
open IsLocalRing

theorem CerednikDrinfeld.QM.FakeEllipticCurve.IsPullbackVia.comp
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    {S S' S'' : Type} [CommRing S] [CommRing S'] [CommRing S''] (φ : S →+* S') (ψ : S' →+* S'')
    (E : FakeEllipticCurve Λ N S) (E' : FakeEllipticCurve Λ N S') (E'' : FakeEllipticCurve Λ N S'')
    (g : E'.A ⟶ E.A) (g' : E''.A ⟶ E'.A)
    (hg : FakeEllipticCurve.IsPullbackVia φ E E' g) (hg' : FakeEllipticCurve.IsPullbackVia ψ E' E'' g') :
    FakeEllipticCurve.IsPullbackVia (ψ.comp φ) E E'' (g' ≫ g) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_IsPullbackVia_comp.solution
