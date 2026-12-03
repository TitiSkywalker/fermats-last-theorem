import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Data.Seq.Defs
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib
import Definitions.Def_ModularCurve_FullLevelLevelAutAt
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
namespace P2MW.S_ModularCurve_FullLevel_isLevelAutAt_neg_iff

set_option autoImplicit false

open scoped MatrixGroups

namespace SignInvariance

open scoped ModularForm
open UpperHalfPlane

theorem slash_neg_of_odd {k : ℤ} (hk : Odd k) (F : ℍ → ℂ) (A : GL (Fin 2) ℝ) :
    F ∣[k] (-A) = -(F ∣[k] A) := by
  ext τ
  rw [Pi.neg_apply, ModularForm.slash_apply, ModularForm.slash_apply, UpperHalfPlane.neg_smul,
    UpperHalfPlane.σ_neg, UpperHalfPlane.denom_neg, hk.neg.neg_zpow]
  have hdet : (-A).det = A.det := by
    ext
    simp [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_neg]
  rw [hdet]
  ring

theorem slash_neg_of_even {k : ℤ} (hk : Even k) (F : ℍ → ℂ) (A : GL (Fin 2) ℝ) :
    F ∣[k] (-A) = F ∣[k] A := by
  ext τ
  rw [ModularForm.slash_apply, ModularForm.slash_apply, UpperHalfPlane.neg_smul,
    UpperHalfPlane.σ_neg, UpperHalfPlane.denom_neg, hk.neg.neg_zpow]
  have hdet : (-A).det = A.det := by
    ext
    simp [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_neg]
  rw [hdet]

theorem conjElemN_neg (m : ℕ) [NeZero m] (γ : SL(2, ℤ)) :
    ModularCurve.FullLevel.conjElemN m (-γ) = -ModularCurve.FullLevel.conjElemN m γ := by
  rw [Matrix.GeneralLinearGroup.ext_iff]
  intro i j
  simp only [ModularCurve.FullLevel.conjElemN, Matrix.GeneralLinearGroup.val_mkOfDetNeZero, Units.val_neg,
    Matrix.neg_apply, Matrix.SpecialLinearGroup.coe_neg, Int.cast_neg]
  fin_cases i <;> fin_cases j <;> simp [neg_div, mul_neg]

theorem one_mem_strictPeriods (N₀ : ℕ) (H : Subgroup (ZMod N₀)ˣ) :
    (1 : ℝ) ∈ ((CohCarrier.GammaH N₀ H : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)).strictPeriods := by
  have hT0 : ModularGroup.T ∈ CongruenceSubgroup.Gamma0 N₀ := by simp [ModularGroup.T]
  have hT : ModularGroup.T ∈ CohCarrier.GammaH N₀ H := by
    rw [CohCarrier.mem_GammaH_iff]
    refine ⟨hT0, ?_⟩
    have : CohCarrier.gamma0Units N₀ ⟨ModularGroup.T, hT0⟩ = 1 := by
      ext
      rw [CohCarrier.val_gamma0Units]
      simp [CongruenceSubgroup.Gamma0Map, ModularGroup.T]
    rw [this]
    exact one_mem H
  rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem hT]
  exact AddSubgroup.mem_zmultiples 1

theorem aux (L : Type) [Field L] [CharZero L] (n : ℕ) (ζ : L) (m : ℕ) [NeZero m]
    (N₀ : ℕ) (H : Subgroup (ZMod N₀)ˣ) (γ : SL(2, ℤ))
    (K : IntermediateField L (LaurentSeries L)) (τ : ↥K ≃ₐ[L] ↥K)
    (h : ModularCurve.FullLevel.IsLevelAutAt L n ζ m N₀ H γ K τ) :
    ModularCurve.FullLevel.IsLevelAutAt L n ζ m N₀ H (-γ) K τ := by
  intro k f g pf pg hf hg hg0 x hx ι hι
  rw [conjElemN_neg]
  rcases Int.even_or_odd k with hk | hk
  · rw [slash_neg_of_even hk, slash_neg_of_even hk]
    exact h k f g pf pg hf hg hg0 x hx ι hι
  · rw [slash_neg_of_odd hk, slash_neg_of_odd hk]
    have h1 := one_mem_strictPeriods N₀ H
    have hf' : ModularCurve.IsIntegralQExp (⇑(-f)) (-pf) := by
      unfold ModularCurve.IsIntegralQExp at hf ⊢
      rw [map_neg, hf]
      exact (ModularFormClass.qExpansion_neg one_pos h1 f).symm
    have hg' : ModularCurve.IsIntegralQExp (⇑(-g)) (-pg) := by
      unfold ModularCurve.IsIntegralQExp at hg ⊢
      rw [map_neg, hg]
      exact (ModularFormClass.qExpansion_neg one_pos h1 g).symm
    have hneg : ∀ p : PowerSeries ℤ, ModularCurve.intSeriesC ℚ (-p) = -ModularCurve.intSeriesC ℚ p := by
      intro p
      simp [ModularCurve.intSeriesC]
    have hg0' : ModularCurve.intSeriesC ℚ (-pg) ≠ 0 := by
      rw [hneg]; exact neg_ne_zero.mpr hg0
    have hx' : ((x : ↥K) : LaurentSeries L) =
        ModularCurve.coeffEmb L (ModularCurve.intSeriesC ℚ (-pf) / ModularCurve.intSeriesC ℚ (-pg)) := by
      rw [hneg, hneg, neg_div_neg_eq]; exact hx
    have := h k (-f) (-g) (-pf) (-pg) hf' hg' hg0' x hx' ι hι
    rw [ModularForm.coe_neg, ModularForm.coe_neg, SlashAction.neg_slash, SlashAction.neg_slash] at this
    exact this

end SignInvariance

theorem solution
    (L : Type) [Field L] [CharZero L] (n : ℕ) (ζ : L) (m : ℕ) [NeZero m]
    (N₀ : ℕ) (H : Subgroup (ZMod N₀)ˣ) (γ : SL(2, ℤ))
    (K : IntermediateField L (LaurentSeries L)) (τ : ↥K ≃ₐ[L] ↥K) :
    ModularCurve.FullLevel.IsLevelAutAt L n ζ m N₀ H (-γ) K τ ↔
      ModularCurve.FullLevel.IsLevelAutAt L n ζ m N₀ H γ K τ := by
  constructor
  · intro h
    have := SignInvariance.aux L n ζ m N₀ H (-γ) K τ h
    rwa [neg_neg] at this
  · exact SignInvariance.aux L n ζ m N₀ H γ K τ
