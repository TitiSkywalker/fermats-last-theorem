import Mathlib.Order.Category.Semilat
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_X1
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_ModularCurve_isMaximal_of_jInvChartInf_mem_of_forall_mem_nonunits_gauss_chartAlgInf

set_option autoImplicit false

open IsLocalRing

namespace MaxAtCusp

open AlgebraicCurve.TwoChartIntegralModel

variable (R : Type) [CommRing R] (F : Type) [Field F] [Algebra R F] (s : F)

noncomputable def ψ : Polynomial R →ₐ[R] ↥(Algebra.adjoin R ({s} : Set F)) :=
  (Polynomial.aeval s).codRestrict (Algebra.adjoin R ({s} : Set F))
    (fun P => by
      rw [Algebra.adjoin_singleton_eq_range_aeval]
      exact ⟨P, rfl⟩)

theorem ψ_surjective : Function.Surjective (ψ R F s) := by
  rintro ⟨y, hy⟩
  rw [Algebra.adjoin_singleton_eq_range_aeval] at hy
  obtain ⟨P, rfl⟩ := hy
  exact ⟨P, Subtype.ext rfl⟩

noncomputable def ι : ↥(Algebra.adjoin R ({s} : Set F)) →+* ↥(chartAlg R F {s}) :=
  (Subalgebra.inclusion (adjoin_le_chartAlg R F {s})).toRingHom

theorem ι_isIntegral : (ι R F s).IsIntegral := by
  intro x
  obtain ⟨P, hPm, hP⟩ := (mem_chartAlg_iff R F).mp x.2
  refine ⟨P, hPm, ?_⟩
  apply Subtype.ext
  have h1 := Polynomial.hom_eval₂ P (ι R F s) ((chartAlg R F {s}).val.toRingHom) x
  have h2 : ((chartAlg R F {s}).val.toRingHom).comp (ι R F s) = algebraMap ↥(Algebra.adjoin R ({s} : Set F)) F := rfl
  rw [h2] at h1
  exact h1.trans hP

theorem comp_isIntegral : ((ι R F s).comp (ψ R F s).toRingHom).IsIntegral :=
  RingHom.IsIntegral.trans _ _ (RingHom.isIntegral_of_surjective _ (ψ_surjective R F s)) (ι_isIntegral R F s)

theorem comp_X : (((ι R F s).comp (ψ R F s).toRingHom) Polynomial.X : F) = s := by
  show (Polynomial.aeval s (Polynomial.X : Polynomial R) : F) = s
  rw [Polynomial.aeval_X]

theorem comp_C (a : R) : (((ι R F s).comp (ψ R F s).toRingHom) (Polynomial.C a) : F) = algebraMap R F a := by
  show (Polynomial.aeval s (Polynomial.C a : Polynomial R) : F) = algebraMap R F a
  rw [Polynomial.aeval_C]

theorem isMaximal_of_X_mem_of_C_mem {A : Type} [CommRing A] [IsLocalRing A] (ϖ : A)
    (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ}) (P : Ideal (Polynomial A)) [P.IsPrime]
    (hX : (Polynomial.X : Polynomial A) ∈ P) (hC : Polynomial.C ϖ ∈ P) : P.IsMaximal := by
  let cc : Polynomial A →+* A := Polynomial.constantCoeff
  have hcc : Function.Surjective cc := fun a => ⟨Polynomial.C a, by simp [cc, Polynomial.constantCoeff_apply]⟩
  have hker : RingHom.ker cc ≤ P := by
    intro p hp
    rw [RingHom.mem_ker] at hp
    have : p = Polynomial.X * p.divX := by
      conv_lhs => rw [← Polynomial.X_mul_divX_add p]
      rw [show Polynomial.C (p.coeff 0) = 0 from by rw [← Polynomial.constantCoeff_apply, hp, map_zero], add_zero]
    rw [this]
    exact P.mul_mem_right _ hX
  have hP : P = (P.map cc).comap cc := by
    rw [Ideal.comap_map_of_surjective _ hcc, left_eq_sup]
    exact hker
  haveI : (P.map cc).IsPrime := Ideal.map_isPrime_of_surjective hcc hker
  have hmax : P.map cc = IsLocalRing.maximalIdeal A := by
    refine ((IsLocalRing.maximalIdeal.isMaximal A).eq_of_le Ideal.IsPrime.ne_top' ?_).symm
    rw [hϖ, Ideal.span_le, Set.singleton_subset_iff]
    have := Ideal.mem_map_of_mem cc hC
    simpa [cc, Polynomial.constantCoeff_apply] using this
  rw [hP, hmax]
  exact Ideal.comap_isMaximal_of_surjective cc hcc

end MaxAtCusp

theorem solution
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ))
    (L : Type) [Field L] [CharZero L]
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.qExpFunctionFieldC ℚ Γ))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (j ≠ 0)]
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (W₀ : ValuationSubring ↥K)
    (hW₀ : ∀ f : ↥K, f ∈ W₀ ↔ ∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
      (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
        = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)))
    (y : Ideal ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf A (↥K) j)) [y.IsPrime]
    (hϖy : algebraMap A ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf A (↥K) j) ϖ ∈ y)
    (hcusp : AlgebraicCurve.TwoChartIntegralModel.jInvChartInf A (↥K) j ∈ y)
    (hz₀ : ∀ b : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf A (↥K) j), (b : ↥K) ∈ W₀.nonunits → b ∈ y) :
    y.IsMaximal := by
  have hj0 : (j : ↥K) ≠ 0 := Fact.out

  let Ψ : Polynomial A →+* ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf A (↥K) j) :=
    (MaxAtCusp.ι A (↥K) (j : ↥K)⁻¹).comp (MaxAtCusp.ψ A (↥K) (j : ↥K)⁻¹).toRingHom
  have hΨ : Ψ.IsIntegral := MaxAtCusp.comp_isIntegral A (↥K) (j : ↥K)⁻¹
  have hX : Ψ Polynomial.X = AlgebraicCurve.TwoChartIntegralModel.jInvChartInf A (↥K) j :=
    Subtype.ext ((MaxAtCusp.comp_X A (↥K) (j : ↥K)⁻¹).trans (AlgebraicCurve.TwoChartIntegralModel.coe_jInvChartInf (R := A) (F := ↥K) (j := j)).symm)
  have hC : Ψ (Polynomial.C ϖ) = algebraMap A ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf A (↥K) j) ϖ :=
    Subtype.ext (MaxAtCusp.comp_C A (↥K) (j : ↥K)⁻¹ ϖ)
  have hmax : (y.comap Ψ).IsMaximal :=
    MaxAtCusp.isMaximal_of_X_mem_of_C_mem ϖ hϖ (y.comap Ψ) (by rw [Ideal.mem_comap, hX]; exact hcusp)
      (by rw [Ideal.mem_comap, hC]; exact hϖy)
  exact Ideal.isMaximal_of_isIntegral_of_isMaximal_comap' Ψ hΨ y hmax
