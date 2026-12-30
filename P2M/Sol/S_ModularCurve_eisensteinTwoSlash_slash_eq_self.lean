module
public import Mathlib.NumberTheory.ModularForms.EisensteinSeries.E2.Transform
public import Definitions.Def_ModularForm_HeckeOperator
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Linter.EnvLinter.Frontend
import Std.Sync.Channel
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Async.IO
import Aesop.Tree.Data
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_eisensteinTwoSlash_slash_eq_self
set_option autoImplicit false
open UpperHalfPlane Matrix MatrixGroups
open scoped ModularForm

namespace S09RD

theorem sub_slash (k : ℤ) (B : Matrix.GeneralLinearGroup (Fin 2) ℝ) (f g : ℍ → ℂ) :
    (f - g) ∣[k] B = f ∣[k] B - g ∣[k] B := by
  rw [sub_eq_add_neg, SlashAction.add_slash, SlashAction.neg_slash, ← sub_eq_add_neg]

theorem slash_mapGL (k : ℤ) (f : ℍ → ℂ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    f ∣[k] (Matrix.SpecialLinearGroup.mapGL ℝ γ) = f ∣[k] γ := rfl

theorem conj_det (p : ℕ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (hc : (p : ℤ) ∣ γ 1 0) :
    Matrix.det !![γ 0 0, (p : ℤ) * γ 0 1; γ 1 0 / (p : ℤ), γ 1 1] = 1 := by
  have h1 : (p : ℤ) * (γ 1 0 / (p : ℤ)) = γ 1 0 := Int.mul_ediv_cancel' hc
  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have h2 := γ.2
    rwa [Matrix.det_fin_two] at h2
  rw [Matrix.det_fin_two_of]
  have hb : (p : ℤ) * γ 0 1 * (γ 1 0 / (p : ℤ)) = γ 0 1 * γ 1 0 := by
    rw [mul_comm (p : ℤ) (γ 0 1), mul_assoc, h1]
  omega

theorem val_heckeDiagMatrix_eq_map (p : ℕ) (hp : p ≠ 0) :
    ((ModularForm.heckeDiagMatrix p : Matrix.GeneralLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)
      = (!![(p : ℤ), 0; 0, 1]).map (algebraMap ℤ ℝ) := by
  rw [ModularForm.val_heckeDiagMatrix hp]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem coe_mapGL_eq_map (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    ((Matrix.SpecialLinearGroup.mapGL ℝ γ : Matrix.GeneralLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)
      = ((γ : Matrix (Fin 2) (Fin 2) ℤ)).map (algebraMap ℤ ℝ) := rfl

theorem heckeDiag_mul_mapGL (p : ℕ) (hp : p ≠ 0) (γ γ' : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    (hZ : !![(p : ℤ), 0; 0, 1] * (γ : Matrix (Fin 2) (Fin 2) ℤ)
        = (γ' : Matrix (Fin 2) (Fin 2) ℤ) * !![(p : ℤ), 0; 0, 1]) :
    ModularForm.heckeDiagMatrix p * Matrix.SpecialLinearGroup.mapGL ℝ γ
      = Matrix.SpecialLinearGroup.mapGL ℝ γ' * ModularForm.heckeDiagMatrix p := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul, val_heckeDiagMatrix_eq_map p hp,
    coe_mapGL_eq_map, coe_mapGL_eq_map, ← Matrix.map_mul, ← Matrix.map_mul, hZ]

theorem D2_slash_heckeDiag (p : ℕ) (hp : p ≠ 0) (γ γ' : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    (h10 : (γ' 1 0 : ℤ) = γ 1 0 / (p : ℤ)) (h11 : (γ' 1 1 : ℤ) = γ 1 1)
    (hc : (p : ℤ) ∣ γ 1 0) :
    (EisensteinSeries.D2 γ') ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p = EisensteinSeries.D2 γ := by
  ext τ
  rw [ModularForm.slash_heckeDiagMatrix_apply _ hp]
  simp only [EisensteinSeries.D2]
  rw [ModularGroup.denom_apply, ModularGroup.denom_apply, ModularForm.coe_heckeDiagMatrix_smul hp]
  have hdiv : ((γ 1 0 / (p : ℤ) : ℤ) : ℂ) * (p : ℂ) = ((γ 1 0 : ℤ) : ℂ) := by
    exact_mod_cast congrArg (fun z : ℤ => (z : ℂ)) (Int.ediv_mul_cancel hc)
  have h10' : ((γ' 1 0 : ℤ) : ℂ) = ((γ 1 0 / (p : ℤ) : ℤ) : ℂ) := by exact_mod_cast h10
  have h11' : ((γ' 1 1 : ℤ) : ℂ) = ((γ 1 1 : ℤ) : ℂ) := by exact_mod_cast h11
  rw [h10', h11', show ((2 : ℤ) - 1) = 1 by norm_num, zpow_one, ← mul_assoc, hdiv,
    mul_div_assoc']
  congr 1
  linear_combination (2 * (Real.pi : ℂ) * Complex.I) * hdiv

end S09RD

private theorem ModularCurve.eisensteinTwoSlash_slash_eq_self (p : ℕ) [NeZero p] :
    ∀ γ ∈ ((CongruenceSubgroup.Gamma0 p : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)),
      (EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2) ∣[(2 : ℤ)] γ
        = EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2 := by
  have hp : p ≠ 0 := NeZero.ne p
  intro γ hγ
  obtain ⟨γ₀, hγ₀, rfl⟩ := Subgroup.mem_map.mp hγ
  have hc : (p : ℤ) ∣ γ₀ 1 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (CongruenceSubgroup.Gamma0_mem.mp hγ₀)
  obtain ⟨γ', h10, h11, hval⟩ :
      ∃ γ' : Matrix.SpecialLinearGroup (Fin 2) ℤ,
        (γ' 1 0 : ℤ) = γ₀ 1 0 / (p : ℤ) ∧ (γ' 1 1 : ℤ) = γ₀ 1 1 ∧
          (γ' : Matrix (Fin 2) (Fin 2) ℤ)
            = !![γ₀ 0 0, (p : ℤ) * γ₀ 0 1; γ₀ 1 0 / (p : ℤ), γ₀ 1 1] :=
    ⟨⟨!![γ₀ 0 0, (p : ℤ) * γ₀ 0 1; γ₀ 1 0 / (p : ℤ), γ₀ 1 1], S09RD.conj_det p γ₀ hc⟩,
      rfl, rfl, rfl⟩
  have hZ : !![(p : ℤ), 0; 0, 1] * (γ₀ : Matrix (Fin 2) (Fin 2) ℤ)
      = (γ' : Matrix (Fin 2) (Fin 2) ℤ) * !![(p : ℤ), 0; 0, 1] := by
    rw [hval]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Int.ediv_mul_cancel hc, mul_comm]
  have hconj := S09RD.heckeDiag_mul_mapGL p hp γ₀ γ' hZ
  rw [S09RD.sub_slash, ← SlashAction.slash_mul, hconj, SlashAction.slash_mul,
    S09RD.slash_mapGL, S09RD.slash_mapGL,
    EisensteinSeries.E2_slash_action γ', EisensteinSeries.E2_slash_action γ₀,
    S09RD.sub_slash, ModularForm.smul_slash, ModularForm.σ_heckeDiagMatrix,
    S09RD.D2_slash_heckeDiag p hp γ₀ γ' h10 h11 hc]
  simp only [ContinuousAlgEquiv.refl_apply]
  abel

open scoped ModularForm in
theorem solution : ∀ (p : ℕ) [NeZero p], ∀ γ ∈ ((CongruenceSubgroup.Gamma0 p : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)), (EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2) ∣[(2 : ℤ)] γ = EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2 :=
  @ModularCurve.eisensteinTwoSlash_slash_eq_self
