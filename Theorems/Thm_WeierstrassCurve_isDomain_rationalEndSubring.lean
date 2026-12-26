module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_WeierstrassCurve_RationalEnd
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_isDomain_rationalEndSubring
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion TensorProduct

theorem WeierstrassCurve.isDomain_rationalEndSubring
    {k : Type*} [Field k] [IsAlgClosed k] [DecidableEq k]
    (X : WeierstrassCurve k) [X.IsElliptic] :
    IsDomain ↥(WeierstrassCurve.rationalEndSubring k X) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_isDomain_rationalEndSubring.solution
