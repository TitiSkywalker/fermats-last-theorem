import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.ModelTheory.Graph
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuli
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isClosedImmersion_one_and_levelOne_axioms_of_isSeparated

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld.QM

universe u

theorem solution
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) [IsSeparated f]
    (L : RelativeGroupLaw S f) {ι : Type u} (act : ι → (A ⟶ A)) (act_over : ∀ i : ι, act i ≫ f = f)
    (act_hom : ∀ (i : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t f),
      pushPt (act i) (act_over i) (L.mul t P Q) = L.mul t (pushPt (act i) (act_over i) P) (pushPt (act i) (act_over i) Q)) :
    IsClosedImmersion (L.one (𝟙 (Spec (CommRingCat.of S)))).1 ∧
    (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t f),
      FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 P → FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 Q →
        FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 (L.mul t P Q) ∧
        FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 (L.inv t P)) ∧
    (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)), FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 (L.one t)) ∧
    (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t f),
      FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 P → nsmulPt L t 1 P = L.one t) ∧
    (∀ (i : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t f),
      FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 P →
        FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 (pushPt (act i) (act_over i) P)) ∧
    IsFinite ((L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f) ∧
    Flat ((L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f) ∧
    LocallyOfFinitePresentation ((L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f) ∧
    (∀ s : ↥(Spec (CommRingCat.of S)), ((L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f).finrank s = 1 ^ 2) ∧
    (∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k), ((1 : ℕ) : k) ≠ 0 →
      ∃ e : ZMod 1 × ZMod 1 ≃ {P : SchemeHomOver (geomPoint k sk) f // FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 P},
        ∀ x y : ZMod 1 × ZMod 1,
          (e (x + y) : SchemeHomOver (geomPoint k sk) f) = L.mul (geomPoint k sk) (e x) (e y)) := by

  have he : (L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f = 𝟙 (Spec (CommRingCat.of S)) :=
    (L.one (𝟙 (Spec (CommRingCat.of S)))).2

  have hnat : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)),
      t ≫ (L.one (𝟙 (Spec (CommRingCat.of S)))).1 = (L.one t).1 := by
    intro T t
    have h := L.one_natural (𝟙 (Spec (CommRingCat.of S))) t t (Category.comp_id t)
    exact congrArg Subtype.val h

  have key : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t f),
      FactorsThrough (L.one (𝟙 (Spec (CommRingCat.of S)))).1 P ↔ P = L.one t := by
    intro T t P
    constructor
    · rintro ⟨P₀, hP₀⟩
      have hP₀t : P₀ = t := by
        have h1 := congrArg (fun g => g ≫ f) hP₀
        simp only [Category.assoc, he, Category.comp_id] at h1
        rw [h1]; exact P.2
      apply Subtype.ext
      rw [← hP₀, hP₀t]
      exact hnat t
    · rintro rfl
      exact ⟨t, hnat t⟩

  have hinv_one : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)), L.inv t (L.one t) = L.one t := by
    intro T t
    rw [← L.mul_one t (L.inv t (L.one t)), L.inv_mul_cancel]
  have hpush_one : ∀ (i : ι) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)),
      pushPt (act i) (act_over i) (L.one t) = L.one t := by
    intro i T t
    have h := act_hom i t (L.one t) (L.one t)
    rw [L.one_mul] at h

    set x := pushPt (act i) (act_over i) (L.one t) with hx
    calc x = L.mul t (L.inv t x) (L.mul t x x) := by rw [← L.mul_assoc, L.inv_mul_cancel, L.one_mul]
      _ = L.mul t (L.inv t x) x := by rw [← h]
      _ = L.one t := L.inv_mul_cancel t x
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    have : IsClosedImmersion ((L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ f) := by
      rw [he]; infer_instance
    exact IsClosedImmersion.of_comp (L.one (𝟙 (Spec (CommRingCat.of S)))).1 f
  · intro T t P Q hP hQ
    rw [key] at hP hQ ⊢
    rw [key]
    subst hP hQ
    exact ⟨L.one_mul t _, hinv_one t⟩
  · intro T t
    exact (key t _).2 rfl
  · intro T t P hP
    rw [key] at hP
    subst hP
    show L.mul t (L.one t) (L.one t) = L.one t
    exact L.one_mul t _
  · intro i T t P hP
    rw [key] at hP ⊢
    subst hP
    exact hpush_one i t
  · rw [he]; infer_instance
  · rw [he]; infer_instance
  · rw [he]; infer_instance
  · intro s
    rw [he, Scheme.Hom.finrank_eq_one_of_isIso]
    simp
  · intro k _ _ sk _
    refine ⟨{ toFun := fun _ => ⟨L.one (geomPoint k sk), (key _ _).2 rfl⟩
              invFun := fun _ => 0
              left_inv := fun x => Subsingleton.elim _ _
              right_inv := fun P => ?_ }, ?_⟩
    · apply Subtype.ext
      exact ((key _ _).1 P.2).symm
    · intro x y
      simp only [Equiv.coe_fn_mk]
      exact (L.one_mul _ _).symm
