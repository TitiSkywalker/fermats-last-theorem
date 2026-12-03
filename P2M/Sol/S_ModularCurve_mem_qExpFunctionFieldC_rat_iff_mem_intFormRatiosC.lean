import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Probability.Kernel.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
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
namespace P2MW.S_ModularCurve_mem_qExpFunctionFieldC_rat_iff_mem_intFormRatiosC

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped MatrixGroups

namespace RatioE96

open ModularCurve UpperHalfPlane

variable {Γ : Subgroup SL(2, ℤ)} (hΓ : (1 : ℝ) ∈ ((Γ : Subgroup (GL (Fin 2) ℝ))).strictPeriods)

local notation "Γ'" => ((Γ : Subgroup (GL (Fin 2) ℝ)))

include hΓ in
theorem analytic {k : ℤ} (f : ModularForm Γ' k) : AnalyticAt ℂ (cuspFunction 1 (⇑f)) 0 :=
  ModularFormClass.analyticAt_cuspFunction_zero f one_pos hΓ

include hΓ in
theorem isIntegralQExp_mul {k₁ k₂ : ℤ} (f : ModularForm Γ' k₁) (g : ModularForm Γ' k₂)
    {pf pg : PowerSeries ℤ} (hf : IsIntegralQExp f pf) (hg : IsIntegralQExp g pg) :
    IsIntegralQExp (⇑(f.mul g)) (pf * pg) := by
  unfold IsIntegralQExp at *
  rw [map_mul, hf, hg, ModularForm.coe_mul, qExpansion_mul (analytic hΓ f) (analytic hΓ g)]

include hΓ in
theorem isIntegralQExp_add {k : ℤ} (f g : ModularForm Γ' k)
    {pf pg : PowerSeries ℤ} (hf : IsIntegralQExp f pf) (hg : IsIntegralQExp g pg) :
    IsIntegralQExp (⇑(f + g)) (pf + pg) := by
  unfold IsIntegralQExp at *
  rw [map_add, hf, hg, ModularForm.coe_add, qExpansion_add (analytic hΓ f) (analytic hΓ g)]

include hΓ in
theorem isIntegralQExp_intCast_smul_one (a : ℤ) :
    IsIntegralQExp (⇑(((a : ℂ)) • (1 : ModularForm Γ' 0))) (PowerSeries.C a) := by
  unfold IsIntegralQExp
  rw [ModularForm.IsGLPos.coe_smul, ModularForm.one_coe_eq_one,
    qExpansion_smul (by rw [← ModularForm.one_coe_eq_one (Γ := Γ')]; exact analytic hΓ (1 : ModularForm Γ' 0)),
    qExpansion_one, PowerSeries.map_C]
  ext n
  simp [PowerSeries.coeff_C, Algebra.smul_def]

theorem intSeriesC_add (K : Type*) [Field K] (p p' : PowerSeries ℤ) :
    intSeriesC K (p + p') = intSeriesC K p + intSeriesC K p' := by
  simp [intSeriesC]

theorem intSeriesC_C (K : Type*) [Field K] (a : ℤ) : intSeriesC K (PowerSeries.C a) = HahnSeries.C (a : K) := by
  simp [intSeriesC, PowerSeries.map_C, HahnSeries.ofPowerSeries_C]

include hΓ in

theorem exists_intermediateField : ∃ S : IntermediateField ℚ (LaurentSeries ℚ), (S : Set (LaurentSeries ℚ)) = intFormRatiosC ℚ Γ := by
  classical
  refine ⟨{ carrier := intFormRatiosC ℚ Γ
            mul_mem' := ?_, one_mem' := one_mem_intFormRatiosC ℚ Γ, add_mem' := ?_, zero_mem' := ?_,
            algebraMap_mem' := ?_, inv_mem' := ?_ }, rfl⟩
  · rintro _ _ ⟨k₁, f₁, g₁, pf₁, pg₁, hf₁, hg₁, h₁, rfl⟩ ⟨k₂, f₂, g₂, pf₂, pg₂, hf₂, hg₂, h₂, rfl⟩
    refine ⟨k₁ + k₂, f₁.mul f₂, g₁.mul g₂, pf₁ * pf₂, pg₁ * pg₂, isIntegralQExp_mul hΓ f₁ f₂ hf₁ hf₂,
      isIntegralQExp_mul hΓ g₁ g₂ hg₁ hg₂, ?_, ?_⟩
    · rw [intSeriesC_mul]; exact mul_ne_zero h₁ h₂
    · rw [intSeriesC_mul, intSeriesC_mul, div_mul_div_comm]
  · rintro _ _ ⟨k₁, f₁, g₁, pf₁, pg₁, hf₁, hg₁, h₁, rfl⟩ ⟨k₂, f₂, g₂, pf₂, pg₂, hf₂, hg₂, h₂, rfl⟩
    refine ⟨k₁ + k₂, f₁.mul g₂ + g₁.mul f₂, g₁.mul g₂, pf₁ * pg₂ + pg₁ * pf₂, pg₁ * pg₂,
      isIntegralQExp_add hΓ _ _ (isIntegralQExp_mul hΓ f₁ g₂ hf₁ hg₂) (isIntegralQExp_mul hΓ g₁ f₂ hg₁ hf₂),
      isIntegralQExp_mul hΓ g₁ g₂ hg₁ hg₂, ?_, ?_⟩
    · rw [intSeriesC_mul]; exact mul_ne_zero h₁ h₂
    · rw [intSeriesC_add, intSeriesC_mul, intSeriesC_mul, intSeriesC_mul, div_add_div _ _ h₁ h₂]
  · refine ⟨0, 0, 1, 0, 1, ?_, ?_, by simp, by simp⟩
    · show IsIntegralQExp (⇑(0 : ModularForm Γ' 0)) 0
      rw [ModularForm.coe_zero]; exact isIntegralQExp_zero
    · show IsIntegralQExp (⇑(1 : ModularForm Γ' 0)) 1
      rw [ModularForm.one_coe_eq_one]; exact isIntegralQExp_one
  · intro c
    refine ⟨0, ((c.num : ℂ)) • (1 : ModularForm Γ' 0), ((c.den : ℤ) : ℂ) • (1 : ModularForm Γ' 0),
      PowerSeries.C c.num, PowerSeries.C (c.den : ℤ), isIntegralQExp_intCast_smul_one hΓ c.num,
      isIntegralQExp_intCast_smul_one hΓ c.den, ?_, ?_⟩
    · rw [intSeriesC_C]
      exact HahnSeries.C_ne_zero (by exact_mod_cast c.den_nz)
    · rw [intSeriesC_C, intSeriesC_C, ← map_div₀]
      push_cast
      rw [Rat.num_div_den, HahnSeries.algebraMap_apply']
      simp
  · rintro _ ⟨k, f, g, pf, pg, hf, hg, h, rfl⟩
    by_cases hpf : intSeriesC ℚ pf = 0
    · rw [hpf, zero_div, inv_zero]
      refine ⟨0, 0, 1, 0, 1, ?_, ?_, by simp, by simp⟩
      · show IsIntegralQExp (⇑(0 : ModularForm Γ' 0)) 0
        rw [ModularForm.coe_zero]; exact isIntegralQExp_zero
      · show IsIntegralQExp (⇑(1 : ModularForm Γ' 0)) 1
        rw [ModularForm.one_coe_eq_one]; exact isIntegralQExp_one
    · exact ⟨k, g, f, pg, pf, hg, hf, hpf, (inv_div _ _)⟩

end RatioE96

theorem solution
    (Γ : Subgroup SL(2, ℤ)) (hΓ : (1 : ℝ) ∈ ((Γ : Subgroup (GL (Fin 2) ℝ))).strictPeriods)
    (x : LaurentSeries ℚ) :
    x ∈ ModularCurve.qExpFunctionFieldC ℚ Γ ↔ x ∈ ModularCurve.intFormRatiosC ℚ Γ := by
  obtain ⟨S, hS⟩ := RatioE96.exists_intermediateField hΓ
  have hle : ModularCurve.qExpFunctionFieldC ℚ Γ ≤ S :=
    IntermediateField.adjoin_le_iff.mpr (by rw [hS])
  constructor
  · intro hx
    have := hle hx
    rwa [← SetLike.mem_coe, hS] at this
  · intro hx
    exact ModularCurve.intFormRatiosC_subset ℚ Γ hx
