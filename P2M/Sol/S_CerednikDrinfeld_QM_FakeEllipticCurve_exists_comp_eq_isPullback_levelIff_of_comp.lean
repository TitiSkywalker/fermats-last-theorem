import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Definitions.Def_JacJ1Iface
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_comp_eq_isPullback_levelIff_of_comp

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra

namespace CancelBAux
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

end CancelBAux

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    {S₁ S₂ S₃ : Type} [CommRing S₁] [CommRing S₂] [CommRing S₃] (σ : S₁ →+* S₂) (τ : S₂ →+* S₃)
    (E₁ : FakeEllipticCurve Λ N S₁) (E₂ : FakeEllipticCurve Λ N S₂) (E₃ : FakeEllipticCurve Λ N S₃)
    (g : E₂.A ⟶ E₁.A) (hg : CategoryTheory.IsPullback g E₂.f E₁.f (Spec.map (CommRingCat.ofHom σ)))
    (h₁₂ :
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P Q : SchemeHomOver t' E₂.f),
        (E₂.L.mul t' P Q).1 ≫ g =
          (E₁.L.mul (t' ≫ Spec.map (CommRingCat.ofHom σ))
            ⟨P.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, Q.2]⟩).1) ∧
      (∀ x : ↥Λ, E₂.act x ≫ g = g ≫ E₁.act x) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P : SchemeHomOver t' E₂.f),
        FactorsThrough E₂.lev P → ∃ P₀ : T ⟶ E₁.C, P₀ ≫ E₁.lev = P.1 ≫ g) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₂)) (P : SchemeHomOver t' E₂.f),
        (∃ P₀ : T ⟶ E₁.C, P₀ ≫ E₁.lev = P.1 ≫ g) → FactorsThrough E₂.lev P))
    (g' : E₃.A ⟶ E₁.A) (hg' : CategoryTheory.IsPullback g' E₃.f E₁.f (Spec.map (CommRingCat.ofHom (τ.comp σ))))
    (h₁₃ :
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P Q : SchemeHomOver t' E₃.f),
        (E₃.L.mul t' P Q).1 ≫ g' =
          (E₁.L.mul (t' ≫ Spec.map (CommRingCat.ofHom (τ.comp σ)))
            ⟨P.1 ≫ g', by rw [Category.assoc, hg'.w, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ g', by rw [Category.assoc, hg'.w, ← Category.assoc, Q.2]⟩).1) ∧
      (∀ x : ↥Λ, E₃.act x ≫ g' = g' ≫ E₁.act x) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P : SchemeHomOver t' E₃.f),
        FactorsThrough E₃.lev P → ∃ P₀ : T ⟶ E₁.C, P₀ ≫ E₁.lev = P.1 ≫ g') ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P : SchemeHomOver t' E₃.f),
        (∃ P₀ : T ⟶ E₁.C, P₀ ≫ E₁.lev = P.1 ≫ g') → FactorsThrough E₃.lev P)) :
    ∃ (h : E₃.A ⟶ E₂.A) (_ : h ≫ g = g') (hh : CategoryTheory.IsPullback h E₃.f E₂.f (Spec.map (CommRingCat.ofHom τ))),
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P Q : SchemeHomOver t' E₃.f),
        (E₃.L.mul t' P Q).1 ≫ h =
          (E₂.L.mul (t' ≫ Spec.map (CommRingCat.ofHom τ))
            ⟨P.1 ≫ h, by rw [Category.assoc, hh.w, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ h, by rw [Category.assoc, hh.w, ← Category.assoc, Q.2]⟩).1) ∧
      (∀ x : ↥Λ, E₃.act x ≫ h = h ≫ E₂.act x) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P : SchemeHomOver t' E₃.f),
        FactorsThrough E₃.lev P → ∃ P₀ : T ⟶ E₂.C, P₀ ≫ E₂.lev = P.1 ≫ h) ∧
      (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S₃)) (P : SchemeHomOver t' E₃.f),
        (∃ P₀ : T ⟶ E₂.C, P₀ ≫ E₂.lev = P.1 ≫ h) → FactorsThrough E₃.lev P) := by
  obtain ⟨hmul, hact, hlev, hlev'⟩ := h₁₂
  obtain ⟨hmul₁₃, hact₁₃, hlev₁₃, hlev₁₃'⟩ := h₁₃
  have hSpec : Spec.map (CommRingCat.ofHom (τ.comp σ)) =
      Spec.map (CommRingCat.ofHom τ) ≫ Spec.map (CommRingCat.ofHom σ) := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
  have hw : g' ≫ E₁.f = (E₃.f ≫ Spec.map (CommRingCat.ofHom τ)) ≫ Spec.map (CommRingCat.ofHom σ) := by
    rw [hg'.w, hSpec, Category.assoc]
  let h : E₃.A ⟶ E₂.A := hg.lift g' (E₃.f ≫ Spec.map (CommRingCat.ofHom τ)) hw
  have hh₁ : h ≫ g = g' := hg.lift_fst _ _ _
  have hh₂ : h ≫ E₂.f = E₃.f ≫ Spec.map (CommRingCat.ofHom τ) := hg.lift_snd _ _ _
  have hcart : CategoryTheory.IsPullback h E₃.f E₂.f (Spec.map (CommRingCat.ofHom τ)) := by
    refine IsPullback.of_right ?_ hh₂ hg
    rw [hh₁, ← hSpec]
    exact hg'
  refine ⟨h, hh₁, hcart, ?_, ?_, ?_, ?_⟩
  ·
    intro T t' P Q
    apply hg.hom_ext
    · rw [Category.assoc, hh₁, hmul₁₃ t' P Q, hmul]
      refine CancelBAux.mul_val_congr E₁.L (by rw [hSpec, Category.assoc]) _ _ _ _ ?_ ?_
      · show P.1 ≫ g' = (P.1 ≫ h) ≫ g
        rw [Category.assoc, hh₁]
      · show Q.1 ≫ g' = (Q.1 ≫ h) ≫ g
        rw [Category.assoc, hh₁]
    · calc ((E₃.L.mul t' P Q).1 ≫ h) ≫ E₂.f = (E₃.L.mul t' P Q).1 ≫ (h ≫ E₂.f) := Category.assoc _ _ _
        _ = (E₃.L.mul t' P Q).1 ≫ (E₃.f ≫ Spec.map (CommRingCat.ofHom τ)) := congrArg _ hh₂
        _ = t' ≫ Spec.map (CommRingCat.ofHom τ) := by rw [← Category.assoc, (E₃.L.mul t' P Q).2]
        _ = _ := ((E₂.L.mul (t' ≫ Spec.map (CommRingCat.ofHom τ)) _ _).2).symm
  ·
    intro x
    apply hg.hom_ext
    · rw [Category.assoc, hh₁, hact₁₃, Category.assoc, hact, ← Category.assoc, hh₁]
    · rw [Category.assoc, hh₂, ← Category.assoc, E₃.act_over, Category.assoc, E₂.act_over, hh₂]
  ·
    intro T t' P hP
    obtain ⟨P₁, hP₁⟩ := hlev₁₃ t' P hP
    have hP' : FactorsThrough E₂.lev
        (⟨P.1 ≫ h, by rw [Category.assoc, hcart.w, ← Category.assoc, P.2]⟩ :
          SchemeHomOver (t' ≫ Spec.map (CommRingCat.ofHom τ)) E₂.f) :=
      hlev' (t' ≫ Spec.map (CommRingCat.ofHom τ)) _ ⟨P₁, by rw [hP₁, Category.assoc, hh₁]⟩
    exact hP'
  ·
    intro T t' P hP
    obtain ⟨P₀, hP₀⟩ := hP
    have hF : FactorsThrough E₂.lev
        (⟨P.1 ≫ h, by rw [Category.assoc, hcart.w, ← Category.assoc, P.2]⟩ :
          SchemeHomOver (t' ≫ Spec.map (CommRingCat.ofHom τ)) E₂.f) := ⟨P₀, hP₀⟩
    obtain ⟨P₁, hP₁⟩ := hlev (t' ≫ Spec.map (CommRingCat.ofHom τ)) _ hF
    refine hlev₁₃' t' P ⟨P₁, ?_⟩
    rw [hP₁]
    show (P.1 ≫ h) ≫ g = P.1 ≫ g'
    rw [Category.assoc, hh₁]
