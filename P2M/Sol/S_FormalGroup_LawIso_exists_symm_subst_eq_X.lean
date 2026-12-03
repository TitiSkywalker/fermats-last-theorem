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
namespace P2MW.S_FormalGroup_LawIso_exists_symm_subst_eq_X

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem solution
    {R : Type u} [CommRing R] {F G : FormalGroup R} (ψ : FormalGroup.LawIso F G) :
    ∃ ψ' : FormalGroup.LawIso G F,
      PowerSeries.subst ψ.series ψ'.series = PowerSeries.X ∧
        PowerSeries.subst ψ'.series ψ.series = PowerSeries.X := by

  have hP0 : PowerSeries.constantCoeff ψ.series = 0 := ψ.constantCoeff_series
  have hu : IsUnit (PowerSeries.coeff 1 ψ.series) := ψ.isUnit_coeff_one
  have hQ0 : PowerSeries.constantCoeff (PowerSeries.substInvOfIsUnit ψ.series hu) = 0 :=
    PowerSeries.constantCoeff_substInvOfIsUnit _ _
  have hleft : PowerSeries.subst ψ.series (PowerSeries.substInvOfIsUnit ψ.series hu) = PowerSeries.X :=
    PowerSeries.subst_substInvOfIsUnit_left ψ.series hP0 hu
  have hright : PowerSeries.subst (PowerSeries.substInvOfIsUnit ψ.series hu) ψ.series = PowerSeries.X :=
    PowerSeries.subst_substInvOfIsUnit_right ψ.series hP0 hu

  have hsP : PowerSeries.HasSubst ψ.series := PowerSeries.HasSubst.of_constantCoeff_zero' hP0
  have hsQ : PowerSeries.HasSubst (PowerSeries.substInvOfIsUnit ψ.series hu) :=
    PowerSeries.HasSubst.of_constantCoeff_zero' hQ0
  have hsF : PowerSeries.HasSubst F.toPowerSeries := PowerSeries.HasSubst.of_constantCoeff_zero F.zero_constantCoeff
  have hvec : ∀ φ : PowerSeries R,
      (![LawHom.substX 0 φ, LawHom.substX 1 φ] : Fin 2 → MvPowerSeries (Fin 2) R) = fun s => LawHom.substX s φ := by
    intro φ; funext s; fin_cases s <;> rfl
  have hcX : ∀ (φ : PowerSeries R), PowerSeries.constantCoeff φ = 0 →
      ∀ s : Fin 2, MvPowerSeries.constantCoeff (LawHom.substX s φ) = 0 :=
    fun φ hφ s => PowerSeries.constantCoeff_subst_eq_zero (MvPowerSeries.constantCoeff_X _) _ hφ
  have hXP : MvPowerSeries.HasSubst (fun s : Fin 2 => LawHom.substX s ψ.series) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (hcX _ hP0)
  have hXQ : MvPowerSeries.HasSubst (fun s : Fin 2 => LawHom.substX s (PowerSeries.substInvOfIsUnit ψ.series hu)) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (hcX _ hQ0)
  have hFc : MvPowerSeries.HasSubst (fun _ : Unit => F.toPowerSeries) := hsF.const
  have hXs : ∀ s : Fin 2, MvPowerSeries.HasSubst (fun _ : Unit => (MvPowerSeries.X s : MvPowerSeries (Fin 2) R)) :=
    fun s => (PowerSeries.HasSubst.X s).const
  have hMvF : PowerSeries.HasSubst
      (MvPowerSeries.subst (fun s : Fin 2 => LawHom.substX s (PowerSeries.substInvOfIsUnit ψ.series hu)) F.toPowerSeries) :=
    PowerSeries.HasSubst.of_constantCoeff_zero
      (MvPowerSeries.constantCoeff_subst_eq_zero hXQ (hcX _ hQ0) F.zero_constantCoeff)

  have hψc := ψ.comm
  rw [hvec] at hψc

  have key : ∀ s : Fin 2,
      MvPowerSeries.subst (fun t : Fin 2 => LawHom.substX t (PowerSeries.substInvOfIsUnit ψ.series hu))
        (LawHom.substX s ψ.series) = MvPowerSeries.X s := by
    intro s
    rw [show LawHom.substX s ψ.series =
          PowerSeries.subst (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) ψ.series from rfl,
      PowerSeries.subst_def (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) ψ.series,
      MvPowerSeries.subst_comp_subst_apply (hXs s) hXQ, MvPowerSeries.subst_X hXQ s,
      show LawHom.substX s (PowerSeries.substInvOfIsUnit ψ.series hu) =
          PowerSeries.subst (MvPowerSeries.X s : MvPowerSeries (Fin 2) R) (PowerSeries.substInvOfIsUnit ψ.series hu) from rfl,
      ← PowerSeries.subst_def, ← PowerSeries.subst_comp_subst_apply hsQ (PowerSeries.HasSubst.X s), hright,
      PowerSeries.subst_X (PowerSeries.HasSubst.X s)]

  have e := congrArg
    (MvPowerSeries.subst (fun t : Fin 2 => LawHom.substX t (PowerSeries.substInvOfIsUnit ψ.series hu))) hψc
  rw [PowerSeries.subst_def F.toPowerSeries ψ.series, MvPowerSeries.subst_comp_subst_apply hFc hXQ,
    MvPowerSeries.subst_comp_subst_apply hXP hXQ, ← PowerSeries.subst_def] at e
  simp only [key] at e
  rw [← MvPowerSeries.map_algebraMap_eq_subst_X, Algebra.algebraMap_self, MvPowerSeries.map_id] at e

  refine ⟨⟨⟨PowerSeries.substInvOfIsUnit ψ.series hu, hQ0, ?_⟩, ?_⟩, hleft, hright⟩
  ·
    rw [hvec]
    have e' : G.toPowerSeries =
        PowerSeries.subst (MvPowerSeries.subst
          (fun t : Fin 2 => LawHom.substX t (PowerSeries.substInvOfIsUnit ψ.series hu)) F.toPowerSeries) ψ.series := by
      simpa using e.symm
    rw [e', ← PowerSeries.subst_comp_subst_apply hsP hMvF, hleft, PowerSeries.subst_X hMvF]
  ·
    show IsUnit (PowerSeries.coeff 1 (PowerSeries.substInvOfIsUnit ψ.series hu))
    rw [PowerSeries.coeff_one_substInvOfIsUnit]
    exact Units.isUnit _
