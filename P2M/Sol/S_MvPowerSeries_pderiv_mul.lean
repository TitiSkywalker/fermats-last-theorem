import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib
import Definitions.Def_FormalGroup_NSeries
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
namespace P2MW.S_MvPowerSeries_pderiv_mul

set_option autoImplicit false

open FormalGroup

namespace DW2P1

theorem sum_shift_fst {σ : Type*} {R : Type*} [CommRing R] [DecidableEq σ] (i : σ) (d : σ →₀ ℕ)
    (F G : (σ →₀ ℕ) → R) :
    ∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, ((( x.1 : σ →₀ ℕ) i + 1 : ℕ) : R) * F (x.1 + Finsupp.single i 1) * G x.2
      = ∑ x ∈ Finset.HasAntidiagonal.antidiagonal (d + Finsupp.single i 1), (((x.1 : σ →₀ ℕ) i : ℕ) : R) * F x.1 * G x.2 := by
  apply Finset.sum_bij_ne_zero (fun x _ _ => (x.1 + Finsupp.single i 1, x.2))
  · intro x hx _
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx ⊢
    rw [← hx, add_right_comm]
  · intro x y hx hy _ _ h
    simp only [Prod.mk.injEq, add_left_inj] at h
    exact Prod.ext h.1 h.2
  · intro y hy hne
    have hyi : (y.1 : σ →₀ ℕ) i ≠ 0 := by
      intro h0; apply hne; rw [h0]; simp
    have hle : Finsupp.single i 1 ≤ y.1 := by
      rw [Finsupp.single_le_iff]; omega
    have hci : ((y.1 - Finsupp.single i 1 : σ →₀ ℕ) i) + 1 = (y.1 : σ →₀ ℕ) i := by
      rw [Finsupp.tsub_apply, Finsupp.single_eq_same]; omega
    refine ⟨(y.1 - Finsupp.single i 1, y.2), ?_, ?_, ?_⟩
    · rw [Finset.HasAntidiagonal.mem_antidiagonal] at hy ⊢
      simp only
      rw [tsub_add_eq_add_tsub hle, hy, add_tsub_cancel_right]
    · simp only
      rw [tsub_add_cancel_of_le hle, hci]; exact hne
    · simp only
      rw [tsub_add_cancel_of_le hle]
  · intro x hx _
    simp [Finsupp.single_eq_same]

theorem sum_shift_snd {σ : Type*} {R : Type*} [CommRing R] [DecidableEq σ] (i : σ) (d : σ →₀ ℕ)
    (F G : (σ →₀ ℕ) → R) :
    ∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, (((x.2 : σ →₀ ℕ) i + 1 : ℕ) : R) * F x.1 * G (x.2 + Finsupp.single i 1)
      = ∑ x ∈ Finset.HasAntidiagonal.antidiagonal (d + Finsupp.single i 1), (((x.2 : σ →₀ ℕ) i : ℕ) : R) * F x.1 * G x.2 := by
  apply Finset.sum_bij_ne_zero (fun x _ _ => (x.1, x.2 + Finsupp.single i 1))
  · intro x hx _
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx ⊢
    rw [← hx, add_assoc]
  · intro x y hx hy _ _ h
    simp only [Prod.mk.injEq, add_left_inj] at h
    exact Prod.ext h.1 h.2
  · intro y hy hne
    have hyi : (y.2 : σ →₀ ℕ) i ≠ 0 := by
      intro h0; apply hne; rw [h0]; simp
    have hle : Finsupp.single i 1 ≤ y.2 := by
      rw [Finsupp.single_le_iff]; omega
    have hci : ((y.2 - Finsupp.single i 1 : σ →₀ ℕ) i) + 1 = (y.2 : σ →₀ ℕ) i := by
      rw [Finsupp.tsub_apply, Finsupp.single_eq_same]; omega
    refine ⟨(y.1, y.2 - Finsupp.single i 1), ?_, ?_, ?_⟩
    · rw [Finset.HasAntidiagonal.mem_antidiagonal] at hy ⊢
      simp only
      rw [← add_tsub_assoc_of_le hle, hy, add_tsub_cancel_right]
    · simp only
      rw [tsub_add_cancel_of_le hle, hci]; exact hne
    · simp only
      rw [tsub_add_cancel_of_le hle]
  · intro x hx _
    simp [Finsupp.single_eq_same]

end DW2P1

theorem solution
    {σ : Type*} {R : Type*} [CommRing R] (i : σ) (f g : MvPowerSeries σ R) :
    MvPowerSeries.pderivLin i (f * g) = MvPowerSeries.pderivLin i f * g + f * MvPowerSeries.pderivLin i g := by
  classical
  ext d
  rw [MvPowerSeries.kw_coeff_pderiv, MvPowerSeries.coeff_mul, map_add, MvPowerSeries.coeff_mul, MvPowerSeries.coeff_mul,
    Finset.smul_sum]
  simp only [MvPowerSeries.kw_coeff_pderiv, nsmul_eq_mul]
  have e1 := DW2P1.sum_shift_fst i d (fun e => MvPowerSeries.coeff e f) (fun e => MvPowerSeries.coeff e g)
  have e2 := DW2P1.sum_shift_snd i d (fun e => MvPowerSeries.coeff e f) (fun e => MvPowerSeries.coeff e g)
  beta_reduce at e1 e2
  rw [show (∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, (((x.1 : σ →₀ ℕ) i + 1 : ℕ) : R) * MvPowerSeries.coeff (x.1 + Finsupp.single i 1) f * MvPowerSeries.coeff x.2 g)
      = ∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, ((((x.1 : σ →₀ ℕ) i + 1 : ℕ) : R) * MvPowerSeries.coeff (x.1 + Finsupp.single i 1) f) * MvPowerSeries.coeff x.2 g
      from Finset.sum_congr rfl (fun x _ => by ring)] at e1
  rw [show (∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, (((x.2 : σ →₀ ℕ) i + 1 : ℕ) : R) * MvPowerSeries.coeff x.1 f * MvPowerSeries.coeff (x.2 + Finsupp.single i 1) g)
      = ∑ x ∈ Finset.HasAntidiagonal.antidiagonal d, MvPowerSeries.coeff x.1 f * ((((x.2 : σ →₀ ℕ) i + 1 : ℕ) : R) * MvPowerSeries.coeff (x.2 + Finsupp.single i 1) g)
      from Finset.sum_congr rfl (fun x _ => by ring)] at e2
  rw [e1, e2, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  have hxi : (x.1 : σ →₀ ℕ) i + (x.2 : σ →₀ ℕ) i = d i + 1 := by
    have := congrArg (fun e => e i) hx
    simpa [Finsupp.single_eq_same] using this
  rw [← hxi]; push_cast; ring
