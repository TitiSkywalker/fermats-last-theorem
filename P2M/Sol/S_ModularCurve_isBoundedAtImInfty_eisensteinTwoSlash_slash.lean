module
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.E2.Summable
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
namespace P2MW.S_ModularCurve_isBoundedAtImInfty_eisensteinTwoSlash_slash
set_option autoImplicit false
noncomputable section
open UpperHalfPlane Complex Filter Matrix MatrixGroups EisensteinSeries Real
open scoped ModularForm

namespace S09RD

lemma summable_majorant :
    Summable (fun n : ℕ ↦ (ArithmeticFunction.sigma 1 n : ℝ) * Real.exp (-(2 * π)) ^ n) := by
  apply Summable.of_norm_bounded
    (summable_norm_pow_mul_geometric_of_norm_lt_one 2 (r := Real.exp (-(2 * π)))
      (by rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
          exact Real.exp_lt_one_iff.mpr (neg_neg_iff_pos.mpr (by positivity))))
  intro n
  simp only [norm_mul, Real.norm_eq_abs, Nat.abs_cast]
  gcongr
  exact_mod_cast (ArithmeticFunction.sigma_le_pow_succ 1 n).trans_eq (by norm_num)

lemma isBoundedAtImInfty_E2 : UpperHalfPlane.IsBoundedAtImInfty EisensteinSeries.E2 := by
  rw [UpperHalfPlane.isBoundedAtImInfty_iff]
  refine ⟨1 + 24 * ∑' n : ℕ+,
    (ArithmeticFunction.sigma 1 (n : ℕ) : ℝ) * Real.exp (-(2 * π)) ^ (n : ℕ), 1,
    fun z hz => ?_⟩
  rw [EisensteinSeries.E2_eq_tsum_cexp]
  have hmaj : Summable (fun n : ℕ+ ↦
      (ArithmeticFunction.sigma 1 (n : ℕ) : ℝ) * Real.exp (-(2 * π)) ^ (n : ℕ)) :=
    (summable_pnat_iff_summable_succ
      (f := fun n : ℕ => (ArithmeticFunction.sigma 1 n : ℝ) * Real.exp (-(2 * π)) ^ n)).mpr
      ((summable_nat_add_iff 1).mpr summable_majorant)
  have hqnorm : ‖Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ))‖
      = Real.exp (-(2 * π) * z.im) := by
    rw [Complex.norm_exp]
    congr 1
    simp [Complex.mul_im]
  have hq : ‖Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ))‖ ≤ Real.exp (-(2 * π)) := by
    rw [hqnorm]
    apply Real.exp_le_exp.mpr
    have h2 := mul_le_mul_of_nonpos_left hz (neg_nonpos.mpr (by positivity : (0:ℝ) ≤ 2 * π))
    simpa using h2
  have hT : ‖∑' n : ℕ+,
      (ArithmeticFunction.sigma 1 (n : ℕ) : ℂ) * Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ)) ^ (n : ℕ)‖
      ≤ ∑' n : ℕ+, (ArithmeticFunction.sigma 1 (n : ℕ) : ℝ) * Real.exp (-(2 * π)) ^ (n : ℕ) := by
    apply tsum_of_norm_bounded hmaj.hasSum
    intro n
    rw [norm_mul, norm_pow, Complex.norm_natCast]
    gcongr
  calc ‖1 - 24 * ∑' n : ℕ+,
      (ArithmeticFunction.sigma 1 (n : ℕ) : ℂ) * Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ)) ^ (n : ℕ)‖
      ≤ ‖(1 : ℂ)‖ + ‖24 * ∑' n : ℕ+,
        (ArithmeticFunction.sigma 1 (n : ℕ) : ℂ) * Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ)) ^ (n : ℕ)‖ :=
        norm_sub_le _ _
    _ = 1 + 24 * ‖∑' n : ℕ+,
        (ArithmeticFunction.sigma 1 (n : ℕ) : ℂ) * Complex.exp (2 * (π : ℂ) * Complex.I * (z : ℂ)) ^ (n : ℕ)‖ := by
        simp
    _ ≤ 1 + 24 * ∑' n : ℕ+,
        (ArithmeticFunction.sigma 1 (n : ℕ) : ℝ) * Real.exp (-(2 * π)) ^ (n : ℕ) := by
        gcongr

lemma isBoundedAtImInfty_D2 (γ : SL(2, ℤ)) :
    UpperHalfPlane.IsBoundedAtImInfty (EisensteinSeries.D2 γ) := by
  rcases eq_or_ne (γ 1 0) 0 with hc | hc
  · have hD : EisensteinSeries.D2 γ = 0 := by
      funext z
      simp [EisensteinSeries.D2, hc]
    rw [hD]
    exact UpperHalfPlane.zero_form_isBoundedAtImInfty
  · rw [UpperHalfPlane.isBoundedAtImInfty_iff]
    refine ⟨‖2 * (π : ℂ) * Complex.I * ((γ 1 0 : ℤ) : ℂ)‖, 1, fun z hz => ?_⟩
    have him : (UpperHalfPlane.denom γ z).im = ((γ 1 0 : ℤ) : ℝ) * z.im := by
      rw [ModularGroup.denom_apply]
      simp
    have hc1 : (1 : ℝ) ≤ |((γ 1 0 : ℤ) : ℝ)| := by
      exact_mod_cast Int.one_le_abs hc
    have hlow : |((γ 1 0 : ℤ) : ℝ)| ≤ ‖UpperHalfPlane.denom γ z‖ :=
      calc |((γ 1 0 : ℤ) : ℝ)| = |((γ 1 0 : ℤ) : ℝ)| * 1 := (mul_one _).symm
        _ ≤ |((γ 1 0 : ℤ) : ℝ)| * z.im := by gcongr
        _ = |((γ 1 0 : ℤ) : ℝ) * z.im| := by
            rw [abs_mul, abs_of_pos z.im_pos]
        _ = |(UpperHalfPlane.denom γ z).im| := by rw [him]
        _ ≤ ‖UpperHalfPlane.denom γ z‖ := Complex.abs_im_le_norm _
    have hone : (1 : ℝ) ≤ ‖UpperHalfPlane.denom γ z‖ := hc1.trans hlow
    show ‖(2 * (π : ℂ) * Complex.I * ((γ 1 0 : ℤ) : ℂ)) / UpperHalfPlane.denom γ z‖ ≤ _
    rw [norm_div]
    exact div_le_self (norm_nonneg _) hone

lemma isBoundedAtImInfty_E2_slash_SL (γ : SL(2, ℤ)) :
    UpperHalfPlane.IsBoundedAtImInfty (EisensteinSeries.E2 ∣[(2 : ℤ)] γ) := by
  rw [EisensteinSeries.E2_slash_action, sub_eq_add_neg]
  exact isBoundedAtImInfty_E2.add ((isBoundedAtImInfty_D2 γ).smul _).neg

lemma isBoundedAtImInfty_E2_slash_of_row (g : GL (Fin 2) ℝ) (N : SL(2, ℤ))
    (hN : (Matrix.SpecialLinearGroup.mapGL ℝ N * g) 1 0 = 0) :
    UpperHalfPlane.IsBoundedAtImInfty (EisensteinSeries.E2 ∣[(2 : ℤ)] g) := by
  have h1 : UpperHalfPlane.IsBoundedAtImInfty
      (EisensteinSeries.E2 ∣[(2 : ℤ)] Matrix.SpecialLinearGroup.mapGL ℝ N⁻¹) :=
    isBoundedAtImInfty_E2_slash_SL N⁻¹
  have h2 := h1.slash (2 : ℤ) hN
  rwa [← SlashAction.slash_mul, map_inv, inv_mul_cancel_left] at h2

lemma exists_row_zero (p : ℕ) (hp : p ≠ 0) (γ : SL(2, ℤ)) :
    ∃ N : SL(2, ℤ), (Matrix.SpecialLinearGroup.mapGL ℝ N *
      (ModularForm.heckeDiagMatrix p * Matrix.SpecialLinearGroup.mapGL ℝ γ)) 1 0 = 0 := by
  have hentry : ∀ N : SL(2, ℤ), (Matrix.SpecialLinearGroup.mapGL ℝ N *
      (ModularForm.heckeDiagMatrix p * Matrix.SpecialLinearGroup.mapGL ℝ γ)) 1 0
      = ((N 1 0 : ℤ) : ℝ) * ((p : ℝ) * ((γ 0 0 : ℤ) : ℝ))
        + ((N 1 1 : ℤ) : ℝ) * ((γ 1 0 : ℤ) : ℝ) := by
    intro N
    simp [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two,
      ModularForm.val_heckeDiagMatrix hp, Matrix.SpecialLinearGroup.mapGL_coe_matrix,
      Matrix.map_apply, algebraMap_int_eq, Matrix.vecMul, dotProduct]
  rcases eq_or_ne (γ 1 0) 0 with hc | hc
  · refine ⟨1, ?_⟩
    rw [hentry 1]
    simp [hc]
  · have hpos : 0 < Int.gcd ((p : ℤ) * γ 0 0) (γ 1 0) :=
      Nat.pos_of_ne_zero fun h => hc (Int.gcd_eq_zero_iff.mp h).2
    obtain ⟨a', c', hcop, ha, hcc⟩ := Int.exists_gcd_one hpos
    have hmem : (![-c', a'] : Fin 2 → ℤ) ∈ {cd : Fin 2 → ℤ | IsCoprime (cd 0) (cd 1)} := (Int.isCoprime_iff_gcd_eq_one.mpr hcop).symm.neg_left
    obtain ⟨N, -, hN⟩ := ModularGroup.bottom_row_surj hmem
    have hN0 : N 1 0 = -c' := congrFun hN 0
    have hN1 : N 1 1 = a' := congrFun hN 1
    have hz0 : -c' * ((p : ℤ) * γ 0 0) + a' * γ 1 0 = 0 := by
      set G : ℤ := (Int.gcd ((p : ℤ) * γ 0 0) (γ 1 0) : ℤ)
      rw [ha, hcc]
      ring
    refine ⟨N, ?_⟩
    rw [hentry N, hN0, hN1]
    exact_mod_cast hz0

end S09RD

private theorem ModularCurve.isBoundedAtImInfty_eisensteinTwoSlash_slash (p : ℕ) [NeZero p] :
    ∀ γ : Matrix.SpecialLinearGroup (Fin 2) ℤ,
      UpperHalfPlane.IsBoundedAtImInfty ((EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2) ∣[(2 : ℤ)] γ) := by
  intro γ
  have hp : p ≠ 0 := NeZero.ne p
  have hsplit : (EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p
        - EisensteinSeries.E2) ∣[(2 : ℤ)] γ
      = (EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p) ∣[(2 : ℤ)] γ
        - EisensteinSeries.E2 ∣[(2 : ℤ)] γ := by
    rw [sub_eq_add_neg, SlashAction.add_slash, SlashAction.neg_slash, ← sub_eq_add_neg]
  have hAγ : (EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p) ∣[(2 : ℤ)] γ
      = EisensteinSeries.E2 ∣[(2 : ℤ)]
        (ModularForm.heckeDiagMatrix p * Matrix.SpecialLinearGroup.mapGL ℝ γ) := by
    rw [SlashAction.slash_mul]
    rfl
  obtain ⟨N, hN⟩ := S09RD.exists_row_zero p hp γ
  have h1 : UpperHalfPlane.IsBoundedAtImInfty
      ((EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p) ∣[(2 : ℤ)] γ) := by
    rw [hAγ]
    exact S09RD.isBoundedAtImInfty_E2_slash_of_row _ N hN
  rw [hsplit, sub_eq_add_neg]
  exact h1.add (S09RD.isBoundedAtImInfty_E2_slash_SL γ).neg

open scoped ModularForm in
theorem solution : ∀ (p : ℕ) [NeZero p], ∀ γ : Matrix.SpecialLinearGroup (Fin 2) ℤ, UpperHalfPlane.IsBoundedAtImInfty ((EisensteinSeries.E2 ∣[(2 : ℤ)] ModularForm.heckeDiagMatrix p - EisensteinSeries.E2) ∣[(2 : ℤ)] γ) :=
  @ModularCurve.isBoundedAtImInfty_eisensteinTwoSlash_slash
