import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Order.CompletePartialOrder
import Definitions.Def_FormalGroup_NSeries
import Definitions.Def_FormalGroup_PointTransport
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
namespace P2MW.S_FormalGroup_LawHom_subst_nthSeries_series_eq

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem solution
    {R : Type*} [CommRing R] {F' F : FormalGroup R} (ψ : FormalGroup.LawHom F' F) (n : ℕ) :
    PowerSeries.subst (F'.nthSeries n) ψ.series = PowerSeries.subst ψ.series (F.nthSeries n) := by
  classical
  have hψ0 : PowerSeries.constantCoeff ψ.series = 0 := ψ.constantCoeff_series
  have hψ : PowerSeries.HasSubst ψ.series := PowerSeries.HasSubst.of_constantCoeff_zero' hψ0
  have hψc : MvPowerSeries.HasSubst (fun _ : Unit => ψ.series) := PowerSeries.HasSubst.const hψ
  induction n with
  | zero =>
    rw [FormalGroup.nthSeries_zero, FormalGroup.nthSeries_zero, ← PowerSeries.coe_substAlgHom hψ, map_zero]
    ext e
    rw [PowerSeries.coeff_subst' PowerSeries.HasSubst.zero', map_zero]
    apply finsum_eq_zero_of_forall_eq_zero
    intro d
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, hψ0, zero_smul]
    · rw [zero_pow hd.ne', map_zero, smul_zero]
  | succ n ih =>

    have hb : MvPowerSeries.HasSubst (![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R) :=
      F'.hasSubst_nthSeries n
    have hF' : MvPowerSeries.HasSubst (fun _ : Unit => F'.toPowerSeries) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero fun _ => F'.zero_constantCoeff
    have hsX : ∀ i : Fin 2, MvPowerSeries.constantCoeff (FormalGroup.LawHom.substX i ψ.series) = 0 := by
      intro i
      unfold FormalGroup.LawHom.substX
      exact PowerSeries.constantCoeff_subst_eq_zero (MvPowerSeries.constantCoeff_X i) _ hψ0
    have hS : MvPowerSeries.HasSubst (![FormalGroup.LawHom.substX 0 ψ.series, FormalGroup.LawHom.substX 1 ψ.series] :
        Fin 2 → MvPowerSeries (Fin 2) R) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero (Fin.forall_fin_two.mpr ⟨hsX 0, hsX 1⟩)

    have key := congrArg (MvPowerSeries.subst (![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R)) ψ.comm

    have eL : MvPowerSeries.subst (![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R)
        (PowerSeries.subst F'.toPowerSeries ψ.series) = PowerSeries.subst (F'.nthSeries (n + 1)) ψ.series := by
      rw [PowerSeries.subst, MvPowerSeries.subst_comp_subst_apply hF' hb, FormalGroup.nthSeries_succ]
      rfl

    have eXi : ∀ i : Fin 2, MvPowerSeries.subst (![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R)
        (FormalGroup.LawHom.substX i ψ.series) =
        PowerSeries.subst ((![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R) i) ψ.series := by
      intro i
      unfold FormalGroup.LawHom.substX
      rw [PowerSeries.subst, MvPowerSeries.subst_comp_subst_apply
        (MvPowerSeries.hasSubst_of_constantCoeff_zero fun _ => MvPowerSeries.constantCoeff_X i) hb,
        MvPowerSeries.subst_X hb]
      rfl
    have eR : MvPowerSeries.subst (![F'.nthSeries n, PowerSeries.X] : Fin 2 → PowerSeries R)
        (MvPowerSeries.subst ![FormalGroup.LawHom.substX 0 ψ.series, FormalGroup.LawHom.substX 1 ψ.series]
          F.toPowerSeries) =
        MvPowerSeries.subst ![PowerSeries.subst ψ.series (F.nthSeries n), ψ.series] F.toPowerSeries := by
      rw [MvPowerSeries.subst_comp_subst_apply hS hb]
      congr 1
      funext i
      fin_cases i
      · show MvPowerSeries.subst _ (FormalGroup.LawHom.substX 0 ψ.series) = _
        rw [eXi 0]; show PowerSeries.subst (F'.nthSeries n) ψ.series = _; rw [ih]; rfl
      · show MvPowerSeries.subst _ (FormalGroup.LawHom.substX 1 ψ.series) = _
        rw [eXi 1]; show PowerSeries.subst PowerSeries.X ψ.series = _; rw [PowerSeries.X_subst]; rfl

    have eG : PowerSeries.subst ψ.series (F.nthSeries (n + 1)) =
        MvPowerSeries.subst ![PowerSeries.subst ψ.series (F.nthSeries n), ψ.series] F.toPowerSeries := by
      rw [FormalGroup.nthSeries_succ, PowerSeries.subst,
        MvPowerSeries.subst_comp_subst_apply (F.hasSubst_nthSeries n) hψc]
      congr 1
      funext i
      fin_cases i
      · rfl
      · show MvPowerSeries.subst (fun _ : Unit => ψ.series) PowerSeries.X = ψ.series
        exact PowerSeries.subst_X hψ
    rw [← eL, key, eR, eG]
