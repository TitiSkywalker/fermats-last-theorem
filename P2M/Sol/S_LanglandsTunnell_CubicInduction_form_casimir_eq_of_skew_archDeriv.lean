import Mathlib
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_form_casimir_eq_of_skew_archDeriv

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

theorem solution
    (M : Submodule ℂ (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))
    (h5 : ∀ w ∈ M, ∀ i j : Fin 3, WhittakerBlock.archDeriv i j w ∈ M)
    (B : (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) → (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) → ℂ)
    (hherm : ∀ w ∈ M, ∀ w' ∈ M, B w' w = (starRingEnd ℂ) (B w w'))
    (hlin : ∀ (z : ℂ), ∀ w₁ ∈ M, ∀ w₂ ∈ M, ∀ w' ∈ M, B (z • w₁ + w₂) w' = z * B w₁ w' + B w₂ w')
    (hskew : ∀ w ∈ M, ∀ w' ∈ M, ∀ i j : Fin 3,
      B (WhittakerBlock.archDeriv i j w) w' = - B w (WhittakerBlock.archDeriv i j w'))
    (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ M) (w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw' : w' ∈ M) :
    B (WhittakerBlock.casimir1 w) w' = - B w (WhittakerBlock.casimir1 w') ∧
    B (WhittakerBlock.casimir2 w) w' = B w (WhittakerBlock.casimir2 w') ∧
    B (WhittakerBlock.casimir3 w) w' =
      - B w (fun g => ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
          WhittakerBlock.archDeriv i j (WhittakerBlock.archDeriv k i (WhittakerBlock.archDeriv j k w')) g) := by
  classical

  set D := WhittakerBlock.archDeriv with hDdef
  have hD : ∀ (i j : Fin 3), ∀ v ∈ M, D i j v ∈ M := fun i j v hv => h5 v hv i j

  have hadd1 : ∀ a ∈ M, ∀ b ∈ M, ∀ c ∈ M, B (a + b) c = B a c + B b c := by
    intro a ha b hb c hc
    have := hlin 1 a ha b hb c hc
    rwa [one_smul, one_mul] at this
  have hzero1 : ∀ c ∈ M, B 0 c = 0 := by
    intro c hc
    have := hadd1 0 M.zero_mem 0 M.zero_mem c hc
    rw [add_zero] at this
    linear_combination -this
  have hadd2 : ∀ a ∈ M, ∀ b ∈ M, ∀ c ∈ M, B a (b + c) = B a b + B a c := by
    intro a ha b hb c hc
    rw [hherm _ (M.add_mem hb hc) _ ha, hadd1 b hb c hc a ha, map_add, ← hherm _ hb _ ha, ← hherm _ hc _ ha]
  have hzero2 : ∀ a ∈ M, B a 0 = 0 := by
    intro a ha
    have := hadd2 a ha 0 M.zero_mem 0 M.zero_mem
    rw [add_zero] at this
    linear_combination -this
  have hsum1 : ∀ {ι : Type} (s : Finset ι) (f : ι → (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)),
      (∀ i, f i ∈ M) → ∀ c ∈ M, B (∑ i ∈ s, f i) c = ∑ i ∈ s, B (f i) c := by
    intro ι s f hf c hc
    induction s using Finset.induction_on with
    | empty => simp [hzero1 c hc]
    | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, hadd1 _ (hf a) _ (M.sum_mem (fun i _ => hf i)) c hc, ih]
  have hsum2 : ∀ {ι : Type} (s : Finset ι) (f : ι → (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)),
      (∀ i, f i ∈ M) → ∀ a ∈ M, B a (∑ i ∈ s, f i) = ∑ i ∈ s, B a (f i) := by
    intro ι s f hf a ha
    induction s using Finset.induction_on with
    | empty => simp [hzero2 a ha]
    | insert x s hx ih =>
      rw [Finset.sum_insert hx, Finset.sum_insert hx, hadd2 a ha _ (hf x) _ (M.sum_mem (fun i _ => hf i)), ih]

  have c1 : ∀ v, WhittakerBlock.casimir1 v = ∑ i : Fin 3, D i i v := by
    intro v; funext g; simp [WhittakerBlock.casimir1, Finset.sum_apply, hDdef]
  have c2 : ∀ v, WhittakerBlock.casimir2 v = ∑ i : Fin 3, ∑ j : Fin 3, D i j (D j i v) := by
    intro v; funext g; simp [WhittakerBlock.casimir2, Finset.sum_apply, hDdef]
  have c3 : ∀ v, WhittakerBlock.casimir3 v = ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D i j (D j k (D k i v)) := by
    intro v; funext g; simp [WhittakerBlock.casimir3, Finset.sum_apply, hDdef]
  have c3' : (fun g => ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        WhittakerBlock.archDeriv i j (WhittakerBlock.archDeriv k i (WhittakerBlock.archDeriv j k w')) g) =
      ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D i j (D k i (D j k w')) := by
    funext g; simp [Finset.sum_apply, hDdef]
  refine ⟨?_, ?_, ?_⟩
  ·
    rw [c1, c1, hsum1 _ _ (fun i => hD i i w hw) w' hw', hsum2 _ _ (fun i => hD i i w' hw') w hw,
      ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun i _ => hskew w hw w' hw' i i)
  ·
    rw [c2, c2, hsum1 _ _ (fun i => M.sum_mem (fun j _ => hD i j _ (hD j i w hw))) w' hw',
      hsum2 _ _ (fun i => M.sum_mem (fun j _ => hD i j _ (hD j i w' hw'))) w hw]
    have lhs : ∀ i, B (∑ j, D i j (D j i w)) w' = ∑ j, B w (D j i (D i j w')) := by
      intro i
      rw [hsum1 _ _ (fun j => hD i j _ (hD j i w hw)) w' hw']
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [hskew _ (hD j i w hw) w' hw', hskew w hw _ (hD i j w' hw'), neg_neg]
    have rhs : ∀ i, B w (∑ j, D i j (D j i w')) = ∑ j, B w (D i j (D j i w')) :=
      fun i => hsum2 _ _ (fun j => hD i j _ (hD j i w' hw')) w hw
    simp_rw [lhs, rhs]
    exact Finset.sum_comm
  ·
    rw [c3, c3',
      hsum1 _ _ (fun i => M.sum_mem (fun j _ => M.sum_mem (fun k _ => hD i j _ (hD j k _ (hD k i w hw))))) w' hw',
      hsum2 _ _ (fun i => M.sum_mem (fun j _ => M.sum_mem (fun k _ => hD i j _ (hD k i _ (hD j k w' hw'))))) w hw,
      ← Finset.sum_neg_distrib]
    have lhs : ∀ i, B (∑ j, ∑ k, D i j (D j k (D k i w))) w' = ∑ j, ∑ k, -B w (D k i (D j k (D i j w'))) := by
      intro i
      rw [hsum1 _ _ (fun j => M.sum_mem (fun k _ => hD i j _ (hD j k _ (hD k i w hw)))) w' hw']
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [hsum1 _ _ (fun k => hD i j _ (hD j k _ (hD k i w hw))) w' hw']
      refine Finset.sum_congr rfl (fun k _ => ?_)
      rw [hskew _ (hD j k _ (hD k i w hw)) w' hw', hskew _ (hD k i w hw) _ (hD i j w' hw'),
        hskew w hw _ (hD j k _ (hD i j w' hw')), neg_neg]
    have rhs : ∀ i, -B w (∑ j, ∑ k, D i j (D k i (D j k w'))) = ∑ j, ∑ k, -B w (D i j (D k i (D j k w'))) := by
      intro i
      rw [hsum2 _ _ (fun j => M.sum_mem (fun k _ => hD i j _ (hD k i _ (hD j k w' hw')))) w hw, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [hsum2 _ _ (fun k => hD i j _ (hD k i _ (hD j k w' hw'))) w hw, ← Finset.sum_neg_distrib]
    simp_rw [lhs, rhs]
    symm
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [Finset.sum_comm]

