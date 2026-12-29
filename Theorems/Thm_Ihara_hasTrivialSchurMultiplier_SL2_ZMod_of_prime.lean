module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Definitions.Def_SchurMultiplierTrivial
public import P2M.Util
public import P2M.Sol.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_of_prime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem Ihara.hasTrivialSchurMultiplier_SL2_ZMod_of_prime
    {q : ℕ} (hq : q.Prime) :
    Ihara.HasTrivialSchurMultiplier (SL(2, ZMod q)) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_of_prime.solution
