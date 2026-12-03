import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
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
namespace P2MW.S_ModularCurve_UVCrossingModel_exists_ringEquiv_apply_U_apply_V_apply_const_of_ringEquiv

set_option autoImplicit false

open ModularCurve ModularCurve.UVCrossingModel

namespace ModelTransport

noncomputable def mapEquiv {σ : Type*} {W W' : Type*} [CommRing W] [CommRing W'] (ρ : W ≃+* W') :
    MvPowerSeries σ W ≃+* MvPowerSeries σ W' :=
  RingEquiv.ofRingHom (MvPowerSeries.map (ρ : W →+* W')) (MvPowerSeries.map (ρ.symm : W' →+* W))
    (by
      ext p n
      simp)
    (by
      ext p n
      simp)

theorem mapEquiv_apply {σ : Type*} {W W' : Type*} [CommRing W] [CommRing W'] (ρ : W ≃+* W')
    (p : MvPowerSeries σ W) : mapEquiv ρ p = MvPowerSeries.map (ρ : W →+* W') p := rfl

end ModelTransport

open ModelTransport in
theorem solution
    (W W' : Type) [CommRing W] [CommRing W'] (ρ : W ≃+* W') (π : W) :
    ∃ θ : UVCrossingModel W π ≃+* UVCrossingModel W' (ρ π),
      θ (U π) = U (ρ π) ∧ θ (V π) = V (ρ π) ∧ ∀ w : W, θ (const π w) = const (ρ π) (ρ w) := by
  classical
  have hIJ : uvCrossingIdeal W' (ρ π) = (uvCrossingIdeal W π).map (mapEquiv (σ := Fin 2) ρ : MvPowerSeries (Fin 2) W →+* MvPowerSeries (Fin 2) W') := by
    show Ideal.span _ = Ideal.map _ (Ideal.span _)
    rw [Ideal.map_span, Set.image_singleton]
    congr 2
    show _ = mapEquiv ρ _
    rw [mapEquiv_apply, map_sub, map_mul, MvPowerSeries.map_X, MvPowerSeries.map_X, MvPowerSeries.map_C]
    rfl
  refine ⟨Ideal.quotientEquiv _ _ (mapEquiv (σ := Fin 2) ρ) hIJ, ?_, ?_, ?_⟩
  · show Ideal.quotientEquiv _ _ _ hIJ (Ideal.Quotient.mk _ (MvPowerSeries.X 0)) = Ideal.Quotient.mk _ (MvPowerSeries.X 0)
    rw [Ideal.quotientEquiv_mk, mapEquiv_apply, MvPowerSeries.map_X]
  · show Ideal.quotientEquiv _ _ _ hIJ (Ideal.Quotient.mk _ (MvPowerSeries.X 1)) = Ideal.Quotient.mk _ (MvPowerSeries.X 1)
    rw [Ideal.quotientEquiv_mk, mapEquiv_apply, MvPowerSeries.map_X]
  · intro w
    show Ideal.quotientEquiv _ _ _ hIJ (Ideal.Quotient.mk _ (MvPowerSeries.C w)) = Ideal.Quotient.mk _ (MvPowerSeries.C (ρ w))
    rw [Ideal.quotientEquiv_mk, mapEquiv_apply, MvPowerSeries.map_C]
    rfl
