import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib
import Definitions.Def_ModularCurve_X1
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
namespace P2MW.S_ModularCurve_qExpFunctionFieldC_eq_adjoin_image_coeffMap_qExpFunctionFieldC

set_option autoImplicit false

open scoped MatrixGroups

theorem solution
    (k : Type*) [Field k] (K : Type*) [Field K] [Algebra k K]
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) :
    ModularCurve.qExpFunctionFieldC K Γ =
      IntermediateField.adjoin K
        (⇑(ModularCurve.coeffMap (algebraMap k K)) '' (ModularCurve.qExpFunctionFieldC k Γ : Set (LaurentSeries k))) := by
  classical
  set f : LaurentSeries k →+* LaurentSeries K := ModularCurve.coeffMap (algebraMap k K) with hf

  have hfC : ∀ c : k, f (algebraMap k (LaurentSeries k) c) = algebraMap K (LaurentSeries K) (algebraMap k K c) := by
    intro c
    rw [hf, ModularCurve.algebraMap_laurentSeries_eq_single, ModularCurve.algebraMap_laurentSeries_eq_single,
      ModularCurve.coeffMap_single]
  have hfinj : Function.Injective f := by
    intro x y hxy
    ext n
    have := congrArg (fun z : LaurentSeries K => z.coeff n) hxy
    simpa [hf, ModularCurve.coeffMap_coeff] using this

  have hS : ∀ p : PowerSeries ℤ, ModularCurve.intSeriesC K p = f (ModularCurve.intSeriesC k p) := by
    intro p
    ext n
    simp only [hf, ModularCurve.intSeriesC, ModularCurve.coeffMap_coeff]
    change ((PowerSeries.map (Int.castRingHom K) p : PowerSeries K) : LaurentSeries K).coeff n =
      algebraMap k K ((((PowerSeries.map (Int.castRingHom k) p : PowerSeries k)) : LaurentSeries k).coeff n)
    rw [PowerSeries.coeff_coe, PowerSeries.coeff_coe]
    split_ifs with h
    · simp
    · simp [PowerSeries.coeff_map, map_intCast]

  have hR : ModularCurve.intFormRatiosC K Γ = f '' ModularCurve.intFormRatiosC k Γ := by
    ext x
    constructor
    · rintro ⟨w, F₁, G₁, pf, pg, hF₁, hG₁, hg0, rfl⟩
      refine ⟨ModularCurve.intSeriesC k pf / ModularCurve.intSeriesC k pg, ⟨w, F₁, G₁, pf, pg, hF₁, hG₁, ?_, rfl⟩, ?_⟩
      · intro h
        apply hg0
        rw [hS, h, map_zero]
      · rw [map_div₀, ← hS, ← hS]
    · rintro ⟨y, ⟨w, F₁, G₁, pf, pg, hF₁, hG₁, hg0, rfl⟩, rfl⟩
      refine ⟨w, F₁, G₁, pf, pg, hF₁, hG₁, ?_, ?_⟩
      · intro h
        apply hg0
        apply hfinj
        rw [← hS, h, map_zero]
      · rw [map_div₀, ← hS, ← hS]

  apply le_antisymm
  ·
    change IntermediateField.adjoin K (ModularCurve.intFormRatiosC K Γ) ≤ _
    rw [hR]
    exact IntermediateField.adjoin.mono K _ _ (Set.image_mono (ModularCurve.intFormRatiosC_subset k Γ))
  ·
    rw [IntermediateField.adjoin_le_iff]
    rintro x ⟨y, hy, rfl⟩
    change y ∈ IntermediateField.adjoin k (ModularCurve.intFormRatiosC k Γ) at hy
    induction hy using IntermediateField.adjoin_induction with
    | mem z hz =>
        apply ModularCurve.intFormRatiosC_subset K Γ
        rw [hR]
        exact ⟨z, hz, rfl⟩
    | algebraMap c =>
        rw [hfC]
        exact IntermediateField.algebraMap_mem _ _
    | add z w _ _ hz hw =>
        rw [map_add]
        exact add_mem hz hw
    | inv z _ hz =>
        rw [map_inv₀]
        exact inv_mem hz
    | mul z w _ _ hz hw =>
        rw [map_mul]
        exact mul_mem hz hw
