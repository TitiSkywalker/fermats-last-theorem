import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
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
namespace P2MW.S_MvFormalGroup_CartierModule_frobenius_smul_eq_of_graded_frobenius_expansion_of_frobenius_eq

set_option autoImplicit false

universe u

open MvFormalGroup MvFormalGroup.CartierModule

namespace TwistAux

variable {p : ℕ} [hp : Fact p.Prime] {B : Type u} [CommRing B] {d : ℕ} {Φ : MvFormalGroup d B} [Φ.IsComm]

theorem smul_verschiebungInt_iterate (w : WittVector p B) (y : CartierModule p Φ) (m : ℕ) :
    w • (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] y =
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] ((⇑(WittVector.frobenius (p := p) (R := B)))^[m] w • y) := by
  induction m generalizing w with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', smul_verschiebungInt, ih, ← Function.iterate_succ_apply,
      Function.iterate_succ_apply' (⇑(verschiebungInt (p := p) (Φ := Φ)))]

theorem frobenius_iterate_eq (w : Fin 2 → WittVector p B)
    (hw : ∀ i : Fin 2, WittVector.frobenius (w i) = w (i + 1)) (k : ℕ) (i : Fin 2) :
    (⇑(WittVector.frobenius (p := p) (R := B)))^[k] (w i) = w ⟨((i : ℕ) + k) % 2, Nat.mod_lt _ two_pos⟩ := by
  induction k generalizing i with
  | zero =>
    simp only [Function.iterate_zero, id_eq, Nat.add_zero]
    congr 1
    exact Fin.ext (Nat.mod_eq_of_lt i.isLt).symm
  | succ k ih =>
    rw [Function.iterate_succ_apply, hw, ih]
    congr 1
    apply Fin.ext
    simp only [Fin.val_add, Fin.val_one]
    omega

end TwistAux

open TwistAux in

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (Φ : MvFormalGroup 2 B) [Φ.IsComm]
    (f : Fin 2 → MvFormalGroup.CartierModule p Φ)
    (c : ℕ → Fin 2 → Fin 2 → B)
    (hc : ∀ (m : ℕ) (i l : Fin 2), (l : ℕ) ≠ (m + i + 1) % 2 → c m i l = 0)
    (h : ℕ → Fin 2 → MvFormalGroup.CartierModule p Φ)
    (hexp : ∀ (N : ℕ) (i : Fin 2), MvFormalGroup.CartierModule.frobenius (f i) =
      (∑ m ∈ Finset.range N, (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l : Fin 2, MvFormalGroup.CartierModule.homothety (c m i l) (f l))) +
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[N] (h N i))
    (w : Fin 2 → WittVector p B)
    (hw : ∀ i : Fin 2, WittVector.frobenius (w i) = w (i + 1)) :
    ∀ (N : ℕ) (i : Fin 2), MvFormalGroup.CartierModule.frobenius (w i • f i) =
      (∑ m ∈ Finset.range N, (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l : Fin 2, MvFormalGroup.CartierModule.homothety (c m i l) (w l • f l))) +
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[N]
          ((⇑(WittVector.frobenius (p := p) (R := B)))^[N + 1] (w i) • h N i) := by
  intro N i
  rw [frobenius_smul, hexp N i, smul_add, Finset.smul_sum, hw,
    smul_verschiebungInt_iterate (w (i + 1)) (h N i) N]
  have hlast : (⇑(WittVector.frobenius (p := p) (R := B)))^[N] (w (i + 1)) =
      (⇑(WittVector.frobenius (p := p) (R := B)))^[N + 1] (w i) := by
    rw [Function.iterate_succ_apply, hw]
  have hsum : (∑ m ∈ Finset.range N, w (i + 1) •
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (∑ l : Fin 2, homothety (c m i l) (f l))) =
      ∑ m ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]
        (∑ l : Fin 2, homothety (c m i l) (w l • f l)) := by
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [smul_verschiebungInt_iterate (w (i + 1)) _ m, Finset.smul_sum]
    refine congrArg ((⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]) ?_
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [← homothety_smul_witt]
    by_cases hcl : c m i l = 0
    · rw [hcl, homothety_zero_left, homothety_zero_left]
    · have hl : (l : ℕ) = (m + i + 1) % 2 := by
        by_contra hne; exact hcl (hc m i l hne)
      have hidx : (⇑(WittVector.frobenius (p := p) (R := B)))^[m] (w (i + 1)) = w l := by
        rw [← hw, ← Function.iterate_succ_apply, frobenius_iterate_eq w hw (m + 1) i]
        congr 1
        apply Fin.ext
        simp only
        omega
      rw [hidx]
  rw [hsum, hlast]
