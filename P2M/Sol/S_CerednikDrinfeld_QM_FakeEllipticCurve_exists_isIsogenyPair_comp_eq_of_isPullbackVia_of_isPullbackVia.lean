import Mathlib
import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
import Definitions.Def_CerednikDrinfeld_QMIsogeny
import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_isIsogenyPair_comp_eq_of_isPullbackVia_of_isPullbackVia

set_option autoImplicit false

open Quaternion CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    {B : Type} [CommRing B] {E Ef : FakeEllipticCurve Λ N B} {d : ℕ}
    (q : E.A ⟶ Ef.A) (q' : Ef.A ⟶ E.A) (hqq' : FakeEllipticCurve.IsIsogenyPair d E Ef q q')
    {L : Type} [CommRing L] (φ : B →+* L)
    {EL EfL : FakeEllipticCurve Λ N L}
    (g : EL.A ⟶ E.A) (hg : FakeEllipticCurve.IsPullbackVia φ E EL g)
    (gf : EfL.A ⟶ Ef.A) (hgf : FakeEllipticCurve.IsPullbackVia φ Ef EfL gf) :
    ∃ (qL : EL.A ⟶ EfL.A) (qL' : EfL.A ⟶ EL.A), qL ≫ gf = g ≫ q ∧ qL' ≫ g = gf ≫ q' ∧
      FakeEllipticCurve.IsIsogenyPair d EL EfL qL qL' := by
  classical
  obtain ⟨hq, hq', hmulq, hmulq', hactq, hactq', hcomp⟩ := hqq'
  obtain ⟨hgP, hgmul, hgact, hglev⟩ := hg
  obtain ⟨hgfP, hgfmul, hgfact, hgflev⟩ := hgf

  have mcongr : ∀ {S : Type} [CommRing S] (F : FakeEllipticCurve Λ N S) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S))
      (P₁ P₂ Q₁ Q₂ : SchemeHomOver t F.f), P₁.1 = P₂.1 → Q₁.1 = Q₂.1 → (F.L.mul t P₁ Q₁).1 = (F.L.mul t P₂ Q₂).1 := by
    intro S _ F T t P₁ P₂ Q₁ Q₂ hP hQ
    obtain rfl : P₁ = P₂ := Subtype.ext hP
    obtain rfl : Q₁ = Q₂ := Subtype.ext hQ
    rfl

  have wq : (g ≫ q) ≫ Ef.f = EL.f ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hq, hgP.w]
  have wq' : (gf ≫ q') ≫ E.f = EfL.f ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hq', hgfP.w]
  refine ⟨hgfP.lift (g ≫ q) EL.f wq, hgP.lift (gf ≫ q') EfL.f wq', hgfP.lift_fst _ _ _, hgP.lift_fst _ _ _, ?_⟩
  have hqL : hgfP.lift (g ≫ q) EL.f wq ≫ gf = g ≫ q := hgfP.lift_fst _ _ _
  have hqLf : hgfP.lift (g ≫ q) EL.f wq ≫ EfL.f = EL.f := hgfP.lift_snd _ _ _
  have hqL' : hgP.lift (gf ≫ q') EfL.f wq' ≫ g = gf ≫ q' := hgP.lift_fst _ _ _
  have hqL'f : hgP.lift (gf ≫ q') EfL.f wq' ≫ EL.f = EfL.f := hgP.lift_snd _ _ _
  set qL := hgfP.lift (g ≫ q) EL.f wq with hqLdef
  set qL' := hgP.lift (gf ≫ q') EfL.f wq' with hqL'def
  refine ⟨hqLf, hqL'f, ?_, ?_, ?_, ?_, ?_⟩
  ·
    intro T t P Q
    apply Subtype.ext
    apply hgfP.hom_ext
    · have pP : (P.1 ≫ g) ≫ E.f = t ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hgP.w, ← Category.assoc, P.2]
      have pQ : (Q.1 ≫ g) ≫ E.f = t ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hgP.w, ← Category.assoc, Q.2]
      have e := congrArg Subtype.val (hmulq (t ≫ Spec.map (CommRingCat.ofHom φ)) ⟨P.1 ≫ g, pP⟩ ⟨Q.1 ≫ g, pQ⟩)
      rw [mapPt_coe] at e
      have lhs : ((EL.L.mul t P Q).1 ≫ qL) ≫ gf =
          (Ef.L.mul (t ≫ Spec.map (CommRingCat.ofHom φ)) (mapPt q hq ⟨P.1 ≫ g, pP⟩) (mapPt q hq ⟨Q.1 ≫ g, pQ⟩)).1 := by
        rw [Category.assoc, hqL, ← Category.assoc]
        exact (congrArg (· ≫ q) (hgmul t P Q)).trans e
      rw [mapPt_coe, lhs, hgfmul t]
      exact mcongr Ef _ _ _ _ _
        (show (P.1 ≫ g) ≫ q = (P.1 ≫ qL) ≫ gf by rw [Category.assoc, Category.assoc, hqL])
        (show (Q.1 ≫ g) ≫ q = (Q.1 ≫ qL) ≫ gf by rw [Category.assoc, Category.assoc, hqL])
    · rw [mapPt_coe, Category.assoc, hqLf, (EL.L.mul t P Q).2, (EfL.L.mul t _ _).2]
  · intro T t P Q
    apply Subtype.ext
    apply hgP.hom_ext
    · have pP : (P.1 ≫ gf) ≫ Ef.f = t ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hgfP.w, ← Category.assoc, P.2]
      have pQ : (Q.1 ≫ gf) ≫ Ef.f = t ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, hgfP.w, ← Category.assoc, Q.2]
      have e := congrArg Subtype.val (hmulq' (t ≫ Spec.map (CommRingCat.ofHom φ)) ⟨P.1 ≫ gf, pP⟩ ⟨Q.1 ≫ gf, pQ⟩)
      rw [mapPt_coe] at e
      have lhs : ((EfL.L.mul t P Q).1 ≫ qL') ≫ g =
          (E.L.mul (t ≫ Spec.map (CommRingCat.ofHom φ)) (mapPt q' hq' ⟨P.1 ≫ gf, pP⟩) (mapPt q' hq' ⟨Q.1 ≫ gf, pQ⟩)).1 := by
        rw [Category.assoc, hqL', ← Category.assoc]
        exact (congrArg (· ≫ q') (hgfmul t P Q)).trans e
      rw [mapPt_coe, lhs, hgmul t]
      exact mcongr E _ _ _ _ _
        (show (P.1 ≫ gf) ≫ q' = (P.1 ≫ qL') ≫ g by rw [Category.assoc, Category.assoc, hqL'])
        (show (Q.1 ≫ gf) ≫ q' = (Q.1 ≫ qL') ≫ g by rw [Category.assoc, Category.assoc, hqL'])
    · rw [mapPt_coe, Category.assoc, hqL'f, (EfL.L.mul t P Q).2, (EL.L.mul t _ _).2]
  ·
    intro x
    apply hgfP.hom_ext
    · rw [Category.assoc, Category.assoc, hqL, hgfact x, reassoc_of% hqL, reassoc_of% (hgact x), hactq x]
    · rw [Category.assoc, Category.assoc, hqLf, EL.act_over, EfL.act_over, hqLf]
  · intro x
    apply hgP.hom_ext
    · rw [Category.assoc, Category.assoc, hqL', hgact x, reassoc_of% hqL', reassoc_of% (hgfact x), hactq' x]
    · rw [Category.assoc, Category.assoc, hqL'f, EfL.act_over, EL.act_over, hqL'f]
  ·
    intro hd
    obtain ⟨h₁, h₂⟩ := hcomp hd
    constructor
    · apply hgP.hom_ext
      · rw [Category.assoc, hqL', reassoc_of% hqL, h₁, hgact]
      · rw [Category.assoc, hqL'f, hqLf, EL.act_over]
    · apply hgfP.hom_ext
      · rw [Category.assoc, hqL, reassoc_of% hqL', h₂, hgfact]
      · rw [Category.assoc, hqLf, hqL'f, EfL.act_over]
