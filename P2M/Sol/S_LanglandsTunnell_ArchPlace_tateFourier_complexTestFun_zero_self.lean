import Definitions.Def_LanglandsTunnell_ArchPlace
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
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
namespace P2MW.S_LanglandsTunnell_ArchPlace_tateFourier_complexTestFun_zero_self

set_option autoImplicit false

open MeasureTheory Complex LanglandsTunnell.TateLocal LanglandsTunnell.ArchPlace
open scoped Real RealInnerProductSpace ENNReal

noncomputable section

namespace P7SolHE

private theorem psiComplex_mul_eq_exp_inner (z w : ℂ) :
    psiComplex (z * w)
      = Complex.exp ((-(4 * (π : ℂ) * Complex.I)) * ((⟪(starRingEnd ℂ) w, z⟫ : ℝ) : ℂ)) := by
  rw [psiComplex_apply]
  congr 1
  have h1 : ⟪(starRingEnd ℂ) w, z⟫ = (z * w).re := by
    rw [Complex.inner, Complex.conj_conj]
  have h2 : (z * w) + (starRingEnd ℂ) (z * w) = ((2 * (z * w).re : ℝ) : ℂ) :=
    Complex.add_conj (z * w)
  rw [h1, h2]
  push_cast
  ring

theorem tateFourier_psiComplex_complexTestFun_zero_impl :
    tateFourier psiComplex ((2 : ℝ≥0∞) • volume) (complexTestFun 0) = complexTestFun 0 := by
  funext w
  rw [tateFourier, integral_smul_measure]
  have hker : ∀ z : ℂ, complexTestFun 0 z * psiComplex (z * w)
      = Complex.exp (-(2 * (π : ℂ)) * ‖z‖ ^ 2
          + (-(4 * (π : ℂ) * Complex.I)) * ((⟪(starRingEnd ℂ) w, z⟫ : ℝ) : ℂ)) := by
    intro z
    rw [complexTestFun_zero_apply, psiComplex_mul_eq_exp_inner, ← Complex.exp_add]
    congr 1
    ring
  simp_rw [hker]
  have hb : (0 : ℝ) < ((2 : ℂ) * (π : ℂ)).re := by
    simp [Real.pi_pos]
  rw [GaussianFourier.integral_cexp_neg_mul_sq_norm_add hb
    (-(4 * (π : ℂ) * Complex.I)) ((starRingEnd ℂ) w)]
  rw [complexTestFun_zero_apply]
  have hnc : ‖(starRingEnd ℂ) w‖ = ‖w‖ := norm_conj w
  rw [hnc]
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have hfr : ((Module.finrank ℝ ℂ : ℂ) / 2) = 1 := by
    rw [Complex.finrank_real_complex]; norm_num
  rw [hfr, Complex.cpow_one]
  have hexp : (-(4 * (π : ℂ) * Complex.I)) ^ 2 * (‖w‖ : ℂ) ^ 2 / (4 * (2 * (π : ℂ)))
      = -(2 * (π : ℂ) * (‖w‖ : ℂ) ^ 2) := by
    have h4 : (-(4 * (π : ℂ) * Complex.I)) ^ 2 = -(16 * (π : ℂ) ^ 2) := by
      rw [neg_pow, mul_pow, mul_pow, Complex.I_sq]
      ring
    rw [h4]
    field_simp
    ring
  rw [hexp]
  rw [ENNReal.toReal_ofNat, real_smul]
  push_cast
  field_simp

end P7SolHE

end

theorem solution : tateFourier psiComplex ((2 : ℝ≥0∞) • volume) (complexTestFun 0) = complexTestFun 0 :=
  P7SolHE.tateFourier_psiComplex_complexTestFun_zero_impl
