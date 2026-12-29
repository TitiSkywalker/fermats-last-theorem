module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsReduced_range_of_finiteDimensional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem IsReduced.range_of_finiteDimensional
    {K A B : Type*} [Field K] [CommRing A] [Algebra K A] [FiniteDimensional K A] [IsReduced A] [Ring B] [Algebra K B]
    (f : A →ₐ[K] B) : IsReduced ↥f.range := by p2m_exact_reverting @_root_.P2MW.S_IsReduced_range_of_finiteDimensional.solution
