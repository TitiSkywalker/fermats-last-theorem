module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_isCoboundary2_of_addEquiv_pi

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
open groupCohomology

theorem solution
    {G P P₀ : Type*} [Group G] [AddCommGroup P] [AddCommGroup P₀] [SMul G P]
    (e : P ≃+ (G → P₀)) (he : ∀ (h : G) (p : P) (x : G), e (h • p) x = e p (h⁻¹ * x))
    (f : G × G → P) (hf : IsCocycle₂ f) : IsCoboundary₂ f := by

  refine ⟨fun g => e.symm (fun y => e (f (y⁻¹, g)) 1), fun g h => ?_⟩
  apply e.injective
  funext y
  simp only [map_add, map_sub, e.apply_symm_apply, Pi.add_apply, Pi.sub_apply, he, mul_inv_rev, inv_inv]

  have hc' : f (y⁻¹ * g, h) - f (y⁻¹, g * h) + f (y⁻¹, g) = y⁻¹ • f (g, h) := by
    rw [sub_add_eq_add_sub, hf y⁻¹ g h, add_sub_cancel_right]
  have := congrArg (fun p => e p 1) hc'
  simp only [map_add, map_sub, Pi.sub_apply, he, inv_inv, mul_one] at this
  exact this

end S_groupCohomology_isCoboundary2_of_addEquiv_pi
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_isCoboundary2_of_addEquiv_pi.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open groupCohomology
theorem groupCohomology.isCoboundary2_of_addEquiv_pi
    {G P P₀ : Type*} [Group G] [AddCommGroup P] [AddCommGroup P₀] [SMul G P]
    (e : P ≃+ (G → P₀)) (he : ∀ (h : G) (p : P) (x : G), e (h • p) x = e p (h⁻¹ * x))
    (f : G × G → P) (hf : IsCocycle₂ f) : IsCoboundary₂ f := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isCoboundary2_of_addEquiv_pi.solution

end
