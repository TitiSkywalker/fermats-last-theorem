import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Order.Partition.Basic
import Mathlib
import Definitions.Def_AlgebraicCurve_ChordalProximity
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
namespace P2MW.S_AlgebraicCurve_prox_smul_smul

set_option autoImplicit false

open AlgebraicCurve

namespace P2MCH

theorem bddAbove_range {ι : Type*} [Fintype ι] (f : ι → ℝ) : BddAbove (Set.range f) :=
  (Set.finite_range f).bddAbove

theorem le_ciSup_fin {ι : Type*} [Fintype ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ j, f j :=
  le_ciSup (bddAbove_range f) i

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem iSup_smul {r : ℕ} (x : Fin r → K) (c : K) :
    (⨆ l, μ ((c • x) l)) = μ c * ⨆ l, μ (x l) := by
  rcases isEmpty_or_nonempty (Fin r) with h | h
  · simp
  · rw [Real.mul_iSup_of_nonneg (μ.nonneg c)]
    congr 1; funext l; rw [Pi.smul_apply, smul_eq_mul, map_mul]

theorem iSup_minor_smul {r : ℕ} (x v : Fin r → K) (c d : K) :
    (⨆ p : Fin r × Fin r, μ ((c • x) p.1 * (d • v) p.2 - (c • x) p.2 * (d • v) p.1))
      = μ c * μ d * ⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1) := by
  rcases isEmpty_or_nonempty (Fin r × Fin r) with h | h
  · simp
  · rw [Real.mul_iSup_of_nonneg (mul_nonneg (μ.nonneg c) (μ.nonneg d))]
    congr 1; funext p
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [← map_mul, ← map_mul]; congr 1; ring

theorem iSup_pos_of_ne_zero {ι : Type*} [Fintype ι] (f : ι → ℝ) (hf : ∀ i, 0 ≤ f i) (h : (⨆ i, f i) ≠ 0) :
    ∃ i, 0 < f i := by
  by_contra hall
  push Not at hall
  apply h
  rcases isEmpty_or_nonempty ι with he | hne
  · exact Real.iSup_of_isEmpty f
  · exact le_antisymm (ciSup_le fun i => hall i) (le_trans (hf (Classical.arbitrary ι)) (le_ciSup_fin f _))

theorem prox_smul_smul {r : ℕ} (x v : Fin r → K) {c d : K} (hc : c ≠ 0) (hd : d ≠ 0)
    (h : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) ≠ 0) :
    prox μ (c • x) (d • v) = prox μ x v := by
  obtain ⟨p, hp⟩ := iSup_pos_of_ne_zero _ (fun p => μ.nonneg _) h
  have hx0 : (⨆ l, μ (x l)) ≠ 0 := by
    intro h0
    have hx : ∀ l, x l = 0 := fun l => by
      have := le_ciSup_fin (fun l => μ (x l)) l; rw [h0] at this
      exact (AbsoluteValue.eq_zero μ).mp (le_antisymm this (μ.nonneg _))
    simp [hx] at hp
  have hv0 : (⨆ l, μ (v l)) ≠ 0 := by
    intro h0
    have hv : ∀ l, v l = 0 := fun l => by
      have := le_ciSup_fin (fun l => μ (v l)) l; rw [h0] at this
      exact (AbsoluteValue.eq_zero μ).mp (le_antisymm this (μ.nonneg _))
    simp [hv] at hp
  have hc' : μ c ≠ 0 := (AbsoluteValue.ne_zero_iff μ).mpr hc
  have hd' : μ d ≠ 0 := (AbsoluteValue.ne_zero_iff μ).mpr hd
  unfold prox
  rw [iSup_smul μ x c, iSup_smul μ v d, iSup_minor_smul μ x v c d,
    Real.log_mul hc' hx0, Real.log_mul hd' hv0, Real.log_mul (mul_ne_zero hc' hd') h, Real.log_mul hc' hd']
  ring

end P2MCH

open AlgebraicCurve in
theorem solution {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) {r : ℕ}
    (x v : Fin r → K) {c d : K} (hc : c ≠ 0) (hd : d ≠ 0)
    (h : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) ≠ 0) :
    prox μ (c • x) (d • v) = prox μ x v :=
  P2MCH.prox_smul_smul μ x v hc hd h
