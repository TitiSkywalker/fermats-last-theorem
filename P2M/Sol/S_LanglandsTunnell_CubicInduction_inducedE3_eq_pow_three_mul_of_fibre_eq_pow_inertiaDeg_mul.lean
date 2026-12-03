import Definitions.Def_AutomorphicForm_HeckeEigenfunction
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.RingTheory.SimpleRing.Principal
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_inducedE3_eq_pow_three_mul_of_fibre_eq_pow_inertiaDeg_mul

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg

private theorem inducedFactor_eq_comp_of_mem_primeFibre
    (K : Type) [Field K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (v : HeightOneSpectrum (𝓞 ℚ)) (a : ℂ) (c c' : HeightOneSpectrum (𝓞 K) → ℂ)
    (hc : ∀ w ∈ primeFibre ℚ K v, c' w = a ^ (v.asIdeal.inertiaDeg' w.asIdeal) * c w)
    (w : HeightOneSpectrum (𝓞 K)) (hw : w ∈ primeFibre ℚ K v) :
    inducedFactor ℚ c' w = (inducedFactor ℚ c w).comp (Polynomial.C a * Polynomial.X) := by
  have hv : w.under (𝓞 ℚ) = v := hw
  simp only [inducedFactor, hv, hc w hw, Polynomial.sub_comp, Polynomial.C_comp, Polynomial.C_mul_comp,
    Polynomial.pow_comp, Polynomial.X_comp, mul_pow, ← Polynomial.C_pow, Polynomial.C_mul]
  ring

private theorem comp_finprod_mem_of_injective {ι : Type} (S : Set ι) (f : ι → Polynomial ℂ) (q : Polynomial ℂ)
    (hq : Function.Injective fun p : Polynomial ℂ => p.comp q) :
    (∏ᶠ i ∈ S, f i).comp q = ∏ᶠ i ∈ S, (f i).comp q := by
  have hinj : Function.Injective (Polynomial.compRingHom q).toMonoidHom := fun p p' h => hq (by simpa using h)
  have h1 := MonoidHom.map_finprod_of_injective (Polynomial.compRingHom q).toMonoidHom hinj
    (fun i => ∏ᶠ (_ : i ∈ S), f i)
  have h2 : ∀ i, (Polynomial.compRingHom q).toMonoidHom (∏ᶠ (_ : i ∈ S), f i) =
      ∏ᶠ (_ : i ∈ S), (Polynomial.compRingHom q).toMonoidHom (f i) :=
    fun i => MonoidHom.map_finprod_Prop _ _
  simp only [h2] at h1
  simpa using h1

private theorem inducedEulerPoly_eq_comp
    (K : Type) [Field K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (v : HeightOneSpectrum (𝓞 ℚ)) (a : ℂ) (ha : a ≠ 0) (c c' : HeightOneSpectrum (𝓞 K) → ℂ)
    (hc : ∀ w ∈ primeFibre ℚ K v, c' w = a ^ (v.asIdeal.inertiaDeg' w.asIdeal) * c w) :
    inducedEulerPoly ℚ c' v = (inducedEulerPoly ℚ c v).comp (Polynomial.C a * Polynomial.X) := by
  have hinj : Function.Injective fun p : Polynomial ℂ => p.comp (Polynomial.C a * Polynomial.X) := by
    intro p p' h
    ext n
    have hn := congrArg (fun r : Polynomial ℂ => r.coeff n) h
    simp only [Polynomial.comp_C_mul_X_coeff] at hn
    exact mul_right_cancel₀ (pow_ne_zero n ha) hn
  unfold inducedEulerPoly
  rw [comp_finprod_mem_of_injective (primeFibre ℚ K v) (inducedFactor ℚ c) _ hinj]
  exact finprod_mem_congr rfl fun w hw => inducedFactor_eq_comp_of_mem_primeFibre K v a c c' hc w hw

theorem solution
    (K : Type) [Field K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (χ : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (v : HeightOneSpectrum (𝓞 ℚ))
    (c c' : HeightOneSpectrum (𝓞 K) → ℂ)
    (hc : ∀ w ∈ primeFibre ℚ K v,
      c' w = (χ (uniformizerIdele ℚ v) : ℂ) ^ (v.asIdeal.inertiaDeg' w.asIdeal) * c w) :
    inducedE3 ℚ c' v = (χ (uniformizerIdele ℚ v) : ℂ) ^ 3 * inducedE3 ℚ c v := by
  unfold inducedE3
  rw [inducedEulerPoly_eq_comp K v (χ (uniformizerIdele ℚ v) : ℂ) (Units.ne_zero _) c c' hc,
    Polynomial.comp_C_mul_X_coeff]
  ring
