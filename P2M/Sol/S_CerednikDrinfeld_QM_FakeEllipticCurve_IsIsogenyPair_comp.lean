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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_IsIsogenyPair_comp

set_option autoImplicit false

open scoped Quaternion
open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S : Type} [CommRing S]
    (hΛℤ : ∀ m : ℤ, ((m : ℚ) : ℍ[ℚ, a, b]) ∈ Λ)
    {d₁ d₂ : ℕ} {E E' E'' : FakeEllipticCurve Λ N S}
    {f : E.A ⟶ E'.A} {f' : E'.A ⟶ E.A} {g : E'.A ⟶ E''.A} {g' : E''.A ⟶ E'.A}
    (hf : FakeEllipticCurve.IsIsogenyPair d₁ E E' f f') (hg : FakeEllipticCurve.IsIsogenyPair d₂ E' E'' g g') :
    FakeEllipticCurve.IsIsogenyPair (d₁ * d₂) E E'' (f ≫ g) (g' ≫ f')  := by
  obtain ⟨hf0, hf'0, hfhom, hf'hom, hflin, hf'lin, hfdeg⟩ := hf
  obtain ⟨hg0, hg'0, hghom, hg'hom, hglin, hg'lin, hgdeg⟩ := hg
  have hfg0 : (f ≫ g) ≫ E''.f = E.f := by rw [Category.assoc, hg0, hf0]
  have hgf0 : (g' ≫ f') ≫ E.f = E''.f := by rw [Category.assoc, hf'0, hg'0]

  have mapPt_comp : ∀ {A₁ A₂ A₃ : Scheme.{0}} {f₁ : A₁ ⟶ Spec (CommRingCat.of S)} {f₂ : A₂ ⟶ Spec (CommRingCat.of S)}
      {f₃ : A₃ ⟶ Spec (CommRingCat.of S)} (u : A₁ ⟶ A₂) (hu : u ≫ f₂ = f₁) (v : A₂ ⟶ A₃) (hv : v ≫ f₃ = f₂)
      (huv : (u ≫ v) ≫ f₃ = f₁) {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of S)} (P : SchemeHomOver t f₁),
      mapPt (u ≫ v) huv P = mapPt v hv (mapPt u hu P) := by
    intro A₁ A₂ A₃ f₁ f₂ f₃ u hu v hv huv T t P
    apply Subtype.ext
    show P.1 ≫ (u ≫ v) = (P.1 ≫ u) ≫ v
    rw [Category.assoc]
  have h1 : ((d₁ : ℚ) : ℍ[ℚ, a, b]) ∈ Λ := by exact_mod_cast hΛℤ d₁
  have h2 : ((d₂ : ℚ) : ℍ[ℚ, a, b]) ∈ Λ := by exact_mod_cast hΛℤ d₂
  refine ⟨hfg0, hgf0, fun t P Q => ?_, fun t P Q => ?_, fun x => ?_, fun x => ?_, fun hd => ?_⟩
  · rw [mapPt_comp f hf0 g hg0 hfg0, mapPt_comp f hf0 g hg0 hfg0, mapPt_comp f hf0 g hg0 hfg0, hfhom, hghom]
  · rw [mapPt_comp g' hg'0 f' hf'0 hgf0, mapPt_comp g' hg'0 f' hf'0 hgf0, mapPt_comp g' hg'0 f' hf'0 hgf0, hg'hom, hf'hom]
  · rw [← Category.assoc, hflin, Category.assoc, hglin, Category.assoc]
  · rw [← Category.assoc, hg'lin, Category.assoc, hf'lin, Category.assoc]
  · have hcomm : ((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]) = (((d₁ * d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b]) := by
      show (((d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b]) * (((d₁ : ℕ) : ℚ) : ℍ[ℚ, a, b]) = (((d₁ * d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b])
      push_cast
      exact Nat.cast_comm _ _
    have hd21 : ((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]) ∈ Λ := by
      rw [hcomm]; exact hd
    have hcomm' : ((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]) = (((d₁ * d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b]) := by
      show (((d₁ : ℕ) : ℚ) : ℍ[ℚ, a, b]) * (((d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b]) = (((d₁ * d₂ : ℕ) : ℚ) : ℍ[ℚ, a, b])
      push_cast
      rfl
    have hd12 : ((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]) ∈ Λ := by
      rw [hcomm']; exact hd
    have hmul : (⟨((d₁ * d₂ : ℕ) : ℚ), hd⟩ : ↥Λ) =
        ⟨((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]), hd21⟩ :=
      Subtype.ext hcomm.symm
    have hmul' : (⟨((d₁ * d₂ : ℕ) : ℚ), hd⟩ : ↥Λ) =
        ⟨((⟨((d₁ : ℕ) : ℚ), h1⟩ : ↥Λ) : ℍ[ℚ, a, b]) * ((⟨((d₂ : ℕ) : ℚ), h2⟩ : ↥Λ) : ℍ[ℚ, a, b]), hd12⟩ :=
      Subtype.ext hcomm'.symm
    constructor
    ·
      rw [Category.assoc, ← Category.assoc g, (hgdeg h2).1, hf'lin, ← Category.assoc, (hfdeg h1).1, hmul, E.act_mul]
    · rw [Category.assoc, ← Category.assoc f', (hfdeg h1).2, hglin, ← Category.assoc, (hgdeg h2).2, hmul', E''.act_mul]
