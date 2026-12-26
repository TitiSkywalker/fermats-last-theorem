module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_FormallyUnramified_of_isReduced_of_perfectField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Algebra.FormallyUnramified.of_isReduced_of_perfectField (K B : Type*) [Field K] [PerfectField K] [CommRing B] [Algebra K B] [Module.Finite K B] [IsReduced B] : Algebra.FormallyUnramified K B := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallyUnramified_of_isReduced_of_perfectField.solution
