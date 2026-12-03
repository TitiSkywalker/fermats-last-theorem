import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib
import Definitions.Def_GroupCohomology_TangentSpace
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
namespace P2MW.S_groupCohomology_dualLiftToCochain_sub_mem_oneCoboundaries_iff

universe u

open scoped DualNumber RightActions
open TrivSqZeroExt groupCohomology

theorem w2aux_conj {A G : Type u} [Ring A] [Group G] {ρ₀ : G →* Aˣ} {ρ : G →* (A[ε])ˣ} (hρ : IsDualLift ρ₀ ρ)
    (m : A) (g : G) :
    ((dualUnit (1 : Aˣ) m * ρ g * (dualUnit (1 : Aˣ) m)⁻¹ : (A[ε])ˣ) : A[ε]).snd * ↑(ρ₀ g)⁻¹
      = dualLiftToCochain ρ₀ ρ g - (↑(ρ₀ g) * m * ↑(ρ₀ g)⁻¹ - m) := by
  have hsnd : ((dualUnit (1 : Aˣ) m * ρ g * (dualUnit (1 : Aˣ) m)⁻¹ : (A[ε])ˣ) : A[ε]).snd
      = (ρ g : A[ε]).snd + m * ↑(ρ₀ g) - ↑(ρ₀ g) * m := by
    rw [Units.val_mul, Units.val_mul, snd_mul, snd_mul, fst_mul]
    simp only [dualUnit_val_fst, Units.val_one, dualUnit_val_snd, mul_one, dualUnit_inv_val_fst,
      inv_one, dualUnit_inv_val_snd, one_mul, smul_eq_mul, op_smul_eq_mul, hρ g, mul_neg]
    abel
  rw [hsnd, sub_mul, add_mul, Units.mul_inv_cancel_right]
  unfold dualLiftToCochain
  abel

theorem solution
    {k A G : Type u} [CommRing k] [Ring A] [Algebra k A] [Group G]
    {ρ₀ : G →* Aˣ} {ρ ρ' : G →* (A[ε])ˣ} (hρ : IsDualLift ρ₀ ρ) (hρ' : IsDualLift ρ₀ ρ') :
    dualLiftToCochain ρ₀ ρ - dualLiftToCochain ρ₀ ρ' ∈ coboundaries₁ (adjointRep k ρ₀)
      ↔ ∃ w : (A[ε])ˣ, (w : A[ε]).fst = 1 ∧ ∀ g, ρ' g = w * ρ g * w⁻¹ := by
  constructor
  · rintro ⟨m, hm⟩
    refine ⟨dualUnit (1 : Aˣ) ((m : A)), by simp, fun g => ?_⟩

    have hmg : ↑(ρ₀ g) * (m : A) * ↑(ρ₀ g)⁻¹ - (m : A)
        = dualLiftToCochain ρ₀ ρ g - dualLiftToCochain ρ₀ ρ' g := by
      have h1 := congrFun hm g
      simp at h1
      exact h1

    have hconj : ∀ g : G, ((dualUnit (1 : Aˣ) (m : A) * ρ g
        * (dualUnit (1 : Aˣ) (m : A))⁻¹ : (A[ε])ˣ) : A[ε]).fst = ↑(ρ₀ g) := by
      intro g
      rw [Units.val_mul, Units.val_mul, fst_mul, fst_mul, dualUnit_val_fst, dualUnit_inv_val_fst,
        Units.val_one, inv_one, Units.val_one, one_mul, mul_one]
      exact hρ g

    have hcochain : (ρ' g : A[ε]).snd * ↑(ρ₀ g)⁻¹
        = ((dualUnit (1 : Aˣ) (m : A) * ρ g
            * (dualUnit (1 : Aˣ) (m : A))⁻¹ : (A[ε])ˣ) : A[ε]).snd * ↑(ρ₀ g)⁻¹ := by
      rw [w2aux_conj hρ (m : A) g, hmg]
      show dualLiftToCochain ρ₀ ρ' g = _
      abel

    apply Units.ext
    refine TrivSqZeroExt.ext ((hρ' g).trans (hconj g).symm) ?_
    have h2 := congrArg (fun x => x * (↑(ρ₀ g) : A)) hcochain
    simpa only [Units.inv_mul_cancel_right] using h2
  · rintro ⟨w, hw, hconj⟩
    refine ⟨(w : A[ε]).snd, funext fun g => ?_⟩

    have hw' : w = dualUnit (1 : Aˣ) ((w : A[ε]).snd) := by
      have h3 := eq_dualUnit_of_fst_eq (w := w) (u := 1) (by simpa using hw)
      simpa using h3
    have hkey : dualLiftToCochain ρ₀ ρ' g
        = dualLiftToCochain ρ₀ ρ g
            - (↑(ρ₀ g) * (w : A[ε]).snd * ↑(ρ₀ g)⁻¹ - (w : A[ε]).snd) := by
      have h4 : ρ' g = dualUnit (1 : Aˣ) ((w : A[ε]).snd) * ρ g
          * (dualUnit (1 : Aˣ) ((w : A[ε]).snd))⁻¹ := by
        rw [← hw']
        exact hconj g
      show (ρ' g : A[ε]).snd * ↑(ρ₀ g)⁻¹ = _
      rw [h4]
      exact w2aux_conj hρ _ g
    show ↑(ρ₀ g) * (w : A[ε]).snd * ↑(ρ₀ g)⁻¹ - (w : A[ε]).snd
        = dualLiftToCochain ρ₀ ρ g - dualLiftToCochain ρ₀ ρ' g
    rw [hkey]
    abel
