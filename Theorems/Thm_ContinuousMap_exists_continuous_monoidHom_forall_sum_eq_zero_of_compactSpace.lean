module
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Constructions
public import Mathlib.Topology.Instances.Complex
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import P2M.Util
public import P2M.Sol.S_ContinuousMap_exists_continuous_monoidHom_forall_sum_eq_zero_of_compactSpace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] MeasureTheory.L2.kernelIntegralLM_apply

set_option autoImplicit false

theorem ContinuousMap.exists_continuous_monoidHom_forall_sum_eq_zero_of_compactSpace
    (G : Type*) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] [T2Space G]
    (f : C(G, ℂ)) (hf : f ≠ 0) (R : Set (G →₀ ℂ))
    (hR : ∀ r ∈ R, ∀ x : G, (r.sum fun g c => c * f (x * g)) = 0) :
    ∃ χ : G →* ℂˣ, Continuous χ ∧ ∀ r ∈ R, (r.sum fun g c => c * ((χ g : ℂˣ) : ℂ)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_ContinuousMap_exists_continuous_monoidHom_forall_sum_eq_zero_of_compactSpace.solution
