module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Definitions.Def_SchurMultiplierTrivial
public import P2M.Util
public import P2M.Sol.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_prime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
