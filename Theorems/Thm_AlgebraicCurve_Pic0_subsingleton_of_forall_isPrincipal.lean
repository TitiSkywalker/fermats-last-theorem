module
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Pic0_subsingleton_of_forall_isPrincipal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.Pic0.subsingleton_of_forall_isPrincipal (K F : Type*) [Field K] [Field F] [Algebra K F]
    (h : ∀ D : Divisor K F, Divisor.degree D = 0 → D.IsPrincipal) :
    Subsingleton (Pic0 K F) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Pic0_subsingleton_of_forall_isPrincipal.solution
