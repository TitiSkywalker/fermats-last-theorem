module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Definitions.Def_SchurMultiplierTrivial
public import P2M.Util
public import P2M.Sol.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_sq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem Ihara.hasTrivialSchurMultiplier_SL2_ZMod_sq (q : ℕ) (hq : q.Prime) (hq5 : 5 ≤ q)
    (hperf : commutator SL(2, ZMod (q ^ 2)) = ⊤)
    (IH : Ihara.HasTrivialSchurMultiplier SL(2, ZMod (q ^ 1))) :
    Ihara.HasTrivialSchurMultiplier SL(2, ZMod (q ^ 2)) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_sq.solution
