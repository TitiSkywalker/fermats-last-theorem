import Mathlib
import Definitions.Def_CerednikDrinfeld_QMFineModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_WithFullLevel_isPullback_of_isPullback_comp_of_levelIff

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra

namespace CancelAux
open GoodReductionJacobian

theorem mul_val_congr {R : Type} [CommRing R] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) {T : Scheme.{0}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of R)} (e : t₁ = t₂)
    (P₁ Q₁ : SchemeHomOver t₁ f) (P₂ Q₂ : SchemeHomOver t₂ f) (hP : P₁.1 = P₂.1) (hQ : Q₁.1 = Q₂.1) :
    (L.mul t₁ P₁ Q₁).1 = (L.mul t₂ P₂ Q₂).1 := by
  subst e
  have h1 : P₁ = P₂ := Subtype.ext hP
  have h2 : Q₁ = Q₂ := Subtype.ext hQ
  subst h1 h2
  rfl

end CancelAux

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N m : ℕ}
    {S₁ S₂ S₃ : Type} [CommRing S₁] [CommRing S₂] [CommRing S₃] (σ : S₁ →+* S₂) (τ : S₂ →+* S₃)
    (u₁ : FakeEllipticCurve.WithFullLevel Λ N m S₁) (u₂ : FakeEllipticCurve.WithFullLevel Λ N m S₂)
    (u₃ : FakeEllipticCurve.WithFullLevel Λ N m S₃)
    (g : u₂.1.A ⟶ u₁.1.A) (hg : CategoryTheory.IsPullback g u₂.1.f u₁.1.f (Spec.map (CommRingCat.ofHom σ)))
    (h₁₂ :
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P Q : SchemeHomOver t' u₂.1.f),
        (u₂.1.L.mul t' P Q).1 ≫ g =
          (u₁.1.L.mul (t' ≫ Spec.map (CommRingCat.ofHom σ))
            ⟨P.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, Q.2]⟩).1) ∧
      (∀ x : ↥Λ, u₂.1.act x ≫ g = g ≫ u₁.1.act x) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P : SchemeHomOver t' u₂.1.f),
        FactorsThrough u₂.1.lev P → ∃ P₀ : T ⟶ u₁.1.C, P₀ ≫ u₁.1.lev = P.1 ≫ g) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P : SchemeHomOver t' u₂.1.f),
        (∃ P₀ : T ⟶ u₁.1.C, P₀ ≫ u₁.1.lev = P.1 ≫ g) → FactorsThrough u₂.1.lev P) ∧
      (u₂.2.P).1 ≫ g = Spec.map (CommRingCat.ofHom σ) ≫ (u₁.2.P).1)
    (h₁₃ : FakeEllipticCurve.WithFullLevel.IsPullback (τ.comp σ) u₁ u₃) :
    FakeEllipticCurve.WithFullLevel.IsPullback τ u₂ u₃ := by
  obtain ⟨hmul, hact, hlev, hlev', hsec⟩ := h₁₂
  obtain ⟨g₁₃, hg₁₃, hmul₁₃, hact₁₃, hlev₁₃, hsec₁₃⟩ := h₁₃

  have hSpec : Spec.map (CommRingCat.ofHom (τ.comp σ)) =
      Spec.map (CommRingCat.ofHom τ) ≫ Spec.map (CommRingCat.ofHom σ) := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]

  have hw : g₁₃ ≫ u₁.1.f = (u₃.1.f ≫ Spec.map (CommRingCat.ofHom τ)) ≫ Spec.map (CommRingCat.ofHom σ) := by
    rw [hg₁₃.w, hSpec, Category.assoc]
  let h : u₃.1.A ⟶ u₂.1.A := hg.lift g₁₃ (u₃.1.f ≫ Spec.map (CommRingCat.ofHom τ)) hw
  have hh₁ : h ≫ g = g₁₃ := hg.lift_fst _ _ _
  have hh₂ : h ≫ u₂.1.f = u₃.1.f ≫ Spec.map (CommRingCat.ofHom τ) := hg.lift_snd _ _ _

  have hcart : CategoryTheory.IsPullback h u₃.1.f u₂.1.f (Spec.map (CommRingCat.ofHom τ)) := by
    refine IsPullback.of_right ?_ hh₂ hg
    rw [hh₁, ← hSpec]
    exact hg₁₃
  refine ⟨h, hcart, ?_, ?_, ?_, ?_⟩
  ·
    intro T t' P Q
    apply hg.hom_ext
    · rw [Category.assoc, hh₁, hmul₁₃ t' P Q, hmul]
      refine CancelAux.mul_val_congr u₁.1.L (by rw [hSpec, Category.assoc]) _ _ _ _ ?_ ?_
      · show P.1 ≫ g₁₃ = (P.1 ≫ h) ≫ g
        rw [Category.assoc, hh₁]
      · show Q.1 ≫ g₁₃ = (Q.1 ≫ h) ≫ g
        rw [Category.assoc, hh₁]
    · rw [Category.assoc, hh₂, ← Category.assoc, (u₃.1.L.mul t' P Q).2]
      exact ((u₂.1.L.mul (t' ≫ Spec.map (CommRingCat.ofHom τ)) _ _).2).symm
  ·
    intro x
    apply hg.hom_ext
    · rw [Category.assoc, hh₁, hact₁₃, Category.assoc, hact, ← Category.assoc, hh₁]
    · rw [Category.assoc, hh₂, ← Category.assoc, u₃.1.act_over, Category.assoc, u₂.1.act_over, hh₂]
  ·
    intro T t' P hP
    obtain ⟨P₁, hP₁⟩ := hlev₁₃ t' P hP
    have hP' : FactorsThrough u₂.1.lev
        (⟨P.1 ≫ h, by rw [Category.assoc, hcart.w, ← Category.assoc, P.2]⟩ :
          SchemeHomOver (t' ≫ Spec.map (CommRingCat.ofHom τ)) u₂.1.f) :=
      hlev' (t' ≫ Spec.map (CommRingCat.ofHom τ)) _ ⟨P₁, by rw [hP₁, Category.assoc, hh₁]⟩
    exact hP'
  ·
    apply hg.hom_ext
    · rw [Category.assoc, hh₁, hsec₁₃, Category.assoc, hsec, ← Category.assoc, hSpec]
    · rw [Category.assoc, hh₂, ← Category.assoc, u₃.2.P.2, Category.id_comp, Category.assoc, u₂.2.P.2,
        Category.comp_id]
