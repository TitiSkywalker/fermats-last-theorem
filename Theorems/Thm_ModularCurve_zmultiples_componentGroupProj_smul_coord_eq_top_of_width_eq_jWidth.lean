module
public import Mathlib
public import Definitions.Def_ModularCurve_ComponentGroup
public import Definitions.Def_ModularCurve_JWidth
public import P2M.Util
public import P2M.Sol.S_ModularCurve_zmultiples_componentGroupProj_smul_coord_eq_top_of_width_eq_jWidth
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.zmultiples_componentGroupProj_smul_coord_eq_top_of_width_eq_jWidth
    {K : Type*} [Field K] [DecidableEq K] {ι : Type*} [Fintype ι] (e : ι → ℕ)
    (j : ι → K) (hj : Function.Injective j) (he : ∀ s, e s = jWidth (j s)) (s₀ : ι) :
    AddSubgroup.zmultiples (componentGroupProj e ((e s₀ : ℤ) •
      (LinearMap.proj s₀ : (ι → ℤ) →ₗ[ℤ] ℤ).comp (characterLattice ι).subtype)) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_zmultiples_componentGroupProj_smul_coord_eq_top_of_width_eq_jWidth.solution
