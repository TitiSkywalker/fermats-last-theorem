import Mathlib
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
namespace P2MW.S_FormalGroup_LawHom_exists_comp_series_eq_subst

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem solution
    {R : Type u} [CommRing R] {F G H : FormalGroup R}
    (θ : FormalGroup.LawHom F G) (η : FormalGroup.LawHom G H) :
    ∃ κ : FormalGroup.LawHom F H, κ.series = PowerSeries.subst θ.series η.series ∧
      PowerSeries.coeff 1 κ.series = PowerSeries.coeff 1 η.series * PowerSeries.coeff 1 θ.series := by
  have hθ0 : PowerSeries.constantCoeff θ.series = 0 := θ.constantCoeff_series
  have hη0 : PowerSeries.constantCoeff η.series = 0 := η.constantCoeff_series
  have hsθ : PowerSeries.HasSubst θ.series := PowerSeries.HasSubst.of_constantCoeff_zero' hθ0
  have hsF : PowerSeries.HasSubst F.toPowerSeries := PowerSeries.HasSubst.of_constantCoeff_zero F.zero_constantCoeff
  have hsG : PowerSeries.HasSubst G.toPowerSeries := PowerSeries.HasSubst.of_constantCoeff_zero G.zero_constantCoeff

  have hvec : ∀ φ : PowerSeries R,
      (![LawHom.substX 0 φ, LawHom.substX 1 φ] : Fin 2 → MvPowerSeries (Fin 2) R) = fun s => LawHom.substX s φ := by
    intro φ; funext s; fin_cases s <;> rfl
  have hcX : ∀ (φ : PowerSeries R), PowerSeries.constantCoeff φ = 0 →
      ∀ s : Fin 2, MvPowerSeries.constantCoeff (LawHom.substX s φ) = 0 :=
    fun φ hφ s => PowerSeries.constantCoeff_subst_eq_zero (MvPowerSeries.constantCoeff_X _) _ hφ
  have hXθ : MvPowerSeries.HasSubst (fun s : Fin 2 => LawHom.substX s θ.series) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (hcX _ hθ0)
  have hXη : MvPowerSeries.HasSubst (fun s : Fin 2 => LawHom.substX s η.series) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (hcX _ hη0)
  have hGc : MvPowerSeries.HasSubst (fun _ : Unit => G.toPowerSeries) := hsG.const
  have hXs : ∀ s : Fin 2, MvPowerSeries.HasSubst (fun _ : Unit => (MvPowerSeries.X s : MvPowerSeries (Fin 2) R)) :=
    fun s => (PowerSeries.HasSubst.X s).const

  have hθc := θ.comm
  have hηc := η.comm
  rw [hvec] at hθc hηc

  have key : ∀ s : Fin 2,
      MvPowerSeries.subst (fun t : Fin 2 => LawHom.substX t θ.series) (LawHom.substX s η.series) =
        LawHom.substX s (PowerSeries.subst θ.series η.series) := by
    intro s
    rw [show LawHom.substX s (PowerSeries.subst θ.series η.series) =
          PowerSeries.subst (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) (PowerSeries.subst θ.series η.series) from rfl,
      show LawHom.substX s η.series =
          PowerSeries.subst (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) η.series from rfl,
      PowerSeries.subst_comp_subst_apply hsθ (PowerSeries.HasSubst.X s),
      PowerSeries.subst_def (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) η.series,
      MvPowerSeries.subst_comp_subst_apply (hXs s) hXθ, MvPowerSeries.subst_X hXθ s]
    rfl
  refine ⟨⟨PowerSeries.subst θ.series η.series, ?_, ?_⟩, rfl, ?_⟩
  ·
    exact PowerSeries.constantCoeff_subst_eq_zero hθ0 _ hη0
  ·
    rw [hvec, PowerSeries.subst_comp_subst_apply hsθ hsF, hθc,
      PowerSeries.subst_def (MvPowerSeries.subst _ G.toPowerSeries) η.series]
    have e := congrArg (MvPowerSeries.subst (fun s : Fin 2 => LawHom.substX s θ.series)) hηc
    rw [PowerSeries.subst_def G.toPowerSeries η.series, MvPowerSeries.subst_comp_subst_apply hGc hXθ,
      MvPowerSeries.subst_comp_subst_apply hXη hXθ] at e
    rw [e]
    congr 1
    funext s
    exact key s
  ·
    rw [PowerSeries.coeff_subst' hsθ, finsum_eq_single _ 1]
    · rw [pow_one, smul_eq_mul]
    · intro d hd
      rcases Nat.lt_or_gt_of_ne hd with h | h
      · have h0 : d = 0 := by omega
        subst h0
        rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, hη0, zero_smul]
      · obtain ⟨t, ht⟩ := PowerSeries.X_dvd_iff.mpr hθ0
        rw [ht, mul_pow, PowerSeries.coeff_X_pow_mul', if_neg (by omega), smul_zero]
