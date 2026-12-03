import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Proper
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_comap_torsionIdeal_eq_comap_ker_one

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

set_option maxHeartbeats 3200000 in
theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) (G : RelativeGroupLaw T (projModelStrCR W)) (q : ℕ)
    {Y : Scheme.{u}} (γ : Y ⟶ projModelCR W) :
    (torsionIdeal G q).comap (γ ≫ toPullbackId) =
      (Scheme.Hom.ker (G.one (𝟙 _)).1).comap (γ ≫ G.schemeNsmul q) := by
  haveI hsep : IsSeparated (projModelStrCR W.toProjective) := by unfold projModelStrCR; infer_instance
  haveI hO : IsClosedImmersion (G.one (𝟙 _)).1 := by
    have : IsClosedImmersion ((G.one (𝟙 _)).1 ≫ projModelStrCR W.toProjective) := by
      rw [(G.one (𝟙 _)).2]; infer_instance
    exact .of_comp _ (projModelStrCR W.toProjective)

  have htP : (toPullbackId (W := W.toProjective)) ≫ pullback.fst _ _ = 𝟙 _ := pullback.lift_fst _ _ _
  haveI : IsIso (toPullbackId (W := W.toProjective)) :=
    isIso_of_comp_hom_eq_id (pullback.fst (projModelStrCR W.toProjective) (𝟙 (base (T := T)))) htP

  unfold torsionIdeal
  rw [← Scheme.IdealSheafData.ker_fst_of_isClosedImmersion, ← Scheme.IdealSheafData.ker_fst_of_isClosedImmersion]

  have hcond : pullback.fst (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ γ ≫ toPullbackId =
      pullback.lift (pullback.fst (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ γ) (pullback.snd (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1)
          (by rw [Category.assoc]; exact pullback.condition) ≫
        pullback.fst (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ toPullbackId := by
    rw [← Category.assoc, ← Category.assoc, pullback.lift_fst]
  have hPB : IsPullback (pullback.fst (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1)
      (pullback.lift (pullback.fst (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ γ) (pullback.snd (γ ≫ G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1)
        (by rw [Category.assoc]; exact pullback.condition))
      (γ ≫ toPullbackId) (pullback.fst (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ toPullbackId) := by
    refine IsPullback.of_isLimit' ⟨hcond⟩ (PullbackCone.IsLimit.mk hcond
      (fun s ↦ pullback.lift s.fst (s.snd ≫ pullback.snd (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1) ?_) ?_ ?_ ?_)
    · have h := s.condition
      rw [← Category.assoc, ← Category.assoc] at h
      have h' := (cancel_mono toPullbackId).mp h
      rw [← Category.assoc, h', Category.assoc, pullback.condition, Category.assoc]
    · intro s; exact pullback.lift_fst _ _ _
    · intro s
      apply pullback.hom_ext
      · rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst]
        have h := s.condition
        rw [← Category.assoc, ← Category.assoc] at h
        exact (cancel_mono toPullbackId).mp h
      · rw [Category.assoc, pullback.lift_snd, pullback.lift_snd]
    · intro s m h1 h2
      apply pullback.hom_ext
      · rw [pullback.lift_fst]; exact h1
      · rw [pullback.lift_snd, ← h2, Category.assoc, pullback.lift_snd]
  rw [← hPB.isoPullback_inv_fst, Scheme.Hom.ker_comp_of_isIso]
