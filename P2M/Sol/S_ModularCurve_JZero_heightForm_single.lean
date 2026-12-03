import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_ModularCurve_JZeroHeightForm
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
namespace P2MW.S_ModularCurve_JZero_heightForm_single

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

open Classical in

noncomputable def QA (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) : ℝ :=
  (γ + (∑ v ∈ S, x v) - 1) * (∑ v ∈ S, x v * t v)
    - (∑ p ∈ S.offDiag, (x p.1 * x p.2) * bb p) / 2
    - (2 - 2 * γ) * (∑ v ∈ S, (x v * (x v - 1) / 2) * t v)

open Classical in

noncomputable def NF (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) : ℝ :=
  2 * γ * (∑ v ∈ S, x v ^ 2 * t v) + ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2 - bb p)

open Classical in
theorem sum_offDiag_eq_sub (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ p ∈ S ×ˢ S, G p - ∑ p ∈ S.diag, G p := by
  rw [← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag S)]; ring

open Classical in
theorem sum_offDiag_mul_mul_add (S : Finset α) (x t : α → ℝ) :
    ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2)
      = 2 * ((∑ v ∈ S, x v) * (∑ v ∈ S, x v * t v) - ∑ v ∈ S, x v ^ 2 * t v) := by
  rw [sum_offDiag_eq_sub, Finset.sum_product, Finset.sum_diag]
  have e1 : ∑ v ∈ S, ∑ w ∈ S, x v * x w * (t v + t w)
      = (∑ v ∈ S, x v * t v) * (∑ w ∈ S, x w) + (∑ v ∈ S, x v) * (∑ w ∈ S, x w * t w) := by
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  have e2 : ∑ v ∈ S, x v * x v * (t v + t v) = 2 * ∑ v ∈ S, x v ^ 2 * t v := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun v _ => by ring
  rw [e1, e2]; ring

open Classical in
theorem two_mul_QA (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) :
    2 * QA S x t bb γ = NF S x t bb γ := by
  unfold QA NF
  have h3 : ∑ v ∈ S, (x v * (x v - 1) / 2) * t v
      = (∑ v ∈ S, x v ^ 2 * t v - ∑ v ∈ S, x v * t v) / 2 := by
    rw [← Finset.sum_sub_distrib, Finset.sum_div]
    exact Finset.sum_congr rfl fun v _ => by ring
  have h4 : ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2 - bb p)
      = ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2) - ∑ p ∈ S.offDiag, (x p.1 * x p.2) * bb p := by
    rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun p _ => by ring
  rw [h3, h4, sum_offDiag_mul_mul_add]
  ring

open Classical in
theorem NF_singleton (v : α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) :
    NF {v} x t bb γ = 2 * γ * (x v ^ 2 * t v) := by
  unfold NF
  simp [Finset.offDiag_singleton]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

open Classical in
theorem heightFormAux_eq_QA {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    (D : Divisor (AlgebraicClosure ℚ) F) (S : Finset (Place (AlgebraicClosure ℚ) F))
    (hS : D.support ⊆ S) :
    heightFormAux s γ b D = QA S (fun v => (D v : ℝ)) (baseHt s b) (fun p => pairHt s p.1 p.2) (γ : ℝ) := by
  unfold heightFormAux QA
  rw [Finsupp.sum_of_support_subset D hS (fun _ n => (n : ℝ)) (by intros; simp),
      Finsupp.sum_of_support_subset D hS (fun v n => (n : ℝ) * baseHt s b v) (by intros; simp),
      Finsupp.sum_of_support_subset D hS (fun v n => ((n : ℝ) * ((n : ℝ) - 1) / 2) * baseHt s b v)
        (by intros; simp)]
  rw [Finset.sum_subset (Finset.offDiag_mono hS)
        (f := fun p => ((D p.1 : ℝ) * (D p.2 : ℝ)) * pairHt s p.1 p.2) ?_]
  intro p hp hnp
  rw [Finset.mem_offDiag] at hp hnp
  have : D p.1 = 0 ∨ D p.2 = 0 := by
    by_contra h
    push Not at h
    exact hnp ⟨Finsupp.mem_support_iff.mpr h.1, Finsupp.mem_support_iff.mpr h.2, hp.2.2⟩
  rcases this with h | h <;> simp [h]

open Classical in

theorem two_mul_heightForm_eq_NF {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    (D : Divisor (AlgebraicClosure ℚ) F) (S : Finset (Place (AlgebraicClosure ℚ) F))
    (hS : (D.erase b).support ⊆ S) :
    2 * heightForm s γ b D
      = NF S (fun v => ((D.erase b) v : ℝ)) (baseHt s b) (fun p => pairHt s p.1 p.2) (γ : ℝ) := by
  unfold heightForm
  rw [heightFormAux_eq_QA s γ b _ S hS, two_mul_QA]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem heightForm_single {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    {v : Place (AlgebraicClosure ℚ) F} (hv : v ≠ b) (n : ℤ) :
    heightForm s γ b (Finsupp.single v n) = (γ : ℝ) * (n : ℝ) ^ 2 * baseHt s b v := by
  classical
  have he : (Finsupp.single v n).erase b = Finsupp.single v n := Finsupp.erase_single_ne (Ne.symm hv)
  have hS : ((Finsupp.single v n).erase b).support ⊆ {v} := by
    rw [he]; exact Finsupp.support_single_subset
  have h1 := P2MQalg.two_mul_heightForm_eq_NF s γ b (Finsupp.single v n) {v} hS
  rw [P2MQalg.NF_singleton, he, Finsupp.single_eq_same] at h1
  linarith

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg
section LevelN
variable (N : ℕ) [NeZero N]

theorem JZero_heightForm_single {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.heightForm N s (Finsupp.single v n)
      = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) * (n : ℝ) ^ 2
          * baseHt s (cuspInftyBar N) v := by
  have := P2MQalg.heightForm_single s
    (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) (cuspInftyBar N) hv n
  simp at this
  exact this

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.heightForm N s (Finsupp.single v n)
      = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) * (n : ℝ) ^ 2
          * baseHt s (cuspInftyBar N) v :=
  P2MQalg.JZero_heightForm_single N s hv n
