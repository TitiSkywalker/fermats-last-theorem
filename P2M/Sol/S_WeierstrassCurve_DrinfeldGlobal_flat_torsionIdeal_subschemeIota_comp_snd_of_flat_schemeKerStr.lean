import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Proper
import Mathlib.CategoryTheory.Groupoid.Discrete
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_flat_torsionIdeal_subschemeIota_comp_snd_of_flat_schemeKerStr

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal NeronModelInfra

theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T)
    (G : RelativeGroupLaw T (projModelStrCR W)) (n : ℕ)
    (h : Flat (G.schemeKerStr n)) :
    Flat ((torsionIdeal G n).subschemeι ≫ pullback.snd (projModelStrCR W) (𝟙 (Spec (CommRingCat.of T)))) := by
  have hone : (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ projModelStrCR W = 𝟙 _ := (G.one (𝟙 _)).2
  haveI : IsClosedImmersion (G.one (𝟙 (Spec (CommRingCat.of T)))).1 := by
    have : IsClosedImmersion ((G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ projModelStrCR W) := by
      rw [hone]; infer_instance
    exact IsClosedImmersion.of_comp _ (projModelStrCR W)
  haveI : IsIso (toPullbackId (W := W)) := by
    have : toPullbackId (W := W) ≫ pullback.fst (projModelStrCR W) (𝟙 _) = 𝟙 _ := pullback.lift_fst _ _ _
    have h2 : toPullbackId (W := W) = inv (pullback.fst (projModelStrCR W) (𝟙 _)) := by
      rw [← Category.comp_id (toPullbackId (W := W)), ← IsIso.hom_inv_id (pullback.fst (projModelStrCR W) (𝟙 _)),
        ← Category.assoc, this, Category.id_comp]
    rw [h2]; infer_instance
  haveI hci : IsClosedImmersion (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W)) := inferInstance

  have hstr : (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W)) ≫ pullback.snd (projModelStrCR W) (𝟙 (Spec (CommRingCat.of T))) = G.schemeKerStr n := by
    rw [Category.assoc, show toPullbackId (W := W) ≫ pullback.snd (projModelStrCR W) (𝟙 _) = projModelStrCR W from
      pullback.lift_snd _ _ _]
    show pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ projModelStrCR W =
      pullback.snd (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1
    calc pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ projModelStrCR W
        = pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ (G.schemeNsmul n ≫ projModelStrCR W) := by
          rw [G.schemeNsmul_over n]
      _ = (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ G.schemeNsmul n) ≫ projModelStrCR W :=
          (Category.assoc _ _ _).symm
      _ = (pullback.snd (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ (G.one (𝟙 (Spec (CommRingCat.of T)))).1) ≫
            projModelStrCR W := by rw [pullback.condition]
      _ = pullback.snd (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 := by
          rw [Category.assoc, hone, Category.comp_id]
  have key : (torsionIdeal G n).subschemeι ≫ pullback.snd (projModelStrCR W) (𝟙 (Spec (CommRingCat.of T))) =
      inv (Scheme.Hom.toImage (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W))) ≫ G.schemeKerStr n := by
    change (Scheme.Hom.imageι (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W))) ≫ pullback.snd (projModelStrCR W) (𝟙 (Spec (CommRingCat.of T))) = _
    rw [← hstr, ← Scheme.Hom.toImage_imageι_assoc (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W)), IsIso.inv_hom_id_assoc]
  rw [key]
  haveI : IsOpenImmersion (inv (Scheme.Hom.toImage (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W)))) := IsOpenImmersion.of_isIso _
  haveI hF : Flat (inv (Scheme.Hom.toImage (pullback.fst (G.schemeNsmul n) (G.one (𝟙 (Spec (CommRingCat.of T)))).1 ≫ toPullbackId (W := W)))) := inferInstance
  exact @AlgebraicGeometry.Flat.comp _ _ _ _ _ hF h
