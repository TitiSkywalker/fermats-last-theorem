module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_groupCohomology_isCoboundary1_of_addEquiv_pi
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open groupCohomology
theorem groupCohomology.isCoboundary1_of_addEquiv_pi
    {G P P₀ : Type*} [Group G] [AddCommGroup P] [AddCommGroup P₀] [SMul G P]
    (e : P ≃+ (G → P₀)) (he : ∀ (h : G) (p : P) (x : G), e (h • p) x = e p (h⁻¹ * x))
    (f : G → P) (hf : IsCocycle₁ f) : IsCoboundary₁ f := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isCoboundary1_of_addEquiv_pi.solution
