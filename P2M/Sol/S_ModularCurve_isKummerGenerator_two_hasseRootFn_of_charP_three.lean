import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Seq.Defs
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.QExpansion
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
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
namespace P2MW.S_ModularCurve_isKummerGenerator_two_hasseRootFn_of_charP_three

set_option autoImplicit false

open ModularCurve CongruenceSubgroup
open scoped MatrixGroups ArithmeticFunction.sigma

namespace KG3Aux

theorem T_mem_Gamma1 (N : ℕ) : ModularGroup.T ∈ Gamma1 N := by
  rw [Gamma1_mem]
  simp [ModularGroup.T]

theorem one_mem_strictPeriods {Δ : Subgroup SL(2, ℤ)} (hT : ModularGroup.T ∈ Δ) :
    (1 : ℝ) ∈ (Δ : Subgroup (GL (Fin 2) ℝ)).strictPeriods := by
  rw [Subgroup.mem_strictPeriods_iff]
  refine ⟨ModularGroup.T, hT, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ModularGroup.T, Matrix.GeneralLinearGroup.upperRightHom]

theorem isIntegralQExp_pow {Δ : Subgroup SL(2, ℤ)} (hT : ModularGroup.T ∈ Δ) {k : ℤ}
    (f : ModularForm (Δ : Subgroup (GL (Fin 2) ℝ)) k) {pf : PowerSeries ℤ} (hf : IsIntegralQExp f pf)
    (n : ℕ) : IsIntegralQExp (f.pow n) (pf ^ n) := by
  rw [IsIntegralQExp, map_pow, hf]
  exact (ModularForm.qExpansion_pow one_pos (one_mem_strictPeriods hT) f n).symm

theorem isIntegralQExp_mul {Δ : Subgroup SL(2, ℤ)} (hT : ModularGroup.T ∈ Δ) {a b : ℤ}
    (f : ModularForm (Δ : Subgroup (GL (Fin 2) ℝ)) a) (g : ModularForm (Δ : Subgroup (GL (Fin 2) ℝ)) b)
    {s t : PowerSeries ℤ} (hf : IsIntegralQExp f s) (hg : IsIntegralQExp g t) : IsIntegralQExp (f.mul g) (s * t) := by
  unfold IsIntegralQExp at hf hg ⊢
  rw [map_mul, hf, hg, ModularForm.qExpansion_mul one_pos (one_mem_strictPeriods hT)]

theorem isIntegralQExp_mcast {Γ : Subgroup (GL (Fin 2) ℝ)} {a b : ℤ} (h : a = b) (f : ModularForm Γ a)
    {pf : PowerSeries ℤ} (hf : IsIntegralQExp f pf) : IsIntegralQExp (ModularForm.mcast h f) pf := by
  rw [IsIntegralQExp, ModularForm.coe_mcast]
  exact hf

theorem intSeriesC_pow (K : Type*) [Field K] (q : PowerSeries ℤ) (n : ℕ) :
    intSeriesC K (q ^ n) = intSeriesC K q ^ n := by
  simp [intSeriesC]

theorem bernoulli_four : bernoulli 4 = -1 / 30 := by
  rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_four]

theorem bernoulli'_six : bernoulli' 6 = 1 / 42 := by
  rw [bernoulli'_def]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_eq_zero_of_odd (by decide : Odd 5) (by norm_num)]
  norm_num [Nat.choose]

theorem bernoulli_six : bernoulli 6 = 1 / 42 := by
  rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_six]

noncomputable def e4Z : PowerSeries ℤ := PowerSeries.mk fun n => if n = 0 then 1 else 240 * (σ 3 n : ℤ)

noncomputable def e6Z : PowerSeries ℤ := PowerSeries.mk fun n => if n = 0 then 1 else -504 * (σ 5 n : ℤ)

theorem isIntegralQExp_E4 : IsIntegralQExp (⇑ModularForm.E₄ : UpperHalfPlane → ℂ) e4Z := by
  rw [isIntegralQExp_iff]
  intro n
  have h := EisensteinSeries.E_qExpansion_coeff (by norm_num : 3 ≤ 4) (by decide : Even 4) n
  rw [ModularForm.E₄] at *
  rw [h]
  simp only [e4Z, PowerSeries.coeff_mk]
  split_ifs with hn
  · simp
  · rw [bernoulli_four]
    push_cast
    ring

theorem isIntegralQExp_E6 : IsIntegralQExp (⇑ModularForm.E₆ : UpperHalfPlane → ℂ) e6Z := by
  rw [isIntegralQExp_iff]
  intro n
  have h := EisensteinSeries.E_qExpansion_coeff (by norm_num : 3 ≤ 6) (by decide : Even 6) n
  rw [h]
  simp only [e6Z, PowerSeries.coeff_mk]
  split_ifs with hn
  · simp
  · rw [bernoulli_six]
    push_cast
    ring

theorem intSeriesC_e4Z (κ : Type*) [Field κ] [CharP κ 3] : intSeriesC κ e4Z = 1 := by
  have hmap : e4Z.map (Int.castRingHom κ) = 1 := by
    ext n
    rw [PowerSeries.coeff_map, e4Z, PowerSeries.coeff_mk, PowerSeries.coeff_one, eq_intCast]
    split_ifs with hn
    · simp
    · rw [show (240 : ℤ) * (σ 3 n : ℤ) = 3 * (80 * (σ 3 n : ℤ)) by ring, Int.cast_mul,
        show ((3 : ℤ) : κ) = 0 from (CharP.intCast_eq_zero_iff κ 3 3).2 (dvd_refl 3), zero_mul]
  simp [intSeriesC, hmap]

theorem intSeriesC_e6Z (κ : Type*) [Field κ] [CharP κ 3] : intSeriesC κ e6Z = 1 := by
  have hmap : e6Z.map (Int.castRingHom κ) = 1 := by
    ext n
    rw [PowerSeries.coeff_map, e6Z, PowerSeries.coeff_mk, PowerSeries.coeff_one, eq_intCast]
    split_ifs with hn
    · simp
    · rw [show (-504 : ℤ) * (σ 5 n : ℤ) = 3 * (-168 * (σ 5 n : ℤ)) by ring, Int.cast_mul,
        show ((3 : ℤ) : κ) = 0 from (CharP.intCast_eq_zero_iff κ 3 3).2 (dvd_refl 3), zero_mul]
  simp [intSeriesC, hmap]

end KG3Aux

open KG3Aux in

theorem solution
    (κ : Type) [Field κ] [CharP κ 3] (M : ℕ) [NeZero M] (w : ModularCurve.IntegralWeightOneForm κ M) :
    ModularCurve.IgusaCover.IsKummerGenerator 2 (ModularCurve.x1FunctionFieldC κ M) w.hasseRootFn := by
  refine ⟨by norm_num, w.hasseRootFn_ne_zero, ?_⟩
  have hle : ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) ≤ 𝒮ℒ :=
    Subgroup.map_le_range _ _

  let E6' : ModularForm ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) 6 := restrictForm hle ModularForm.E₆
  let E4' : ModularForm ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) 4 := restrictForm hle ModularForm.E₄
  have hE6 : IsIntegralQExp E6' e6Z := isIntegralQExp_E6
  have hE4 : IsIntegralQExp E4' e4Z := isIntegralQExp_E4

  have hwt : ((2 : ℕ) : ℤ) * 1 + 4 = 6 := by norm_num
  let g : ModularForm ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) 6 :=
    ModularForm.mcast hwt ((w.form.pow 2).mul E4')
  have hg : IsIntegralQExp g (w.series ^ 2 * e4Z) :=
    isIntegralQExp_mcast hwt _
      (isIntegralQExp_mul (T_mem_Gamma1 M) _ _ (isIntegralQExp_pow (T_mem_Gamma1 M) w.form w.isIntegralQExp 2) hE4)
  have hg0 : intSeriesC κ (w.series ^ 2 * e4Z) ≠ 0 := by
    rw [intSeriesC_mul, intSeriesC_pow, intSeriesC_e4Z, mul_one]
    exact pow_ne_zero _ w.intSeriesC_ne_zero
  have key : w.hasseRootFn ^ 2 = intSeriesC κ e6Z / intSeriesC κ (w.series ^ 2 * e4Z) := by
    rw [intSeriesC_e6Z, intSeriesC_mul, intSeriesC_pow, intSeriesC_e4Z, mul_one, one_div,
      IntegralWeightOneForm.hasseRootFn, inv_pow]
  rw [key]
  exact div_mem_qExpFunctionFieldC E6' g hE6 hg hg0

