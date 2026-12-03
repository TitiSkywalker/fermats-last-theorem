import Mathlib
import Definitions.Def_ModularCurve_JZeroHeightForm
import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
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
namespace P2MW.S_ModularCurve_JZero_heightForm_sub_baseMass_eq

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

open Classical in
theorem sum_offDiag_eq_sub (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ p ∈ S ×ˢ S, G p - ∑ p ∈ S.diag, G p := by
  rw [← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag S)]; ring

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg

variable {α : Type*}

open Classical in
theorem sum_offDiag_eq_sum_erase' (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ v ∈ S, ∑ w ∈ S.erase v, G (v, w) := by
  rw [sum_offDiag_eq_sub, Finset.sum_product, Finset.sum_diag, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun v hv => ?_
  rw [Finset.sum_erase_eq_sub hv]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem offDiag_pairHt_eq_sum_sum {r : ℕ} (s : Fin r → F) (D : Divisor (AlgebraicClosure ℚ) F) :
    (∑ p ∈ D.support.offDiag, ((D p.1 : ℝ) * (D p.2 : ℝ)) * pairHt s p.1 p.2)
      = D.sum fun v n => (D.erase v).sum fun w k => (n : ℝ) * (k : ℝ) * pairHt s v w := by
  classical
  rw [sum_offDiag_eq_sum_erase']
  simp only [Finsupp.sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finsupp.support_erase]
  exact Finset.sum_congr rfl fun w hw => by rw [Finsupp.erase_ne (Finset.ne_of_mem_erase hw)]

theorem heightForm_eq_sum_weight_mul_baseHt_sub {r : ℕ} (s : Fin r → F) (γ : ℤ)
    (b : Place (AlgebraicClosure ℚ) F) (D : Divisor (AlgebraicClosure ℚ) F) :
    heightForm s γ b D
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => ((D.erase b).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  classical
  unfold heightForm heightFormAux
  rw [offDiag_pairHt_eq_sum_sum]
  have hW : ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
      = ((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1)
          * ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v)
        + (2 * (γ : ℝ) - 2) * ((D.erase b).sum fun v n => ((n : ℝ) * ((n : ℝ) - 1) / 2) * baseHt s b v) := by
    simp only [Finsupp.sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun v _ => by ring
  rw [hW]; ring

theorem heightForm_sub_sum_mul_baseHt_eq {r : ℕ} (s : Fin r → F) (γ : ℤ)
    (b : Place (AlgebraicClosure ℚ) F) (D : Divisor (AlgebraicClosure ℚ) F) :
    heightForm s γ b D - ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v)
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 2) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => ((D.erase b).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  classical
  rw [heightForm_eq_sum_weight_mul_baseHt_sub]
  have : ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 2) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v) := by
    simp only [Finsupp.sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun v _ => by ring
  rw [this]; ring

section LevelN3
variable (N : ℕ) [NeZero N]

theorem JZero_offBaseMass_cast (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    (JZero.offBaseMass N D : ℝ) = (D.erase (cuspInftyBar N)).sum fun _ k => (k : ℝ) := by
  simp only [JZero.offBaseMass, Finsupp.sum, Int.cast_sum]

theorem JZero_heightForm_sub_baseMass_eq {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    JZero.heightForm N s D - JZero.baseMass N s D
      = ((D.erase (cuspInftyBar N)).sum fun v n =>
          (((genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ)
              + (JZero.offBaseMass N D : ℝ) - 2) * (n : ℝ)
            + (2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) - 2)
              * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s (cuspInftyBar N) v)
        - ((D.erase (cuspInftyBar N)).sum fun v n => ((D.erase (cuspInftyBar N)).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  rw [JZero_offBaseMass_cast]
  exact heightForm_sub_sum_mul_baseHt_eq s _ _ D

end LevelN3
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    JZero.heightForm N s D - JZero.baseMass N s D
      = ((D.erase (cuspInftyBar N)).sum fun v n =>
          (((genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ)
              + (JZero.offBaseMass N D : ℝ) - 2) * (n : ℝ)
            + (2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) - 2)
              * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s (cuspInftyBar N) v)
        - ((D.erase (cuspInftyBar N)).sum fun v n => ((D.erase (cuspInftyBar N)).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 :=
  P2MQalg.JZero_heightForm_sub_baseMass_eq N s D
