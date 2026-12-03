import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib
import Definitions.Def_AlgebraicGeometry_DoubleComplex
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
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
namespace P2MW.S_DoubleComplex_subsingleton_HTot_of_rowContraction

set_option autoImplicit false

universe u

namespace RowContraction

open DoubleComplex

set_option maxHeartbeats 3200000 in
theorem main
    {R : Type u} [CommRing R] (T : DoubleComplex.Bounded R)
    (s : ∀ p q : ℕ, T.C (p + 1) q →ₗ[R] T.C p q)
    (h0 : ∀ (q : ℕ) (x : T.C 0 q), s 0 q (T.dH 0 q x) = x)
    (hs : ∀ (p q : ℕ) (x : T.C (p + 1) q), s (p + 1) q (T.dH (p + 1) q x) + T.dH p q (s p q x) = x)
    (hsV : ∀ (p q : ℕ) (x : T.C (p + 1) q), s p (q + 1) (T.dV (p + 1) q x) = T.dV p q (s p q x))
    (n : ℕ) :
    Subsingleton (DoubleComplex.HTot T n) := by
  classical
  refine subsingleton_of_forall_eq 0 fun x => ?_
  obtain ⟨c, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  rw [Submodule.Quotient.mk_eq_zero]
  obtain ⟨c, hc⟩ := c
  have hc' : ∀ i : Diag (n + 1), dTot T n c i = 0 := fun i => by rw [LinearMap.mem_ker.mp hc]; rfl
  cases n with
  | zero =>

    change (⟨c, hc⟩ : LinearMap.ker (dTot T 0)) ∈ (⊥ : Submodule R _)
    rw [Submodule.mem_bot]
    apply Subtype.ext
    funext i
    obtain ⟨⟨p, q⟩, h⟩ := i
    have hp : p = 0 := by omega
    have hq : q = 0 := by omega
    subst hp hq
    have h1 : T.dH 0 0 (c ⟨(0, 0), h⟩) = 0 := by
      have := hc' ⟨(1, 0), by omega⟩
      rw [dTot_apply_succ_zero] at this
      exact this
    change c ⟨(0, 0), h⟩ = 0
    rw [← h0 0 (c ⟨(0, 0), h⟩), h1, map_zero]
  | succ m =>

    change (⟨c, hc⟩ : LinearMap.ker (dTot T (m + 1))) ∈ (LinearMap.range (dTot T m)).comap (LinearMap.ker (dTot T (m + 1))).subtype
    rw [Submodule.mem_comap, LinearMap.mem_range]
    let b : Tot T m := fun i => s i.1.1 i.1.2 (c ⟨(i.1.1 + 1, i.1.2), by have := i.2; omega⟩)
    refine ⟨b, ?_⟩
    change dTot T m b = c
    funext i
    obtain ⟨⟨pp, q⟩, h⟩ := i
    match pp, q, h with
    | 0, 0, h => exact absurd h (by omega)
    | 0, q' + 1, h =>
      rw [dTot_apply_zero_succ]
      change T.dV 0 q' (s 0 q' (c ⟨(1, q'), by omega⟩)) = c ⟨(0, q' + 1), h⟩
      have hcoc := hc' ⟨(1, q' + 1), by omega⟩
      rw [dTot_apply_succ_succ, pow_one, neg_smul, one_smul, ← sub_eq_add_neg, sub_eq_zero] at hcoc

      rw [← hsV 0 q', ← h0 (q' + 1) (c ⟨(0, q' + 1), h⟩)]
      congr 1
      convert hcoc.symm using 2
    | p' + 1, 0, h =>
      rw [dTot_apply_succ_zero]
      change T.dH p' 0 (s p' 0 (c ⟨(p' + 1, 0), by omega⟩)) = c ⟨(p' + 1, 0), h⟩
      have hcoc := hc' ⟨(p' + 2, 0), by omega⟩
      rw [dTot_apply_succ_zero] at hcoc

      have := hs p' 0 (c ⟨(p' + 1, 0), h⟩)
      have e1 : c ⟨(p' + 1, 0), (by omega : p' + 1 + 0 = m + 1)⟩ = c ⟨(p' + 1, 0), h⟩ := rfl
      rw [e1] at hcoc
      rw [hcoc, map_zero, zero_add] at this
      exact this
    | p' + 1, q' + 1, h =>
      rw [dTot_apply_succ_succ]
      change T.dH p' (q' + 1) (s p' (q' + 1) (c ⟨(p' + 1, q' + 1), by omega⟩)) +
          ((-1 : ℤ) ^ (p' + 1)) • T.dV (p' + 1) q' (s (p' + 1) q' (c ⟨(p' + 2, q'), by omega⟩)) =
        c ⟨(p' + 1, q' + 1), h⟩
      have hcoc := hc' ⟨(p' + 2, q' + 1), by omega⟩
      rw [dTot_apply_succ_succ] at hcoc

      have hsplit := hs p' (q' + 1) (c ⟨(p' + 1, q' + 1), h⟩)
      have e1 : c ⟨(p' + 1, q' + 1), (by omega : p' + 1 + (q' + 1) = m + 1)⟩ = c ⟨(p' + 1, q' + 1), h⟩ := rfl
      rw [e1] at hcoc
      have hdh : T.dH (p' + 1) (q' + 1) (c ⟨(p' + 1, q' + 1), h⟩) =
          -(((-1 : ℤ) ^ (p' + 2)) • T.dV (p' + 2) q' (c ⟨(p' + 2, q'), by omega⟩)) := eq_neg_of_add_eq_zero_left hcoc
      have key : T.dH p' (q' + 1) (s p' (q' + 1) (c ⟨(p' + 1, q' + 1), h⟩)) =
          c ⟨(p' + 1, q' + 1), h⟩ + ((-1 : ℤ) ^ (p' + 2)) • T.dV (p' + 1) q' (s (p' + 1) q' (c ⟨(p' + 2, q'), by omega⟩)) := by
        have := hsplit
        rw [hdh, map_neg, map_zsmul, hsV, neg_add_eq_iff_eq_add] at this
        rw [this]; exact add_comm _ _
      rw [key, add_assoc, ← add_smul, show ((-1 : ℤ) ^ (p' + 2) + (-1) ^ (p' + 1)) = 0 from by ring, zero_smul, add_zero]

end RowContraction

theorem solution
    {R : Type u} [CommRing R] (T : DoubleComplex.Bounded R)
    (s : ∀ p q : ℕ, T.C (p + 1) q →ₗ[R] T.C p q)
    (h0 : ∀ (q : ℕ) (x : T.C 0 q), s 0 q (T.dH 0 q x) = x)
    (hs : ∀ (p q : ℕ) (x : T.C (p + 1) q), s (p + 1) q (T.dH (p + 1) q x) + T.dH p q (s p q x) = x)
    (hsV : ∀ (p q : ℕ) (x : T.C (p + 1) q), s p (q + 1) (T.dV (p + 1) q x) = T.dV p q (s p q x))
    (n : ℕ) :
    Subsingleton (DoubleComplex.HTot T n) :=
  RowContraction.main T s h0 hs hsV n
