module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_RationalEnd
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_surjective_of_mem_rationalHomSet
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.surjective_of_mem_rationalHomSet {F : Type*} [Field F] (k : Type*)
    [Field k] [Algebra F k] [IsAlgClosed k] [DecidableEq k] {W₁ W₂ : WeierstrassCurve F}
    [W₁.IsElliptic] [W₂.IsElliptic]
    {α : (W₁.baseChange k).toAffine.Point →+ (W₂.baseChange k).toAffine.Point}
    (hα : α ∈ WeierstrassCurve.rationalHomSet k W₁ W₂) (hα0 : α ≠ 0) :
    Function.Surjective α := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_surjective_of_mem_rationalHomSet.solution
