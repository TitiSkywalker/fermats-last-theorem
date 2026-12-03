import Definitions.Def_AlgebraicCurve_GluedPic0
import Definitions.Def_AlgebraicCurve_AdelicIndex
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.LinearAlgebra.RootSystem.Defs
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
namespace P2MW.S_AlgebraicCurve_GluedPic0_nodeUnit_eq_zero_iff_of_constantsAreBase

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.GluedPic0

private theorem aux_unglue {K F : Type*} [Field K] [Field F] [Algebra K F]
    (S : Finset (Place K F × Place K F))
    (hconst : ∀ g : F, g ≠ 0 → (∀ v : Place K F, v.ord g = 0) → ∃ c : K, algebraMap K F c = g)
    (w : ↥S → Additive Kˣ) :
    nodeUnit S w = 0 ↔ ∃ c : Kˣ, w = fun _ => Additive.ofMul c := by
  constructor
  · rw [nodeUnit_apply, mk_eq_zero_iff]
    rintro ⟨g₁, g₂, a, b, hg₁, hg₂, h₁, h₂, hv, hw⟩
    obtain ⟨c₁, hc₁⟩ := hconst g₁ hg₁ fun v => by simpa using (h₁ v).symm
    obtain ⟨c₂, hc₂⟩ := hconst g₂ hg₂ fun v => by simpa using (h₂ v).symm
    have hc₁0 : c₁ ≠ 0 := by
      rintro rfl
      exact hg₁ (by rw [← hc₁, map_zero])
    have hc₂0 : c₂ ≠ 0 := by
      rintro rfl
      exact hg₂ (by rw [← hc₂, map_zero])
    have hv₁ : ∀ s : ↥S, (s : Place K F × Place K F).1.HasValue g₁ c₁ := fun s => by
      simpa only [hc₁] using (s : Place K F × Place K F).1.hasValue_algebraMap c₁
    have hv₂ : ∀ s : ↥S, (s : Place K F × Place K F).2.HasValue g₂ c₂ := fun s => by
      simpa only [hc₂] using (s : Place K F × Place K F).2.hasValue_algebraMap c₂
    have ha : ∀ s, a s = Units.mk0 c₁ hc₁0 := fun s =>
      Units.ext (((hv s).1.unique (hv₁ s)).trans (Units.val_mk0 hc₁0).symm)
    have hb : ∀ s, b s = Units.mk0 c₂ hc₂0 := fun s =>
      Units.ext (((hv s).2.unique (hv₂ s)).trans (Units.val_mk0 hc₂0).symm)
    refine ⟨Units.mk0 c₁ hc₁0 / Units.mk0 c₂ hc₂0, ?_⟩
    have hw' : w = fun s => Additive.ofMul (a s / b s) := hw
    rw [hw']
    funext s
    rw [ha s, hb s]
  · rintro ⟨c, rfl⟩
    exact nodeUnit_const S c

theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (hCB : ConstantsAreBase K F)
    (S : Finset (Place K F × Place K F)) (w : ↥S → Additive Kˣ) :
    nodeUnit S w = 0 ↔ ∃ c : Kˣ, w = fun _ => Additive.ofMul c := by
  refine aux_unglue S ?_ w
  intro g hg hgord
  have heq : LSpace (0 : Divisor K F) = LinearMap.range (Algebra.linearMap K F) := hCB
  have hmem : g ∈ LSpace (0 : Divisor K F) := by
    rw [mem_lSpace_iff_ord]
    exact Or.inr fun v => by simp [hgord v]
  rw [heq] at hmem
  obtain ⟨c, hc⟩ := LinearMap.mem_range.mp hmem
  exact ⟨c, by simpa [Algebra.linearMap_apply] using hc⟩
