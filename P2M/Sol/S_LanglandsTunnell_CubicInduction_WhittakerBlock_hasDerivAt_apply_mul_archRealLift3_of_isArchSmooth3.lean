import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchSmoothSpace3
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_hasDerivAt_apply_mul_archRealLift3_of_isArchSmooth3

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm

open LanglandsTunnell.CubicInduction

noncomputable section

namespace FlowDeriv

abbrev eArr (i j : Fin 3) (r : ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun a b => (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then r else 0

def elem (i j : Fin 3) : Fin 3 → Fin 3 → ℝ := fun a b => if a = i ∧ b = j then (1 : ℝ) else 0

theorem det_eArr (i j : Fin 3) (s : ℝ) : (Matrix.of (eArr i j s)).det = 1 + if i = j then s else 0 := by
  fin_cases i <;> fin_cases j <;> simp [Matrix.det_fin_three, eArr]

theorem eArr_eq_line (i j : Fin 3) (s r : ℝ) : eArr i j r = eArr i j s + (r - s) • elem i j := by
  funext a b
  simp only [eArr, elem, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  split_ifs <;> ring

theorem direction_eArr (i j : Fin 3) (s : ℝ) :
    (fun a b : Fin 3 => if b = j then eArr i j s a i else 0) = (1 + if i = j then s else 0) • elem i j := by
  funext a b
  simp only [eArr, elem, Pi.smul_apply, smul_eq_mul]
  by_cases hij : i = j
  · subst hij
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [ha, hb]
  · by_cases ha : a = i <;> by_cases hb : b = j <;> simp [ha, hb, hij]

theorem isOpen_invertible : IsOpen {e : Fin 3 → Fin 3 → ℝ | (Matrix.of e).det ≠ 0} :=
  isOpen_ne.preimage (Continuous.matrix_det (continuous_matrix fun a b =>
    (continuous_apply b).comp (continuous_apply a)))

end FlowDeriv

open FlowDeriv in
theorem solution
    (F : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hF : WhittakerBlock.IsArchSmooth3 F) (g : AdelicGL 3 (𝓞 ℚ) ℚ) (i j : Fin 3)
    (s : ℝ) (hs : 1 + (if i = j then s else 0) ≠ 0) :
    HasDerivAt
      (fun r : ℝ => F (g * WhittakerBlock.archRealLift3 (fun a b =>
        (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then r else 0)))
      ((((1 + (if i = j then s else 0))⁻¹ : ℝ) : ℂ) *
        WhittakerBlock.archDeriv i j F (g * WhittakerBlock.archRealLift3 (fun a b =>
          (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then s else 0)))
      s := by
  set c : ℝ := 1 + (if i = j then s else 0) with hc
  have he : (Matrix.of (eArr i j s)).det ≠ 0 := by rw [det_eArr]; exact hs

  set Φ : (Fin 3 → Fin 3 → ℝ) → ℂ := fun e' => F (g * WhittakerBlock.archRealLift3 e') with hΦ
  have hΦs : ContDiffOn ℝ (⊤ : ℕ∞) Φ {e : Fin 3 → Fin 3 → ℝ | (Matrix.of e).det ≠ 0} := hF g
  have hd : DifferentiableAt ℝ Φ (eArr i j s) :=
    ((contDiffOn_infty_iff_fderiv_of_isOpen isOpen_invertible).1 hΦs).1.differentiableAt
      (isOpen_invertible.mem_nhds he)

  have hl : HasDerivAt (fun r : ℝ => eArr i j s + (r - s) • elem i j) (elem i j) s := by
    have h := (((hasDerivAt_id s).sub_const s).smul_const (elem i j)).const_add (eArr i j s)
    simpa using h
  have key : HasDerivAt (fun r : ℝ => Φ (eArr i j s + (r - s) • elem i j)) (fderiv ℝ Φ (eArr i j s) (elem i j)) s :=
    hd.hasFDerivAt.comp_hasDerivAt_of_eq s hl (by simp)
  have hfun : (fun r : ℝ => F (g * WhittakerBlock.archRealLift3 (fun a b =>
        (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then r else 0))) =
      fun r : ℝ => Φ (eArr i j s + (r - s) • elem i j) := by
    funext r
    show Φ (eArr i j r) = _
    rw [eArr_eq_line i j s r]

  have hval : (((c⁻¹ : ℝ)) : ℂ) * WhittakerBlock.archDeriv i j F (g * WhittakerBlock.archRealLift3 (eArr i j s)) =
      fderiv ℝ Φ (eArr i j s) (elem i j) := by
    rw [LanglandsTunnell.CubicInduction.WhittakerBlock.archDeriv_eq_fderiv hF i j g he, direction_eArr,
      ContinuousLinearMap.map_smul]
    show ((c⁻¹ : ℝ) : ℂ) * (c • fderiv ℝ Φ (eArr i j s) (elem i j)) = _
    rw [Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul, inv_mul_cancel₀ hs, Complex.ofReal_one, one_mul]
  rw [hfun]
  show HasDerivAt (fun r : ℝ => Φ (eArr i j s + (r - s) • elem i j))
    ((((c⁻¹ : ℝ)) : ℂ) * WhittakerBlock.archDeriv i j F (g * WhittakerBlock.archRealLift3 (eArr i j s))) s
  rw [hval]
  exact key
