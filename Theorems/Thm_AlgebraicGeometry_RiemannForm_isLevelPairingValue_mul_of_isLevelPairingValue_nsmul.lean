module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RiemannForm
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_RiemannForm_isLevelPairingValue_mul_of_isLevelPairingValue_nsmul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  AlgebraicGeometry.RiemannForm

theorem AlgebraicGeometry.RiemannForm.isLevelPairingValue_mul_of_isLevelPairingValue_nsmul
    (k : Type) [Field k] [IsAlgClosed k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (hc : L.IsCommutative) (hA : AbelianSchemePropertyBundle k f)
    (𝓛 : A.Modules) (h𝓛 : Scheme.Modules.IsInvertible 𝓛)
    (n m : ℕ) (hnm : ((n * m : ℕ) : k) ≠ 0) (P Q : L.AlgPoints hc k) (hP : (n * m) • P = 0) (hQ : n • Q = 0) (c : k)
    (h₁ : IsLevelPairingValue f L 𝓛 n (RelativeGroupLaw.AlgPoints.toPoint (m • P)) (RelativeGroupLaw.AlgPoints.toPoint Q) c) :
    IsLevelPairingValue f L 𝓛 (n * m) (RelativeGroupLaw.AlgPoints.toPoint P) (RelativeGroupLaw.AlgPoints.toPoint Q) c := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_RiemannForm_isLevelPairingValue_mul_of_isLevelPairingValue_nsmul.solution
