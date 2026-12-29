module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Definitions.Def_SchurMultiplierTrivial
public import P2M.Util
public import P2M.Sol.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_step
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem Ihara.hasTrivialSchurMultiplier_SL2_ZMod_step (q m : ℕ) (hq : q.Prime) (hq2 : q ≠ 2)
    (hm : 3 ≤ m) (hperf : commutator SL(2, ZMod (q ^ m)) = ⊤)
    (IH : Ihara.HasTrivialSchurMultiplier SL(2, ZMod (q ^ (m - 1)))) :
    Ihara.HasTrivialSchurMultiplier SL(2, ZMod (q ^ m)) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_step.solution
