import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_NumberField_AdelicLevel
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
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
namespace P2MW.S_AutomorphicForm_contDiff_and_hasCompactSupport_prod_norm_archEval_pow_rpow_mul_of_tsupport

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel IsDedekindDomain

noncomputable section

namespace URS

variable (K : Type) [Field K] [NumberField K]

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion

theorem unit_apply_ne_zero (p : (InfiniteAdeleRing K)ˣ) (v : InfinitePlace K) : (p : InfiniteAdeleRing K) v ≠ 0 := by
  intro h
  have h1 : (p : InfiniteAdeleRing K) v * ((p⁻¹ : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K) v = 1 :=
    congrArg (fun z : InfiniteAdeleRing K => z v) p.mul_inv
  rw [h, zero_mul] at h1
  exact zero_ne_one h1

open scoped Classical in
theorem norm_symm_apply_of_isReal (X : NumberField.mixedEmbedding.mixedSpace K) (w : InfinitePlace K) (hw : w.IsReal) :
    ‖((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm X) w‖ = ‖X.1 ⟨w, hw⟩‖ := by
  have h := congrArg (fun Y : NumberField.mixedEmbedding.mixedSpace K => Y.1 ⟨w, hw⟩) ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).apply_symm_apply X)
  simp only [NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace_apply] at h
  rw [← h, (isometry_extensionEmbeddingOfIsReal hw).norm_map_of_map_zero (map_zero _)]

open scoped Classical in
theorem norm_symm_apply_of_isComplex (X : NumberField.mixedEmbedding.mixedSpace K) (w : InfinitePlace K) (hw : w.IsComplex) :
    ‖((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm X) w‖ = ‖X.2 ⟨w, hw⟩‖ := by
  have h := congrArg (fun Y : NumberField.mixedEmbedding.mixedSpace K => Y.2 ⟨w, hw⟩) ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).apply_symm_apply X)
  simp only [NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace_apply] at h
  rw [← h, (isometry_extensionEmbedding w).norm_map_of_map_zero (map_zero _)]

open scoped Classical in
theorem contDiffAt_normComp (w : InfinitePlace K) (p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K)
    (hp : ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0)) w ≠ 0) :
    ContDiffAt ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => ‖((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p' 0)) w‖) p := by
  have h0 : ContDiff ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => p' 0) :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => NumberField.mixedEmbedding.mixedSpace K) 0).contDiff
  by_cases hw : w.IsReal
  · have e : (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => ‖((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p' 0)) w‖) =
        fun p' => ‖(p' 0).1 ⟨w, hw⟩‖ := funext fun p' => norm_symm_apply_of_isReal K (p' 0) w hw
    rw [e]
    have hne : (p 0).1 ⟨w, hw⟩ ≠ 0 := by
      intro h; apply hp
      rw [← norm_eq_zero, norm_symm_apply_of_isReal K _ w hw, h, norm_zero]
    have hlin : ContDiff ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => (p' 0).1 ⟨w, hw⟩) :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : {v : InfinitePlace K // v.IsReal} => ℝ) ⟨w, hw⟩).contDiff.comp
        (contDiff_fst.comp h0)
    exact (contDiffAt_norm ℝ hne).comp p hlin.contDiffAt
  · have hw' : w.IsComplex := not_isReal_iff_isComplex.mp hw
    have e : (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => ‖((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p' 0)) w‖) =
        fun p' => ‖(p' 0).2 ⟨w, hw'⟩‖ := funext fun p' => norm_symm_apply_of_isComplex K (p' 0) w hw'
    rw [e]
    have hne : (p 0).2 ⟨w, hw'⟩ ≠ 0 := by
      intro h; apply hp
      rw [← norm_eq_zero, norm_symm_apply_of_isComplex K _ w hw', h, norm_zero]
    have hlin : ContDiff ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K => (p' 0).2 ⟨w, hw'⟩) :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : {v : InfinitePlace K // v.IsComplex} => ℂ) ⟨w, hw'⟩).contDiff.comp
        (contDiff_snd.comp h0)
    exact (contDiffAt_norm ℝ hne).comp p hlin.contDiffAt

end URS

end

open scoped Classical in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (F : (Fin 2 → NumberField.mixedEmbedding.mixedSpace K) → ℂ) (hF : ContDiff ℝ (⊤ : ℕ∞) F)
    (hFc : HasCompactSupport F)
    (hFu : ∃ Ca : Set ((InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ), IsCompact Ca ∧
        ∀ p ∈ tsupport F, ∃ q ∈ Ca,
          p = ![NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)])
    (s : ℝ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
        ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0))‖ ^ w.mult) ^ s
            : ℝ) : ℂ)) * F p) ∧
    HasCompactSupport (fun p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
        ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0))‖ ^ w.mult) ^ s
            : ℝ) : ℂ)) * F p) ∧
    ∃ Ca : Set ((InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ), IsCompact Ca ∧
      ∀ p ∈ tsupport (fun p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
        ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0))‖ ^ w.mult) ^ s
            : ℝ) : ℂ)) * F p), ∃ q ∈ Ca,
          p = ![NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)] := by
  classical
  have hsub : tsupport (fun p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
        ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0))‖ ^ w.mult) ^ s
            : ℝ) : ℂ)) * F p) ⊆ tsupport F :=
    tsupport_mul_subset_right
  refine ⟨?_, hFc.mul_left, ?_⟩
  · rw [contDiff_iff_contDiffAt]
    intro p
    by_cases hp : p ∈ tsupport F
    · obtain ⟨Ca, -, hq⟩ := hFu
      obtain ⟨q, -, rfl⟩ := hq p hp
      have hne : ∀ w : NumberField.InfinitePlace K,
          ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm ((![NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)] :
              Fin 2 → NumberField.mixedEmbedding.mixedSpace K) 0)) w ≠ 0 := by
        intro w
        simp only [Matrix.cons_val_zero, RingEquiv.symm_apply_apply]
        exact URS.unit_apply_ne_zero K q.1 w
      have hM : ContDiffAt ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
          ∏ w : NumberField.InfinitePlace K, ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p' 0))‖ ^ w.mult) _ :=
        contDiffAt_prod fun w _ => (URS.contDiffAt_normComp K w _ (hne w)).pow _
      have hMne : (∏ w : NumberField.InfinitePlace K,
          ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm
            ((![NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)] :
              Fin 2 → NumberField.mixedEmbedding.mixedSpace K) 0))‖ ^ w.mult) ≠ 0 :=
        Finset.prod_ne_zero_iff.mpr fun w _ => pow_ne_zero _ (norm_ne_zero_iff.mpr (hne w))
      have hMs := hM.rpow_const_of_ne (p := s) hMne
      have hC : ContDiffAt ℝ (⊤ : ℕ∞) (fun p' : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
          ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p' 0))‖ ^ w.mult) ^ s : ℝ) : ℂ))) _ :=
        (Complex.ofRealCLM.contDiff.contDiffAt).comp _ hMs
      exact hC.mul hF.contDiffAt
    · have hF0 : F =ᶠ[nhds p] 0 := notMem_tsupport_iff_eventuallyEq.mp hp
      have hG0 : (fun p : Fin 2 → NumberField.mixedEmbedding.mixedSpace K =>
          ((((∏ w : NumberField.InfinitePlace K,
            ‖NumberField.AdelicLevel.archEval K w ((NumberField.InfiniteAdeleRing.ringEquiv_mixedSpace K).symm (p 0))‖ ^ w.mult) ^ s
            : ℝ) : ℂ)) * F p) =ᶠ[nhds p] (fun _ => 0) := by
        filter_upwards [hF0] with x hx
        simp only [Pi.zero_apply] at hx
        rw [hx, mul_zero]
      exact contDiffAt_const.congr_of_eventuallyEq hG0
  · obtain ⟨Ca, hCa, hq⟩ := hFu
    exact ⟨Ca, hCa, fun p hp => hq p (hsub hp)⟩
