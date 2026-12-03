import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib
import Definitions.Def_AutomorphicForm_ArchDerivCasimir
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
namespace P2MW.S_AutomorphicForm_apply_mul_archRealGLAt_eq_of_archDerivAt_E_eq_zero_of_archDerivAt_Fm_eq_zero

set_option autoImplicit false

open NumberField AutomorphicForm IsDedekindDomain

noncomputable section

namespace InvZero22

open NumberField AutomorphicForm IsDedekindDomain

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsReal)

theorem apply_mul_archFlowAt_eq (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsArchSmoothAt hw φ) (d : ArchDir)
    (hd : archDerivAt hw d φ = 0) (g : AdelicGL2 (𝓞 F) F) (t : ℝ) :
    φ (g * archFlowAt hw d t) = φ g := by
  set f : ℝ → ℂ := fun t => φ (g * archFlowAt hw d t) with hf

  have hderiv : ∀ t : ℝ, HasDerivAt f 0 t := by
    intro t

    have h0 : HasDerivAt (fun s : ℝ => φ ((g * archFlowAt hw d t) * archFlowAt hw d s)) 0 0 := by
      have hda := (hφ.differentiableAt_flow d (g * archFlowAt hw d t)).hasDerivAt
      have hz : deriv (fun s : ℝ => φ ((g * archFlowAt hw d t) * archFlowAt hw d s)) 0 = 0 := by
        have := congrFun hd (g * archFlowAt hw d t)
        exact this
      rwa [hz] at hda
    have h1 : (fun s : ℝ => φ ((g * archFlowAt hw d t) * archFlowAt hw d s)) = fun s => f (t + s) := by
      funext s
      simp only [hf, archFlowAt_add, mul_assoc]
    rw [h1, show (0 : ℝ) = t - t by simp] at h0
    have h2 := h0.comp_sub_const t t
    have h3 : (fun x : ℝ => f (t + (x - t))) = f := by
      funext x; congr 1; ring
    rw [h3] at h2
    exact h2
  have hdiff : Differentiable ℝ f := fun t => (hderiv t).differentiableAt
  have hconst := is_const_of_deriv_eq_zero hdiff (fun t => (hderiv t).deriv) t 0
  have h0 : f 0 = φ g := by simp only [hf, archFlowAt_zero, mul_one]
  rw [← h0, ← hconst]

theorem apply_mul_upper (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsArchSmoothAt hw φ)
    (hE : archDerivAt hw .E φ = 0) (g : AdelicGL2 (𝓞 F) F) (t : ℝ) :
    φ (g * archRealGLAt hw (unipotentGL2 t)) = φ g :=
  apply_mul_archFlowAt_eq hw φ hφ .E hE g t

theorem apply_mul_lower (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsArchSmoothAt hw φ)
    (hF : archDerivAt hw .Fm φ = 0) (g : AdelicGL2 (𝓞 F) F) (t : ℝ) :
    φ (g * archRealGLAt hw (lowerUnipotentGL2 t)) = φ g :=
  apply_mul_archFlowAt_eq hw φ hφ .Fm hF g t

theorem exists_eq_lower_upper_lower_upper (h : GL (Fin 2) ℝ) (hh : Matrix.GeneralLinearGroup.det h = 1) :
    ∃ s x c y : ℝ, h = lowerUnipotentGL2 s * unipotentGL2 x * lowerUnipotentGL2 c * unipotentGL2 y := by
  have hdet : (h : Matrix (Fin 2) (Fin 2) ℝ) 0 0 * (h : Matrix (Fin 2) (Fin 2) ℝ) 1 1
      - (h : Matrix (Fin 2) (Fin 2) ℝ) 0 1 * (h : Matrix (Fin 2) (Fin 2) ℝ) 1 0 = 1 := by
    have := congrArg (fun u : ℝˣ => (u : ℝ)) hh
    simp only [Matrix.GeneralLinearGroup.val_det_apply, Units.val_one, Matrix.det_fin_two] at this
    exact this
  set a := (h : Matrix (Fin 2) (Fin 2) ℝ) 0 0 with ha
  set b := (h : Matrix (Fin 2) (Fin 2) ℝ) 0 1 with hb
  set c := (h : Matrix (Fin 2) (Fin 2) ℝ) 1 0 with hc
  set d := (h : Matrix (Fin 2) (Fin 2) ℝ) 1 1 with hd
  have heta : (h : Matrix (Fin 2) (Fin 2) ℝ) = !![a, b; c, d] := by
    rw [ha, hb, hc, hd]; exact Matrix.eta_fin_two _
  by_cases hc0 : c = 0
  ·
    have ha0 : a ≠ 0 := by
      intro h0; rw [h0, hc0] at hdet; simp at hdet
    refine ⟨-1, (a - 1) / a, a, (b + d - 1) / a, ?_⟩
    apply Units.ext
    rw [Units.val_mul, Units.val_mul, Units.val_mul, heta, lowerUnipotentGL2_coe, lowerUnipotentGL2_coe,
      unipotentGL2_coe, unipotentGL2_coe]
    rw [hc0] at hdet ⊢
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> linarith [hdet]
  · refine ⟨0, (a - 1) / c, c, (d - 1) / c, ?_⟩
    apply Units.ext
    rw [Units.val_mul, Units.val_mul, Units.val_mul, heta, lowerUnipotentGL2_coe, lowerUnipotentGL2_coe,
      unipotentGL2_coe, unipotentGL2_coe]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> linarith [hdet]

theorem main (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsArchSmoothAt hw φ)
    (hE : archDerivAt hw .E φ = 0) (hF : archDerivAt hw .Fm φ = 0)
    (g : AdelicGL2 (𝓞 F) F) (h : GL (Fin 2) ℝ) (hh : Matrix.GeneralLinearGroup.det h = 1) :
    φ (g * archRealGLAt hw h) = φ g := by
  obtain ⟨s, x, c, y, rfl⟩ := exists_eq_lower_upper_lower_upper h hh
  rw [map_mul, map_mul, map_mul, ← mul_assoc, ← mul_assoc, ← mul_assoc,
    apply_mul_upper hw φ hφ hE, apply_mul_lower hw φ hφ hF, apply_mul_upper hw φ hφ hE, apply_mul_lower hw φ hφ hF]

end InvZero22

end

open NumberField AutomorphicForm IsDedekindDomain

theorem solution
    (F : Type) [Field F] [NumberField F] (w : InfinitePlace F) (hw : w.IsReal)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsArchSmoothAt hw φ)
    (hE : archDerivAt hw .E φ = 0) (hF : archDerivAt hw .Fm φ = 0)
    (g : AdelicGL2 (𝓞 F) F) (h : GL (Fin 2) ℝ) (hh : Matrix.GeneralLinearGroup.det h = 1) :
    φ (g * archRealGLAt hw h) = φ g := by
  exact InvZero22.main hw φ hφ hE hF g h hh
