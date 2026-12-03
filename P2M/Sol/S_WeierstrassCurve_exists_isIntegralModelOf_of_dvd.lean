import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.Data.Int.ModEq
import Definitions.Def_FLTPrelim_Modularity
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
namespace P2MW.S_WeierstrassCurve_exists_isIntegralModelOf_of_dvd

open WeierstrassCurve

namespace LayerESol

section E3

variable {W W' : WeierstrassCurve ℤ} {n : ℤ}

private theorem b₂_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n]) :
    W'.b₂ ≡ W.b₂ [ZMOD n] :=
  (h₁.pow 2).add (h₂.mul_left 4)

private theorem b₄_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n])
    (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) : W'.b₄ ≡ W.b₄ [ZMOD n] :=
  (h₄.mul_left 2).add (h₁.mul h₃)

private theorem b₆_modEq_of_modEq (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) :
    W'.b₆ ≡ W.b₆ [ZMOD n] :=
  (h₃.pow 2).add (h₆.mul_left 4)

private theorem b₈_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n])
    (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) :
    W'.b₈ ≡ W.b₈ [ZMOD n] :=
  (((((h₁.pow 2).mul h₆).add ((h₂.mul_left 4).mul h₆)).sub ((h₁.mul h₃).mul h₄)).add
    (h₂.mul (h₃.pow 2))).sub (h₄.pow 2)

end E3

section E5

theorem exists_variableChange_eq_shortModel {K : Type*} [Field K] [CharZero K]
    (W : WeierstrassCurve K) :
    ∃ C : VariableChange K, C • W = ⟨0, 0, 0, -27 * W.c₄, -54 * W.c₆⟩ := by
  haveI : Invertible (2 : K) := invertibleOfNonzero (by norm_num)
  haveI : Invertible (3 : K) := invertibleOfNonzero (by norm_num)
  obtain ⟨C₀, hC₀⟩ := W.exists_variableChange_isShortNF
  set S := C₀ • W with hS
  haveI := hC₀

  have h4 : S.a₄ = -((C₀.u : K)⁻¹) ^ 4 * W.c₄ / 48 := by
    have h := S.c₄_of_isShortNF
    rw [hS, variableChange_c₄, Units.val_inv_eq_inv_val] at h
    rw [hS]
    linear_combination h / 48
  have h6 : S.a₆ = -((C₀.u : K)⁻¹) ^ 6 * W.c₆ / 864 := by
    have h := S.c₆_of_isShortNF
    rw [hS, variableChange_c₆, Units.val_inv_eq_inv_val] at h
    rw [hS]
    linear_combination h / 864
  have h6u : (6 : K) ≠ 0 := by norm_num

  refine ⟨⟨(Units.mk0 (6 : K) h6u * C₀.u)⁻¹, 0, 0, 0⟩ * C₀, ?_⟩
  rw [mul_smul, ← hS]
  ext
  · simp [variableChange_a₁]
  · simp [variableChange_a₂]
  · simp [variableChange_a₃]
  · rw [variableChange_a₄, S.a₁_of_isShortNF, S.a₂_of_isShortNF, S.a₃_of_isShortNF, h4, inv_inv,
      Units.val_mul, Units.val_mk0]
    field_simp
    ring
  · rw [variableChange_a₆, S.a₁_of_isShortNF, S.a₂_of_isShortNF, S.a₃_of_isShortNF, h6, inv_inv,
      Units.val_mul, Units.val_mk0]
    field_simp
    ring

theorem exists_variableChange_of_c4_eq_of_c6_eq {K : Type*} [Field K] [CharZero K]
    {W W' : WeierstrassCurve K} (u : K) (hu : u ≠ 0) (h₄ : W.c₄ = u ^ 4 * W'.c₄)
    (h₆ : W.c₆ = u ^ 6 * W'.c₆) : ∃ C : VariableChange K, C • W = W' := by
  obtain ⟨C₁, hC₁⟩ := exists_variableChange_eq_shortModel W
  obtain ⟨C₂, hC₂⟩ := exists_variableChange_eq_shortModel W'
  refine ⟨C₂⁻¹ * ⟨Units.mk0 u hu, 0, 0, 0⟩ * C₁, ?_⟩
  rw [mul_smul, mul_smul, hC₁, inv_smul_eq_iff, hC₂, h₄, h₆]
  ext
  · simp [variableChange_a₁]
  · simp [variableChange_a₂]
  · simp [variableChange_a₃]
  · rw [variableChange_a₄, Units.val_inv_eq_inv_val, Units.val_mk0]
    field_simp
    ring
  · rw [variableChange_a₆, Units.val_inv_eq_inv_val, Units.val_mk0]
    field_simp
    ring

theorem exists_model_c4_eq_c6_eq_of_dvd (W : WeierstrassCurve ℤ) (c₄' c₆' n : ℤ)
    (h₄ : 1728 * n ∣ W.c₄ - c₄') (h₆ : 1728 * n ∣ W.c₆ - c₆') :
    ∃ W' : WeierstrassCurve ℤ, W'.a₁ = W.a₁ ∧ W'.a₂ = W.a₂ ∧ W'.a₃ = W.a₃ ∧
      W'.a₄ ≡ W.a₄ [ZMOD n] ∧ W'.a₆ ≡ W.a₆ [ZMOD n] ∧ W'.c₄ = c₄' ∧ W'.c₆ = c₆' := by
  obtain ⟨k₄, hk₄⟩ := h₄
  obtain ⟨k₆, hk₆⟩ := h₆
  refine ⟨⟨W.a₁, W.a₂, W.a₃, W.a₄ + 36 * n * k₄,
    W.a₆ + n * (3 * (W.a₁ ^ 2 + 4 * W.a₂) * k₄ + 2 * k₆)⟩, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
  · exact Int.modEq_iff_dvd.mpr ⟨-(36 * k₄), by ring⟩
  · exact Int.modEq_iff_dvd.mpr ⟨-(3 * (W.a₁ ^ 2 + 4 * W.a₂) * k₄ + 2 * k₆), by ring⟩
  · simp only [c₄, b₂, b₄] at hk₄ ⊢
    linear_combination hk₄
  · simp only [c₆, b₂, b₄, b₆] at hk₆ ⊢
    linear_combination hk₆

end E5

theorem exists_isIntegralModelOf_of_dvd (W : WeierstrassCurve ℤ) (A B n : ℤ)
    (hA : 46656 * n ∣ A + 27 * W.c₄) (hB : 93312 * n ∣ B + 54 * W.c₆) :
    ∃ W' : WeierstrassCurve ℤ, W'.IsIntegralModelOf ⟨0, 0, 0, A, B⟩ ∧
      W'.a₁ = W.a₁ ∧ W'.a₂ = W.a₂ ∧ W'.a₃ = W.a₃ ∧ W'.a₄ ≡ W.a₄ [ZMOD n] ∧ W'.a₆ ≡ W.a₆ [ZMOD n] ∧
      -27 * W'.c₄ = A ∧ -54 * W'.c₆ = B := by
  obtain ⟨k₄, hk₄⟩ := hA
  obtain ⟨k₆, hk₆⟩ := hB
  obtain ⟨W', h₁, h₂, h₃, h₄, h₆, hc₄, hc₆⟩ :=
    exists_model_c4_eq_c6_eq_of_dvd W (W.c₄ - 1728 * n * k₄) (W.c₆ - 1728 * n * k₆) n
      ⟨k₄, by ring⟩ ⟨k₆, by ring⟩
  have hA' : -27 * W'.c₄ = A := by rw [hc₄]; linear_combination -hk₄
  have hB' : -54 * W'.c₆ = B := by rw [hc₆]; linear_combination -hk₆
  refine ⟨W', ?_, h₁, h₂, h₃, h₄, h₆, hA', hB'⟩

  refine exists_variableChange_of_c4_eq_of_c6_eq (6 : ℚ) (by norm_num) ?_ ?_
  · rw [map_c₄, eq_intCast, show ((W'.c₄ : ℤ) : ℚ) = -(A : ℚ) / 27 by
      rw [← hA']; push_cast; ring]
    simp only [c₄, b₂, b₄]
    ring
  · rw [map_c₆, eq_intCast, show ((W'.c₆ : ℤ) : ℚ) = -(B : ℚ) / 54 by
      rw [← hB']; push_cast; ring]
    simp only [c₆, b₂, b₄, b₆]
    ring

end LayerESol

theorem solution (W : WeierstrassCurve ℤ) (A B n : ℤ) (hA : 46656 * n ∣ A + 27 * W.c₄) (hB : 93312 * n ∣ B + 54 * W.c₆) : ∃ W' : WeierstrassCurve ℤ, W'.IsIntegralModelOf ⟨0, 0, 0, A, B⟩ ∧ W'.a₁ = W.a₁ ∧ W'.a₂ = W.a₂ ∧ W'.a₃ = W.a₃ ∧ W'.a₄ ≡ W.a₄ [ZMOD n] ∧ W'.a₆ ≡ W.a₆ [ZMOD n] ∧ -27 * W'.c₄ = A ∧ -54 * W'.c₆ = B :=
  LayerESol.exists_isIntegralModelOf_of_dvd W A B n hA hB
