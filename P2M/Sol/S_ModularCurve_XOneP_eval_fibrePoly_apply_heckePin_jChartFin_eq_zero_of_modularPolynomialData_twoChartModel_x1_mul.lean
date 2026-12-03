import Mathlib
import Definitions.Def_ModularCurve_TwoChartModel
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_FibrePoly
import Definitions.Def_ModularCurve_CoeffSemilinearAut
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
namespace P2MW.S_ModularCurve_XOneP_eval_fibrePoly_apply_heckePin_jChartFin_eq_zero_of_modularPolynomialData_twoChartModel_x1_mul

set_option autoImplicit false

open Polynomial

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M)
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField (M * p)))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ)
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (j ≠ 0)]

    (ℓ : ℕ) [Fact ℓ.Prime]

    [Algebra A ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))]
    [IsScalarTower A L ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))]
    (jℓ : ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ))))
    (hjℓ : ((jℓ : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (jℓ ≠ 0)]
    (ια ιβ : ↥(ModularCurve.TwoChart.chartAlgFin A (↥K) j) →ₐ[A] ↥(ModularCurve.TwoChart.chartAlgFin A (↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) jℓ))
    (hια : ∀ b : ↥(ModularCurve.TwoChart.chartAlgFin A (↥K) j), (((ια b : ↥(ModularCurve.TwoChart.chartAlgFin A (↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) jℓ)) : ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) : LaurentSeries L) = ((b : ↥K) : LaurentSeries L))
    (hιβ : ∀ b : ↥(ModularCurve.TwoChart.chartAlgFin A (↥K) j), (((ιβ b : ↥(ModularCurve.TwoChart.chartAlgFin A (↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) jℓ)) : ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) : LaurentSeries L) =
      ModularCurve.qExpand L ℓ ((b : ↥K) : LaurentSeries L))
    (data : ModularCurve.ModularPolynomialData ℓ)
    (Ω : Type) [Field Ω]
    (φ : ↥(ModularCurve.TwoChart.chartAlgFin A (↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ)))) jℓ) →+* Ω) :
    (ModularCurve.fibrePoly data.Φ (φ (ια (ModularCurve.TwoChart.jChartFin A (↥K) j)))).eval
      (φ (ιβ (ModularCurve.TwoChart.jChartFin A (↥K) j))) = 0 := by
  classical

  have hext : ∀ {S : Type} [CommRing S] (f g : Polynomial ℤ →+* S), f Polynomial.X = g Polynomial.X → f = g :=
    fun f g h => Polynomial.ringHom_ext' (RingHom.ext_int _ _) h

  let Kℓ := ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ (M * p) (M * p * ℓ))
  let Bℓ := ModularCurve.TwoChart.chartAlgFin A (↥Kℓ) jℓ
  let ĵ := ModularCurve.TwoChart.jChartFin A (↥K) j

  let c : ↥Bℓ →+* LaurentSeries L := (algebraMap (↥Kℓ) (LaurentSeries L)).comp (Bℓ.val : ↥Bℓ →ₐ[A] ↥Kℓ).toRingHom
  have hc : ∀ b : ↥Bℓ, c b = ((b : ↥Kℓ) : LaurentSeries L) := fun _ => rfl
  have hcinj : Function.Injective c := fun x y h => Subtype.ext (Subtype.ext (by rw [← hc, ← hc]; exact h))
  have hα : c (ια ĵ) = ModularCurve.coeffEmb L ModularCurve.jq := by
    rw [hc, hια, ModularCurve.TwoChart.coe_jChartFin, hj]
  have hβv : c (ιβ ĵ) = ModularCurve.qExpand L ℓ (ModularCurve.coeffEmb L ModularCurve.jq) := by
    rw [hc, hιβ, ModularCurve.TwoChart.coe_jChartFin, hj]

  have key : data.Φ.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries L)) (ModularCurve.coeffEmb L ModularCurve.jq))
      (ModularCurve.qExpand L ℓ (ModularCurve.coeffEmb L ModularCurve.jq)) = 0 := by
    have h0 := congrArg (ModularCurve.coeffEmb L) data.eval_eq_zero
    rw [map_zero, Polynomial.hom_eval₂] at h0
    have h1 : (ModularCurve.coeffEmb L).comp ModularCurve.evalAtJ =
        Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries L)) (ModularCurve.coeffEmb L ModularCurve.jq) := by
      apply hext
      rw [RingHom.comp_apply, ModularCurve.evalAtJ_X, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
    have h2 : ModularCurve.coeffEmb L (ModularCurve.jqN ℓ) = ModularCurve.qExpand L ℓ (ModularCurve.coeffEmb L ModularCurve.jq) := by
      show ModularCurve.coeffMap (algebraMap ℚ L) (ModularCurve.qExpand ℚ ℓ ModularCurve.jq) = _
      rw [ModularCurve.coeffSemilinearAut.coeffMap_qExpand]
      rfl
    rw [h1, h2] at h0
    exact h0

  have keyB : data.Φ.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom ↥Bℓ) (ια ĵ)) (ιβ ĵ) = 0 := by
    apply hcinj
    rw [map_zero, Polynomial.hom_eval₂, hβv]
    have h3 : c.comp (Polynomial.eval₂RingHom (Int.castRingHom ↥Bℓ) (ια ĵ)) =
        Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries L)) (ModularCurve.coeffEmb L ModularCurve.jq) := by
      apply hext
      rw [RingHom.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X, hα, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
    rw [h3]
    exact key

  have h4 := congrArg φ keyB
  rw [map_zero, Polynomial.hom_eval₂] at h4
  have h5 : φ.comp (Polynomial.eval₂RingHom (Int.castRingHom ↥Bℓ) (ια ĵ)) =
      Polynomial.eval₂RingHom (Int.castRingHom Ω) (φ (ια ĵ)) := by
    apply hext
    rw [RingHom.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
  rw [h5] at h4
  rw [ModularCurve.fibrePoly, Polynomial.eval_map]
  exact h4
