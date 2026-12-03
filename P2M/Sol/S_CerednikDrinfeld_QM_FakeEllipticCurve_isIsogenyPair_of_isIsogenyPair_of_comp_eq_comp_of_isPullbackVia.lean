import Definitions.Def_CerednikDrinfeld_QMFormalModuleOf
import Mathlib.AlgebraicGeometry.Cover.Over
import Definitions.Def_CerednikDrinfeld_QMIsogeny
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_isIsogenyPair_of_isIsogenyPair_of_comp_eq_comp_of_isPullbackVia

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

namespace IsogenyPairDescends

universe u

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)

def IsHom (χ : A ⟶ A) (hχ : χ ≫ f = f) : Prop :=
  ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f),
    mapPt χ hχ (L.mul t P Q) = L.mul t (mapPt χ hχ P) (mapPt χ hχ Q)

theorem mapPt_comp (χ χ' : A ⟶ A) (hχ : χ ≫ f = f) (hχ' : χ' ≫ f = f) (h : (χ ≫ χ') ≫ f = f)
    {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) :
    mapPt (χ ≫ χ') h P = mapPt χ' hχ' (mapPt χ hχ P) := by
  apply Subtype.ext
  simp only [mapPt_coe, Category.assoc]

theorem comp_over {χ χ' : A ⟶ A} (hχ : χ ≫ f = f) (hχ' : χ' ≫ f = f) : (χ ≫ χ') ≫ f = f := by
  rw [Category.assoc, hχ', hχ]

theorem IsHom.comp {χ χ' : A ⟶ A} {hχ : χ ≫ f = f} {hχ' : χ' ≫ f = f}
    (h₁ : IsHom L χ hχ) (h₂ : IsHom L χ' hχ') : IsHom L (χ ≫ χ') (comp_over hχ hχ') := by
  intro T t P Q
  rw [mapPt_comp χ χ' hχ hχ', mapPt_comp χ χ' hχ hχ', mapPt_comp χ χ' hχ hχ', h₁, h₂]

end IsogenyPairDescends

open IsogenyPairDescends in
theorem solution
    {N : ℕ} {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    {k₀ : Type} [Field k₀] (A₀ : FakeEllipticCurve Λ N k₀)
    {Bb : Type} [CommRing Bb] (ψb : k₀ →+* Bb)
    (Ab : FakeEllipticCurve Λ N Bb) (gA : Ab.A ⟶ A₀.A) (hAb : FakeEllipticCurve.IsPullbackVia ψb A₀ Ab gA)

    (huniq : ∀ (χ χ' : A₀.A ⟶ A₀.A) (hχ : χ ≫ A₀.f = A₀.f) (hχ' : χ' ≫ A₀.f = A₀.f),
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k₀)) (P Q : SchemeHomOver t A₀.f),
        mapPt χ hχ (A₀.L.mul t P Q) = A₀.L.mul t (mapPt χ hχ P) (mapPt χ hχ Q)) →
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k₀)) (P Q : SchemeHomOver t A₀.f),
        mapPt χ' hχ' (A₀.L.mul t P Q) = A₀.L.mul t (mapPt χ' hχ' P) (mapPt χ' hχ' Q)) →
      gA ≫ χ = gA ≫ χ' → χ = χ')
    (d : ℕ) (φ ψ : Ab.A ⟶ Ab.A) (hpair : FakeEllipticCurve.IsIsogenyPair d Ab Ab φ ψ)
    (φ₀ ψ₀ : A₀.A ⟶ A₀.A) (hφ₀ : φ₀ ≫ A₀.f = A₀.f) (hψ₀ : ψ₀ ≫ A₀.f = A₀.f)
    (hφ₀hom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k₀)) (P Q : SchemeHomOver t A₀.f),
      mapPt φ₀ hφ₀ (A₀.L.mul t P Q) = A₀.L.mul t (mapPt φ₀ hφ₀ P) (mapPt φ₀ hφ₀ Q))
    (hψ₀hom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k₀)) (P Q : SchemeHomOver t A₀.f),
      mapPt ψ₀ hψ₀ (A₀.L.mul t P Q) = A₀.L.mul t (mapPt ψ₀ hψ₀ P) (mapPt ψ₀ hψ₀ Q))
    (hφg : φ ≫ gA = gA ≫ φ₀) (hψg : ψ ≫ gA = gA ≫ ψ₀) :
    FakeEllipticCurve.IsIsogenyPair d A₀ A₀ φ₀ ψ₀ := by
  obtain ⟨hφ, hψ, -, -, hφact, hψact, hcomp⟩ := hpair
  obtain ⟨hg, -, hact, -⟩ := hAb

  have Hφ₀ : IsHom A₀.L φ₀ hφ₀ := fun t P Q => hφ₀hom t P Q
  have Hψ₀ : IsHom A₀.L ψ₀ hψ₀ := fun t P Q => hψ₀hom t P Q
  have Hact : ∀ x : ↥Λ, IsHom A₀.L (A₀.act x) (A₀.act_over x) := by
    intro x T t P Q
    exact A₀.act_hom x t P Q

  have U : ∀ (χ χ' : A₀.A ⟶ A₀.A) (hχ : χ ≫ A₀.f = A₀.f) (hχ' : χ' ≫ A₀.f = A₀.f),
      IsHom A₀.L χ hχ → IsHom A₀.L χ' hχ' → gA ≫ χ = gA ≫ χ' → χ = χ' :=
    fun χ χ' hχ hχ' h₁ h₂ h => huniq χ χ' hχ hχ' (fun t P Q => h₁ t P Q) (fun t P Q => h₂ t P Q) h
  refine ⟨hφ₀, hψ₀, fun t P Q => hφ₀hom t P Q, fun t P Q => hψ₀hom t P Q, ?_, ?_, ?_⟩
  · intro x
    refine U _ _ (comp_over (A₀.act_over x) hφ₀) (comp_over hφ₀ (A₀.act_over x))
      (IsHom.comp A₀.L (Hact x) Hφ₀) (IsHom.comp A₀.L Hφ₀ (Hact x)) ?_
    calc gA ≫ (A₀.act x ≫ φ₀) = (Ab.act x ≫ gA) ≫ φ₀ := by rw [hact x, Category.assoc]
      _ = Ab.act x ≫ (φ ≫ gA) := by rw [Category.assoc, hφg]
      _ = (φ ≫ Ab.act x) ≫ gA := by rw [← Category.assoc, hφact x]
      _ = gA ≫ (φ₀ ≫ A₀.act x) := by rw [Category.assoc, hact x, ← Category.assoc, hφg, Category.assoc]
  · intro x
    refine U _ _ (comp_over (A₀.act_over x) hψ₀) (comp_over hψ₀ (A₀.act_over x))
      (IsHom.comp A₀.L (Hact x) Hψ₀) (IsHom.comp A₀.L Hψ₀ (Hact x)) ?_
    calc gA ≫ (A₀.act x ≫ ψ₀) = (Ab.act x ≫ gA) ≫ ψ₀ := by rw [hact x, Category.assoc]
      _ = Ab.act x ≫ (ψ ≫ gA) := by rw [Category.assoc, hψg]
      _ = (ψ ≫ Ab.act x) ≫ gA := by rw [← Category.assoc, hψact x]
      _ = gA ≫ (ψ₀ ≫ A₀.act x) := by rw [Category.assoc, hact x, ← Category.assoc, hψg, Category.assoc]
  · intro hd
    obtain ⟨h1, h2⟩ := hcomp hd
    constructor
    · refine U _ _ (comp_over hφ₀ hψ₀) (A₀.act_over _) (IsHom.comp A₀.L Hφ₀ Hψ₀) (Hact _) ?_
      calc gA ≫ (φ₀ ≫ ψ₀) = (φ ≫ gA) ≫ ψ₀ := by rw [hφg, Category.assoc]
        _ = φ ≫ ψ ≫ gA := by rw [Category.assoc, hψg]
        _ = (φ ≫ ψ) ≫ gA := by rw [Category.assoc]
        _ = gA ≫ A₀.act _ := by rw [h1, hact]
    · refine U _ _ (comp_over hψ₀ hφ₀) (A₀.act_over _) (IsHom.comp A₀.L Hψ₀ Hφ₀) (Hact _) ?_
      calc gA ≫ (ψ₀ ≫ φ₀) = (ψ ≫ gA) ≫ φ₀ := by rw [hψg, Category.assoc]
        _ = ψ ≫ φ ≫ gA := by rw [Category.assoc, hφg]
        _ = (ψ ≫ φ) ≫ gA := by rw [Category.assoc]
        _ = gA ≫ A₀.act _ := by rw [h2, hact]
