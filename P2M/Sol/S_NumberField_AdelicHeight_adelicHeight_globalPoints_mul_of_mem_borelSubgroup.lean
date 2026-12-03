import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib
import Definitions.Def_NumberField_AdelicHeight
import Definitions.Def_AutomorphicForm_BorelSubgroup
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
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_NumberField_AdelicHeight_adelicHeight_globalPoints_mul_of_mem_borelSubgroup

set_option autoImplicit false

open NumberField IsDedekindDomain Matrix
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCoordinates AutomorphicForm.SiegelReduction NumberField.AdelicLevel NumberField.InfinitePlace NumberField.AdelicHeight

namespace R1HeightBorel

section Local

variable {L : Type*} [NormedField L]

private theorem coe_mul' (s g : GL (Fin 2) L) :
    ((s * g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L)
      = (s : Matrix (Fin 2) (Fin 2) L) * (g : Matrix (Fin 2) (Fin 2) L) := rfl

theorem bottom_row_mul {s : GL (Fin 2) L} (h10 : (s : Matrix (Fin 2) (Fin 2) L) 1 0 = 0)
    (g : GL (Fin 2) L) (j : Fin 2) :
    ((s * g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 1 j
      = (s : Matrix (Fin 2) (Fin 2) L) 1 1 * (g : Matrix (Fin 2) (Fin 2) L) 1 j := by
  rw [coe_mul', Matrix.mul_apply, Fin.sum_univ_two, h10]
  ring

theorem norm_s11_ne_zero {s : GL (Fin 2) L} (h10 : (s : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    ‖(s : Matrix (Fin 2) (Fin 2) L) 1 1‖ ≠ 0 := by
  have hdet := (Matrix.isUnits_det_units s).ne_zero
  rw [Matrix.det_fin_two, h10, mul_zero, sub_zero] at hdet
  exact norm_ne_zero_iff.mpr (right_ne_zero_of_mul hdet)

theorem norm_det_mul_of_upper {s : GL (Fin 2) L} (h10 : (s : Matrix (Fin 2) (Fin 2) L) 1 0 = 0)
    (g : GL (Fin 2) L) :
    ‖((s * g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).det‖
      = ‖(s : Matrix (Fin 2) (Fin 2) L) 0 0‖ * ‖(s : Matrix (Fin 2) (Fin 2) L) 1 1‖
          * ‖(g : Matrix (Fin 2) (Fin 2) L).det‖ := by
  have hdets : (s : Matrix (Fin 2) (Fin 2) L).det
      = (s : Matrix (Fin 2) (Fin 2) L) 0 0 * (s : Matrix (Fin 2) (Fin 2) L) 1 1 := by
    rw [Matrix.det_fin_two, h10, mul_zero, sub_zero]
  rw [coe_mul', Matrix.det_mul, hdets, norm_mul, norm_mul]

theorem localHeight_mul_of_upper {s : GL (Fin 2) L} (h10 : (s : Matrix (Fin 2) (Fin 2) L) 1 0 = 0)
    (g : GL (Fin 2) L) :
    localHeight (s * g)
      = ‖(s : Matrix (Fin 2) (Fin 2) L) 0 0‖ / ‖(s : Matrix (Fin 2) (Fin 2) L) 1 1‖ * localHeight g := by
  have hrow := rowNormSq_scalar_entries_mul (z := (s : Matrix (Fin 2) (Fin 2) L) 1 1) h10 rfl g
  have hd := norm_s11_ne_zero h10
  have hr := (rowNormSq_pos g).ne'
  unfold localHeight
  rw [norm_det_mul_of_upper h10, hrow]
  field_simp

theorem finLocalHeight_mul_of_upper {s : GL (Fin 2) L}
    (h10 : (s : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) (g : GL (Fin 2) L) :
    finLocalHeight (s * g)
      = ‖(s : Matrix (Fin 2) (Fin 2) L) 0 0‖ / ‖(s : Matrix (Fin 2) (Fin 2) L) 1 1‖
          * finLocalHeight g := by
  have hrow : rowMaxNorm ((s * g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L)
      = ‖(s : Matrix (Fin 2) (Fin 2) L) 1 1‖ * rowMaxNorm (g : Matrix (Fin 2) (Fin 2) L) := by
    unfold rowMaxNorm
    rw [bottom_row_mul h10 g 0, bottom_row_mul h10 g 1, norm_mul, norm_mul,
      mul_max_of_nonneg _ _ (norm_nonneg _)]
  have hd := norm_s11_ne_zero h10
  have hr := (rowMaxNorm_pos g).ne'
  unfold finLocalHeight
  rw [norm_det_mul_of_upper h10, hrow]
  field_simp

end Local

section Adelic

variable {F : Type} [Field F] [NumberField F]

theorem archHeight_globalPoints_mul_of_upper {γ : GL (Fin 2) F}
    (h10 : (γ : Matrix (Fin 2) (Fin 2) F) 1 0 = 0) (h : GL (Fin 2) (InfiniteAdeleRing F)) :
    archHeight F (glArch (𝓞 F) F (globalPoints (𝓞 F) F γ) * h)
      = (∏ w : InfinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 0 0) ^ w.mult)
          / (∏ w : InfinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 1 1) ^ w.mult)
          * archHeight F h := by
  unfold archHeight
  rw [← Finset.prod_div_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun w _ => ?_
  have h10w : ((archComponent F w (glArch (𝓞 F) F (globalPoints (𝓞 F) F γ)) :
      GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion) 1 0 = 0 := by
    rw [archComponent_globalPoints_apply, h10]
    apply NumberField.InfinitePlace.Completion.ext
    simp
  rw [map_mul, localHeight_mul_of_upper h10w, archComponent_globalPoints_apply,
    archComponent_globalPoints_apply, norm_coe_completion, norm_coe_completion, mul_pow, div_pow]

theorem finHeight_globalPoints_mul_of_upper {γ : GL (Fin 2) F}
    (h10 : (γ : Matrix (Fin 2) (Fin 2) F) 1 0 = 0) (h : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
    finHeight F (glFin (𝓞 F) F (globalPoints (𝓞 F) F γ) * h)
      = (∏ᶠ w : FinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 0 0))
          / (∏ᶠ w : FinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 1 1))
          * finHeight F h := by
  have hdet := (Matrix.isUnits_det_units γ).ne_zero
  rw [Matrix.det_fin_two, h10, mul_zero, sub_zero] at hdet
  have ha : (γ : Matrix (Fin 2) (Fin 2) F) 0 0 ≠ 0 := left_ne_zero_of_mul hdet
  have hd : (γ : Matrix (Fin 2) (Fin 2) F) 1 1 ≠ 0 := right_ne_zero_of_mul hdet
  set nA := fun v : HeightOneSpectrum (𝓞 F) =>
    ‖FinitePlace.embedding v ((γ : Matrix (Fin 2) (Fin 2) F) 0 0)‖ with hnA
  set nD := fun v : HeightOneSpectrum (𝓞 F) =>
    ‖FinitePlace.embedding v ((γ : Matrix (Fin 2) (Fin 2) F) 1 1)‖ with hnD
  set fB := fun v : HeightOneSpectrum (𝓞 F) => finLocalHeight (finComponent (𝓞 F) F v h) with hfB
  have hnAf : nA.HasFiniteMulSupport := hasFiniteMulSupport_norm_embedding ha
  have hnDf : nD.HasFiniteMulSupport := hasFiniteMulSupport_norm_embedding hd
  have hfBf : fB.HasFiniteMulSupport := hasFiniteMulSupport_finLocalHeight _
  have hloc : ∀ v : HeightOneSpectrum (𝓞 F),
      finLocalHeight (finComponent (𝓞 F) F v (glFin (𝓞 F) F (globalPoints (𝓞 F) F γ) * h))
        = nA v / nD v * fB v := by
    intro v
    have h10v : ((finComponent (𝓞 F) F v (glFin (𝓞 F) F (globalPoints (𝓞 F) F γ)) :
        GL (Fin 2) (v.adicCompletion F)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) 1 0 = 0 := by
      rw [finComponent_globalPoints_apply, h10, map_zero]
    rw [map_mul, finLocalHeight_mul_of_upper h10v, finComponent_globalPoints_apply,
      finComponent_globalPoints_apply]
  unfold finHeight
  simp_rw [hloc]
  have hq : (fun v => nA v / nD v).HasFiniteMulSupport := hnAf.div hnDf
  rw [finprod_mul_distrib hq hfBf, finprod_div_distrib hnAf hnDf, hnA, hnD,
    finprod_norm_embedding, finprod_norm_embedding]

theorem adelicHeight_globalPoints_mul_of_mem_borelSubgroup {γ : GL (Fin 2) F}
    (hγ : γ ∈ borelSubgroup F) (g : AdelicGL2 (𝓞 F) F) :
    adelicHeight F (globalPoints (𝓞 F) F γ * g) = adelicHeight F g := by
  have h10 : (γ : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 := hγ
  have hdet := (Matrix.isUnits_det_units γ).ne_zero
  rw [Matrix.det_fin_two, h10, mul_zero, sub_zero] at hdet
  have ha : (γ : Matrix (Fin 2) (Fin 2) F) 0 0 ≠ 0 := left_ne_zero_of_mul hdet
  have hd : (γ : Matrix (Fin 2) (Fin 2) F) 1 1 ≠ 0 := right_ne_zero_of_mul hdet
  have hpa := prod_abs_eq_one ha
  have hpd := prod_abs_eq_one hd
  set A₁ := ∏ w : InfinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 0 0) ^ w.mult with hA₁
  set A₂ := ∏ᶠ w : FinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 0 0) with hA₂
  set D₁ := ∏ w : InfinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 1 1) ^ w.mult with hD₁
  set D₂ := ∏ᶠ w : FinitePlace F, w ((γ : Matrix (Fin 2) (Fin 2) F) 1 1) with hD₂
  have hA₁0 : A₁ ≠ 0 := left_ne_zero_of_mul (hpa.trans_ne one_ne_zero)
  have hD₁0 : D₁ ≠ 0 := left_ne_zero_of_mul (hpd.trans_ne one_ne_zero)
  have hA₂ : A₂ = A₁⁻¹ := eq_inv_of_mul_eq_one_right hpa
  have hD₂ : D₂ = D₁⁻¹ := eq_inv_of_mul_eq_one_right hpd
  unfold adelicHeight
  rw [map_mul, map_mul, archHeight_globalPoints_mul_of_upper h10, finHeight_globalPoints_mul_of_upper h10]
  change A₁ / D₁ * archHeight F (glArch (𝓞 F) F g) * (A₂ / D₂ * finHeight F (glFin (𝓞 F) F g)) =
    archHeight F (glArch (𝓞 F) F g) * finHeight F (glFin (𝓞 F) F g)
  rw [hA₂, hD₂]
  field_simp

end Adelic

end R1HeightBorel

theorem solution
    (F : Type) [Field F] [NumberField F]
    {γ : Matrix.GeneralLinearGroup (Fin 2) F} (hγ : γ ∈ AutomorphicForm.borelSubgroup F)
    (g : AutomorphicForm.AdelicGL2 (𝓞 F) F) :
    NumberField.AdelicHeight.adelicHeight F (AutomorphicForm.globalPoints (𝓞 F) F γ * g)
      = NumberField.AdelicHeight.adelicHeight F g :=
  R1HeightBorel.adelicHeight_globalPoints_mul_of_mem_borelSubgroup hγ g
