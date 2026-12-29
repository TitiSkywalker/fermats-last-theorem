module
public import Mathlib
public import Definitions.Def_MvFormalGroup_IsShiftBy
public import P2M.Util
public import P2M.Sol.S_MvFormalGroup_Deformation_exists_isComm_isShiftBy
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MvPowerSeries.kw_coeff_pderiv FormalGroup.nthSeries_zero FormalGroup.evalNSMul_zero

set_option autoImplicit false

open IsLocalRing MvFormalGroup
theorem MvFormalGroup.Deformation.exists_isComm_isShiftBy
    {B : Type} [CommRing B] [IsLocalRing B] {B₁ : Type} [CommRing B₁] [Algebra B B₁]
    (hI : RingHom.ker (algebraMap B B₁) ≤ maximalIdeal B)
    (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
    [Module B V] [IsScalarTower B (ResidueField B) V]
    (ι : V →ₗ[B] B) (hι : Function.Injective ι)
    (hιI : LinearMap.range ι = Submodule.restrictScalars B (RingHom.ker (algebraMap B B₁)))
    {d : ℕ} (F : MvFormalGroup d B) [F.IsComm]
    (w : Module.Dual (ResidueField B) V →ₗ[ResidueField B] firstOrderDeformationSpace (F.map (residue B)))
    (G : Deformation (F.map (algebraMap B B₁)) B) [G.F.IsComm] :
    ∃ G' : Deformation (F.map (algebraMap B B₁)) B, G'.F.IsComm ∧ Deformation.IsShiftBy V ι F w G G' := by p2m_exact_reverting @_root_.P2MW.S_MvFormalGroup_Deformation_exists_isComm_isShiftBy.solution
