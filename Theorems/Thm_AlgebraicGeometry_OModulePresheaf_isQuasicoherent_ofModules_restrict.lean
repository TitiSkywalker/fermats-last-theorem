module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OModulePresheafOfModules
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_OModulePresheaf_isQuasicoherent_ofModules_restrict
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.OModulePresheaf.isQuasicoherent_ofModules_restrict
    {R : Type u} [CommRing R] {X : Scheme.{u}} (π : X ⟶ Spec (CommRingCat.of R))
    (N : X.Modules) (hN : (OModulePresheaf.ofModules π N).IsQuasicoherent) (W : X.Opens) :
    (OModulePresheaf.ofModules (W.ι ≫ π) (N.restrict W.ι)).IsQuasicoherent := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_OModulePresheaf_isQuasicoherent_ofModules_restrict.solution
