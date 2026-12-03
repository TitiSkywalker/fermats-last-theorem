import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_CerednikDrinfeld_Omega_crossRatio_pmoebius

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

namespace CrossRatioInv

theorem moebius_sub {K₀ : Type*} [Field K₀] {K : Type*} [Field K] [Algebra K₀ K] (g : GL (Fin 2) K₀) (w w' : K)
    (hw : algebraMap K₀ K (g 1 0) * w + algebraMap K₀ K (g 1 1) ≠ 0)
    (hw' : algebraMap K₀ K (g 1 0) * w' + algebraMap K₀ K (g 1 1) ≠ 0) :
    moebius K₀ K g w - moebius K₀ K g w' =
      (algebraMap K₀ K (g 0 0) * algebraMap K₀ K (g 1 1) - algebraMap K₀ K (g 0 1) * algebraMap K₀ K (g 1 0)) * (w - w') /
        ((algebraMap K₀ K (g 1 0) * w + algebraMap K₀ K (g 1 1)) * (algebraMap K₀ K (g 1 0) * w' + algebraMap K₀ K (g 1 1))) := by
  rw [moebius, moebius, div_sub_div _ _ hw hw']
  congr 1
  ring

end CrossRatioInv

theorem solution
    {K₀ : Type*} [Field K₀] {K : Type*} [Field K] [Algebra K₀ K] [DecidableEq K]
    (g : PGL(2, K₀)) {z z₀ x y : K}
    (hz : z ∈ upperHalfPlane K₀ K) (hz₀ : z₀ ∈ upperHalfPlane K₀ K)
    (hx : x ∈ upperHalfPlane K₀ K) (hy : y ∈ upperHalfPlane K₀ K) :
    crossRatio (pmoebius K₀ g z) (pmoebius K₀ g z₀) (pmoebius K₀ g x) (pmoebius K₀ g y) = crossRatio z z₀ x y := by
  induction g using Matrix.ProjGenLinGroup.induction_on with
  | _ g =>
    have hDz := moebius_denom_ne_zero_of_mem K₀ hz g
    have hDz₀ := moebius_denom_ne_zero_of_mem K₀ hz₀ g
    have hDx := moebius_denom_ne_zero_of_mem K₀ hx g
    have hDy := moebius_denom_ne_zero_of_mem K₀ hy g
    rw [pmoebius_mk K₀ g z hDz, pmoebius_mk K₀ g z₀ hDz₀, pmoebius_mk K₀ g x hDx, pmoebius_mk K₀ g y hDy]
    set a := algebraMap K₀ K (g 0 0) with ha
    set b := algebraMap K₀ K (g 0 1) with hb
    set c := algebraMap K₀ K (g 1 0) with hc
    set d := algebraMap K₀ K (g 1 1) with hd
    have hdet : a * d - b * c ≠ 0 := by
      have h := g.det_ne_zero
      rw [Matrix.det_fin_two] at h
      intro h0
      apply h
      apply (algebraMap K₀ K).injective
      rw [map_sub, map_mul, map_mul, map_zero]
      linear_combination h0
    set E := (a * d - b * c) ^ 2 / ((c * z + d) * (c * x + d) * (c * z₀ + d) * (c * y + d)) with hE
    have hE0 : E ≠ 0 := by
      rw [hE]
      exact div_ne_zero (pow_ne_zero 2 hdet) (mul_ne_zero (mul_ne_zero (mul_ne_zero hDz hDx) hDz₀) hDy)
    have hN : (moebius K₀ K g z - moebius K₀ K g x) * (moebius K₀ K g z₀ - moebius K₀ K g y) = E * ((z - x) * (z₀ - y)) := by
      rw [CrossRatioInv.moebius_sub g z x hDz hDx, CrossRatioInv.moebius_sub g z₀ y hDz₀ hDy, hE]
      field_simp
      ring
    have hM : (moebius K₀ K g z - moebius K₀ K g y) * (moebius K₀ K g z₀ - moebius K₀ K g x) = E * ((z - y) * (z₀ - x)) := by
      rw [CrossRatioInv.moebius_sub g z y hDz hDy, CrossRatioInv.moebius_sub g z₀ x hDz₀ hDx, hE]
      field_simp
      ring
    rw [crossRatio, crossRatio, hN, hM, mul_div_mul_left _ _ hE0]
