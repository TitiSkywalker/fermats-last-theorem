import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isHomogeneousVBasis_map_and_hasStructureConstants_map_of_hom_of_isIso

set_option autoImplicit false

universe u

namespace DDTr
open CerednikDrinfeld CerednikDrinfeld.SpecialFormal
open scoped Matrix

section Generic
variable {q : ℕ} [Fact q.Prime]
variable {B : Type u} [CommRing B] {B' : Type u} [CommRing B']

open MvPowerSeries in
theorem linearPart_comp (ψ φ : Series B) (hφ : ∀ i, constantCoeff (φ i) = 0) :
    MvFormalGroup.linearPart (ψ.comp φ) = MvFormalGroup.linearPart ψ * MvFormalGroup.linearPart φ :=
  MvFormalGroup.linearPart_subst hφ ψ

theorem linearPart_id : MvFormalGroup.linearPart (Series.id B) = 1 := by
  unfold Series.id
  exact MvFormalGroup.linearPart_X

end Generic

end DDTr

open DDTr in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (X Y : CerednikDrinfeld.FormalODModule p B) (θ : X.Hom Y) (hθ : θ.IsIso)
    (γ : Fin 2 → MvFormalGroup.CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (a : ℕ → Fin 2 → B) (ha : X.HasStructureConstants γ a) :
    Y.IsHomogeneousVBasis j (fun i => MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) ∧
      Y.HasStructureConstants (fun i => MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) a := by
  classical

  have hact : ∀ c : CerednikDrinfeld.Zp2 p, (Y.actEnd c).comp θ.toLawHom = θ.toLawHom.comp (X.actEnd c) := by
    intro c
    apply MvFormalGroup.Hom.ext
    funext i
    exact (congrFun (θ.isODHom.2.1 c) i).symm
  have hvarpi : Y.varpiEnd.comp θ.toLawHom = θ.toLawHom.comp X.varpiEnd := by
    apply MvFormalGroup.Hom.ext
    funext i
    exact (congrFun θ.isODHom.2.2 i).symm
  have hendAct : ∀ (φX : MvFormalGroup.End X.F) (φY : MvFormalGroup.End Y.F), φY.comp θ.toLawHom = θ.toLawHom.comp φX →
      ∀ f : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.endAct φY (MvFormalGroup.CartierModule.map θ.toLawHom f) =
        MvFormalGroup.CartierModule.map θ.toLawHom (MvFormalGroup.CartierModule.endAct φX f) := by
    intro φX φY h f
    rw [MvFormalGroup.CartierModule.endAct_apply, MvFormalGroup.CartierModule.endAct_apply,
      ← MvFormalGroup.CartierModule.map_comp, h, MvFormalGroup.CartierModule.map_comp]

  have hVit : ∀ (n : ℕ) (f : MvFormalGroup.CartierModule p X.F),
      MvFormalGroup.CartierModule.map θ.toLawHom ((⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := X.F)))^[n] f) =
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Y.F)))^[n] (MvFormalGroup.CartierModule.map θ.toLawHom f) := by
    intro n
    induction n with
    | zero => intro f; rfl
    | succ n ih => intro f; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', MvFormalGroup.CartierModule.map_verschiebungInt, ih]

  obtain ⟨g, hg₁, hg₂⟩ := hθ
  have hgθ : g.toSeries.comp θ.toSeries = CerednikDrinfeld.SpecialFormal.Series.id B := congrArg CerednikDrinfeld.FormalODModule.Hom.toSeries hg₁
  have hlin : MvFormalGroup.linearPart g.toSeries * MvFormalGroup.linearPart θ.toSeries = 1 := by
    have h := congrArg MvFormalGroup.linearPart hgθ

    rwa [linearPart_comp _ _ θ.isODHom.1.1, linearPart_id] at h
  refine ⟨⟨fun i => ?_, ?_⟩, ?_⟩
  ·
    rw [CerednikDrinfeld.FormalODModule.mem_gradedPiece_iff]
    intro c
    rw [hendAct _ _ (hact _), (CerednikDrinfeld.FormalODModule.mem_gradedPiece_iff X j i (γ i)).mp (hγ.1 i) c,
      MvFormalGroup.CartierModule.map_homothety]
  ·
    have ht : (Matrix.of fun i k => MvFormalGroup.CartierModule.tangent (MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) k) =
        (Matrix.of fun i k => MvFormalGroup.CartierModule.tangent (γ i) k) * (MvFormalGroup.linearPart θ.toSeries).transpose := by
      ext i k
      rw [Matrix.of_apply, MvFormalGroup.CartierModule.tangent_map, Matrix.mul_apply]
      simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, Matrix.transpose_apply]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [mul_comm]; rfl
    rw [ht, Matrix.det_mul, Matrix.det_transpose]
    have hu : IsUnit ((MvFormalGroup.linearPart g.toSeries).det * (MvFormalGroup.linearPart θ.toSeries).det) := by
      rw [← Matrix.det_mul, hlin, Matrix.det_one]; exact isUnit_one
    exact hγ.2.mul (IsUnit.mul_iff.mp hu).2
  ·
    intro i N
    obtain ⟨h, hh⟩ := ha i N
    refine ⟨MvFormalGroup.CartierModule.map θ.toLawHom h, ?_⟩
    rw [hendAct _ _ hvarpi, hh, map_add, map_sum, hVit]
    congr 1
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hVit, MvFormalGroup.CartierModule.map_homothety]

