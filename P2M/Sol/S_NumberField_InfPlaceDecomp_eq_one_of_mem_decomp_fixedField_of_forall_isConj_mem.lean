import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib
import Definitions.Def_NumberField_ArchimedeanIdeleModule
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
namespace P2MW.S_NumberField_InfPlaceDecomp_eq_one_of_mem_decomp_fixedField_of_forall_isConj_mem
set_option autoImplicit false
set_option maxHeartbeats 800000
open NumberField

theorem solution
    (E C : Type) [Field E] [NumberField E] [Field C] [NumberField C] [Algebra E C] [IsGalois E C]
    (M : Subgroup (C ≃ₐ[E] C))
    (hM : ∀ (φ : C →+* ℂ) (σ : C ≃ₐ[E] C), NumberField.ComplexEmbedding.IsConj φ σ → σ ∈ M)
    [IsGalois E (IntermediateField.fixedField M)] :
    ∀ (w : InfinitePlace (IntermediateField.fixedField M)) (g : (IntermediateField.fixedField M) ≃ₐ[E] (IntermediateField.fixedField M)),
      g ∈ NumberField.InfPlaceDecomp.decomp E (IntermediateField.fixedField M) w → g = 1 := by
  intro w g hg

  suffices hunr : w.IsUnramified E by
    have hbot := (NumberField.InfinitePlace.isUnramified_iff_stabilizer_eq_bot.1 hunr)
    have : g ∈ (⊥ : Subgroup ((IntermediateField.fixedField M) ≃ₐ[E] (IntermediateField.fixedField M))) := by
      rw [← hbot]; exact hg
    exact Subgroup.mem_bot.1 this

  obtain ⟨W, hW⟩ := NumberField.InfinitePlace.comap_surjective (k := ↥(IntermediateField.fixedField M)) (K := C) w
  change W.comap (algebraMap (↥(IntermediateField.fixedField M)) C) = w at hW
  rw [NumberField.InfinitePlace.isUnramified_iff]
  by_cases hE : (W.comap (algebraMap E C)).IsComplex
  ·
    right
    rw [← hW, ← NumberField.InfinitePlace.comap_comp, ← IsScalarTower.algebraMap_eq]
    exact hE
  left
  by_cases hWr : W.IsReal
  · rw [← hW]
    exact hWr.comap _

  have hram : W.IsRamified E := by
    rw [NumberField.InfinitePlace.isRamified_iff]
    exact ⟨NumberField.InfinitePlace.not_isReal_iff_isComplex.1 hWr, NumberField.InfinitePlace.not_isComplex_iff_isReal.1 hE⟩
  have hcard := NumberField.InfinitePlace.isRamified_iff_card_stabilizer_eq_two.1 hram
  have hne : MulAction.stabilizer (C ≃ₐ[E] C) W ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hcard
    exact absurd hcard (by decide)
  obtain ⟨⟨c, hc⟩, hc1'⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1 hne
  have hc1 : c ≠ 1 := fun h => hc1' (Subtype.ext h)
  rw [← NumberField.InfinitePlace.mk_embedding W] at hc
  have hconj : NumberField.ComplexEmbedding.IsConj W.embedding c :=
    ((NumberField.InfinitePlace.mem_stabilizer_mk_iff W.embedding c).1 hc).resolve_left hc1

  have hfix : ∀ x : ↥(IntermediateField.fixedField M), c (x : C) = x := fun x =>
    (IntermediateField.mem_fixedField_iff M (x : C)).1 x.2 c (hM _ c hconj)

  have hψ : NumberField.ComplexEmbedding.IsReal (W.embedding.comp (algebraMap (↥(IntermediateField.fixedField M)) C)) := by
    rw [NumberField.ComplexEmbedding.IsReal, IsSelfAdjoint]
    apply RingHom.ext
    intro x
    change star (W.embedding (algebraMap _ C x)) = W.embedding (algebraMap _ C x)
    rw [← hconj.eq]
    exact congrArg W.embedding (hfix x)
  rw [← hW, ← NumberField.InfinitePlace.mk_embedding W, NumberField.InfinitePlace.comap_mk, NumberField.InfinitePlace.isReal_mk_iff]
  exact hψ
