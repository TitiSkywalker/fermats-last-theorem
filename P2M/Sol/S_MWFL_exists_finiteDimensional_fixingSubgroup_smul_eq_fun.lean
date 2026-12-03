import Definitions.Def_ModularCurve_ArithmeticGalois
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
namespace P2MW.S_MWFL_exists_finiteDimensional_fixingSubgroup_smul_eq_fun

open ModularCurve AlgebraicCurve

noncomputable section

open IntermediateField Polynomial
open scoped Pointwise

private abbrev Qbar := AlgebraicClosure ℚ

private abbrev FF (N : ℕ) : Type _ :=
  ↥(laurentBaseChange Qbar (modularFunctionFieldFull N))

private theorem mwfl_mem_left {L₁ L₂ : IntermediateField ℚ Qbar} {a : Qbar} (ha : a ∈ L₁) :
    a ∈ L₁ ⊔ L₂ :=
  SetLike.le_def.mp le_sup_left ha

private theorem mwfl_mem_right {L₁ L₂ : IntermediateField ℚ Qbar} {a : Qbar} (ha : a ∈ L₂) :
    a ∈ L₁ ⊔ L₂ :=
  SetLike.le_def.mp le_sup_right ha

private theorem mwfl_isIntegral (a : Qbar) : IsIntegral ℚ a := by
  have h : Algebra.IsAlgebraic ℚ Qbar := by
    convert AlgebraicClosure.isAlgebraic ℚ
    rfl
    rfl
  exact (Algebra.isAlgebraic_iff_isIntegral.mp h).isIntegral a

private theorem mwfl_coeff_level (N : ℕ) [NeZero N] {z : LaurentSeries Qbar}
    (hz : z ∈ laurentBaseChange Qbar (modularFunctionFieldFull N)) :
    ∃ L : IntermediateField ℚ Qbar, FiniteDimensional ℚ L ∧
      ∀ σ : Qbar ≃ₐ[ℚ] Qbar, (∀ a ∈ L, σ a = a) →
        coeffMap (σ : Qbar →+* Qbar) z = z := by
  have hbot : FiniteDimensional ℚ (⊥ : IntermediateField ℚ Qbar) :=
    (IntermediateField.botEquiv ℚ Qbar).symm.toLinearEquiv.finiteDimensional
  rw [mem_laurentBaseChange_iff] at hz
  induction hz using Subfield.closure_induction with
  | mem y hy =>
    rcases hy with ⟨a, rfl⟩ | ⟨w, hw, rfl⟩
    · exact ⟨IntermediateField.adjoin ℚ {a},
        IntermediateField.adjoin.finiteDimensional (mwfl_isIntegral a),
        fun σ hσ => by
          rw [coeffMap_algebraMap]
          exact congrArg _ (hσ a (IntermediateField.mem_adjoin_simple_self ℚ a))⟩
    · exact ⟨⊥, hbot, fun σ _ => coeffMap_coeffEmb σ w⟩
  | one => exact ⟨⊥, hbot, fun σ _ => map_one _⟩
  | add x y _ _ hx hy =>
    obtain ⟨L₁, h₁, f₁⟩ := hx
    obtain ⟨L₂, h₂, f₂⟩ := hy
    haveI := h₁; haveI := h₂
    exact ⟨L₁ ⊔ L₂, IntermediateField.finiteDimensional_sup L₁ L₂, fun σ hσ => by
      rw [map_add, f₁ σ (fun a ha => hσ a (mwfl_mem_left ha)),
        f₂ σ (fun a ha => hσ a (mwfl_mem_right ha))]⟩
  | neg x _ hx =>
    obtain ⟨L, h, f⟩ := hx
    exact ⟨L, h, fun σ hσ => by rw [map_neg, f σ hσ]⟩
  | inv x _ hx =>
    obtain ⟨L, h, f⟩ := hx
    exact ⟨L, h, fun σ hσ => by rw [map_inv₀, f σ hσ]⟩
  | mul x y _ _ hx hy =>
    obtain ⟨L₁, h₁, f₁⟩ := hx
    obtain ⟨L₂, h₂, f₂⟩ := hy
    haveI := h₁; haveI := h₂
    exact ⟨L₁ ⊔ L₂, IntermediateField.finiteDimensional_sup L₁ L₂, fun σ hσ => by
      rw [map_mul, f₁ σ (fun a ha => hσ a (mwfl_mem_left ha)),
        f₂ σ (fun a ha => hσ a (mwfl_mem_right ha))]⟩

private theorem mwfl_element_level (N : ℕ) [NeZero N] (z : FF N) :
    ∃ L : IntermediateField ℚ Qbar, FiniteDimensional ℚ L ∧
      ∀ σ : Qbar ≃ₐ[ℚ] Qbar, (∀ a ∈ L, σ a = a) →
        arithmeticGalois (modularFunctionFieldFull N) σ • z = z := by
  obtain ⟨L, hL, hfix⟩ := mwfl_coeff_level N z.2
  refine ⟨L, hL, fun σ hσ => Subtype.ext ?_⟩
  rw [coe_arithmeticGalois_smul]
  exact hfix σ hσ

theorem solution (N : ℕ) [NeZero N]
    (z : modularFunctionFieldBar N) :
    ∃ L₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ L₀ ∧
      ∀ σ ∈ L₀.fixingSubgroup, arithmeticGalois (modularFunctionFieldFull N) σ • z = z := by
  obtain ⟨L, hL, hfix⟩ := mwfl_element_level N z
  exact ⟨L, hL, fun σ hσ =>
    hfix σ ((IntermediateField.mem_fixingSubgroup_iff L σ).mp hσ)⟩
