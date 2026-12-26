module
public import Mathlib
public import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
public import P2M.Util
public import P2M.Sol.S_ModularCurve_DRResolvedModelPackage_isInvertible_comap_comp_subschemeIotaV4
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve

theorem ModularCurve.DRResolvedModelPackage.isInvertible_comap_comp_subschemeIotaV4
    (p : ℕ) [Fact p.Prime] {𝔛 : DRModelPackage p} {O : Type} [CommRing O]
    {κ : Type} [Field κ] [CharP κ p] [IsAlgClosed κ] {toκ : O →+* κ} (R : DRResolvedModelPackage p 𝔛 O κ toκ)
    (v w : X0MqComponents R.width) (hvw : v ≠ w) :
    ((R.comp v).comap (R.comp w).subschemeι).IsInvertible := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRResolvedModelPackage_isInvertible_comap_comp_subschemeIotaV4.solution
