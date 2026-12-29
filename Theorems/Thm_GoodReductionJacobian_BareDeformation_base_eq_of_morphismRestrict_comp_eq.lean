module
public import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
public import Definitions.Def_GoodReductionJacobian_BareDeformation
public import Definitions.Def_GoodReductionJacobian_IsRegluingBy
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import Definitions.Def_AlgebraicGeometry_OModulePresheafHom
public import Definitions.Def_AlgebraicGeometry_SquareZeroDeformation
public import Definitions.Def_AlgebraicGeometry_SquareZeroRelTangent
public import Definitions.Def_AlgebraicGeometry_SmallExtensionPairTangent
public import Definitions.Def_AlgebraicGeometry_TangentCoordsOfPair
public import Definitions.Def_AlgebraicGeometry_SmallExtensionTangentCoords
public import Definitions.Def_AlgebraicGeometry_TangentCoordsOfPairAt
public import Definitions.Def_Algebra_PointDerivations
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_BareDeformation_base_eq_of_morphismRestrict_comp_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
  CerednikDrinfeld.SpecialFormal IsLocalRing Scheme.TwoAffineOpenCover
open scoped Quaternion TensorProduct NumberField

theorem GoodReductionJacobian.BareDeformation.base_eq_of_morphismRestrict_comp_eq
    (B B₁ : Type) [CommRing B] [CommRing B₁] [Algebra B B₁]
    (hπ : Function.Surjective (algebraMap B B₁)) (hker : IsNilpotent (RingHom.ker (algebraMap B B₁)))
    {A₁ : Scheme.{0}} (f₁ : A₁ ⟶ Spec (CommRingCat.of B₁)) (L₁ : RelativeGroupLaw B₁ f₁)
    (D₀ : BareDeformation f₁ L₁ B) (W : D₀.A.Opens)
    (α : (↑W : Scheme.{0}) ⟶ ↑W) (hα : (D₀.g ∣_ W) ≫ α = D₀.g ∣_ W) :
    ∀ x : ↑W, α.base x = x := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_BareDeformation_base_eq_of_morphismRestrict_comp_eq.solution
