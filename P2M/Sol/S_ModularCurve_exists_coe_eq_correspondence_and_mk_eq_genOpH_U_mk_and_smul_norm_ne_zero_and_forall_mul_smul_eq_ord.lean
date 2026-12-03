import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_ModularCurve_XHOperators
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
namespace P2MW.S_ModularCurve_exists_coe_eq_correspondence_and_mk_eq_genOpH_U_mk_and_smul_norm_ne_zero_and_forall_mul_smul_eq_ord

set_option autoImplicit false

open AlgebraicCurve ModularCurve

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hpM : p ∣ M) (H : Subgroup (ZMod M)ˣ) (S : Set ℕ)
    (hin : HeckeDiamondInputsHAll M H)
    (wgen : SemilinearAut (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (D : Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(xHFunctionFieldBar M H)))
    (f : ↥(xHFunctionFieldBar M H)) (hf : f ≠ 0)
    (hdivf : ∀ v : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
      (p : ℤ) * (wgen • (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) v = v.ord f) :
    haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
    ∃ (hα : HeckeAlphaHBarIntegral (AlgebraicClosure ℚ) M H p) (hβ : HeckeBetaHBarIntegral (AlgebraicClosure ℚ) M H p)
      (_ : HasPrincipalDivisors (AlgebraicClosure ℚ) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))))
      (hfin : FiniteAlong (AlgebraicClosure ℚ) (heckeAlphaHBar (AlgebraicClosure ℚ) M H p))
      (_ : NormFormulaAlong (AlgebraicClosure ℚ) (heckeAlphaHBar (AlgebraicClosure ℚ) M H p) hfin)
      (D_U : Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(xHFunctionFieldBar M H))),
      (D_U : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) =
          Divisor.correspondence (heckeBetaHBar (AlgebraicClosure ℚ) M H p) (heckeAlphaHBar (AlgebraicClosure ℚ) M H p) hβ hα
            (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ∧
      (Pic0.mk D_U : JH M H) = genOpH M H S (CohCarrier.Gen.U p Fact.out hpM) (Pic0.mk D) ∧
      (letI := AlgebraicCurve.algebraAlong (heckeAlphaHBar (AlgebraicClosure ℚ) M H p)
       wgen • (Algebra.norm ↥(xHFunctionFieldBar M H) (heckeBetaHBar (AlgebraicClosure ℚ) M H p (wgen⁻¹ • f)) : ↥(xHFunctionFieldBar M H)) ≠ 0) ∧
      ∀ v : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
        (p : ℤ) * (wgen • (D_U : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) v =
          v.ord (letI := AlgebraicCurve.algebraAlong (heckeAlphaHBar (AlgebraicClosure ℚ) M H p)
                 wgen • (Algebra.norm ↥(xHFunctionFieldBar M H) (heckeBetaHBar (AlgebraicClosure ℚ) M H p (wgen⁻¹ • f)) : ↥(xHFunctionFieldBar M H))) := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  obtain ⟨h0, hα, hβ, hP, hfin, hFI, hN⟩ := hin.heckeInputsHAlong p Fact.out

  set α := heckeAlphaHBar (AlgebraicClosure ℚ) M H p with hαdef
  set β := heckeBetaHBar (AlgebraicClosure ℚ) M H p with hβdef
  letI instA : Algebra ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.algebraAlong α
  haveI : IsScalarTower (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.isScalarTower_along α
  haveI : Algebra.IsIntegral ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.isIntegral_along α hα
  haveI instF : Module.Finite ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := hfin
  set g : ↥(xHFunctionFieldBar M H) := wgen⁻¹ • f with hg
  have hg0 : g ≠ 0 := by rw [hg, SemilinearAut.smul_def]; exact (map_ne_zero _).mpr hf
  have hβg0 : β g ≠ 0 := (map_ne_zero _).mpr hg0
  set N : ↥(xHFunctionFieldBar M H) := Algebra.norm ↥(xHFunctionFieldBar M H) (β g) with hNdef
  have hN0 : N ≠ 0 := Algebra.norm_ne_zero_iff.mpr hβg0
  refine ⟨hα, hβ, hP, hfin, hN, Pic0.degZeroCorrespondence β α hβ hα hFI D,
    Pic0.coe_degZeroCorrespondence β α hβ hα hFI D, ?_, ?_, ?_⟩
  ·
    symm
    rw [genOpH_U, heckeOperatorHAlong_eq h0 hα hβ hFI hfin hN]
    exact Pic0.correspondence_mk β α hβ hα hFI hfin hN D
  ·
    show wgen • N ≠ 0
    rw [SemilinearAut.smul_def]; exact (map_ne_zero _).mpr hN0
  ·
    intro v
    show (p : ℤ) * (wgen • (Pic0.degZeroCorrespondence β α hβ hα hFI D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) v = v.ord (wgen • N)

    have hpD : ∀ w : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), ((p : ℤ) • (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) w = w.ord g := by
      intro w
      rw [Finsupp.smul_apply, smul_eq_mul, hg, ← SemilinearAut.ord_smul wgen w (wgen⁻¹ • f), smul_inv_smul,
        ← hdivf (wgen • w), SemilinearAut.divisor_smul_apply, inv_smul_smul]

    have hpull : ∀ w' : Place (AlgebraicClosure ℚ) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))),
        Divisor.pullbackAlong β hβ ((p : ℤ) • (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) w' = w'.ord (β g) := by
      intro w'
      letI : Algebra ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.algebraAlong β
      haveI : IsScalarTower (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.isScalarTower_along β
      haveI : Algebra.IsIntegral ↥(xHFunctionFieldBar M H) ↥(laurentBaseChange (AlgebraicClosure ℚ) (xHTopFunctionFieldC ℚ M H (M * p))) := AlgebraicCurve.isIntegral_along β hβ
      exact Divisor.pullback_apply_eq_ord hpD w'

    have hpush : Divisor.pushforwardAlong α hα (Divisor.pullbackAlong β hβ ((p : ℤ) • (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)))) v = v.ord N :=
      hN (β g) hβg0 _ hpull v

    rw [SemilinearAut.divisor_smul_apply, Pic0.coe_degZeroCorrespondence]
    have hcorr : (p : ℤ) * Divisor.correspondence β α hβ hα (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (wgen⁻¹ • v) =
        Divisor.correspondence β α hβ hα ((p : ℤ) • (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) (wgen⁻¹ • v) := by
      rw [map_zsmul, Finsupp.smul_apply, smul_eq_mul]
    rw [hcorr, Divisor.correspondence_apply]
    have := SemilinearAut.ord_smul wgen (wgen⁻¹ • v) N
    rw [smul_inv_smul] at this
    rw [this]
    exact hN (β g) hβg0 _ hpull (wgen⁻¹ • v)
