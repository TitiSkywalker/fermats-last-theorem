module
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_taylorRem_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place

theorem AlgebraicCurve.Place.taylorRem_add
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (hv : v.IsRational) {t : F} (ht : v.ord t = 1) {f g : F}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) (r : ℕ) :
    taylorRem v t (f + g) r = taylorRem v t f r + taylorRem v t g r := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_taylorRem_add.solution
