module
public import Mathlib.NumberTheory.ModularForms.QExpansion
public import P2M.Util
public import P2M.Sol.S_UpperHalfPlane_qExpansion_prod
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open UpperHalfPlane
open scoped Manifold
theorem UpperHalfPlane.qExpansion_prod {h : ℝ} {ι : Type*} (s : Finset ι) {F : ι → ℍ → ℂ} (hF : ∀ i ∈ s, AnalyticAt ℂ (cuspFunction h (F i)) 0) : qExpansion h (∏ i ∈ s, F i) = ∏ i ∈ s, qExpansion h (F i) := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_qExpansion_prod.solution
