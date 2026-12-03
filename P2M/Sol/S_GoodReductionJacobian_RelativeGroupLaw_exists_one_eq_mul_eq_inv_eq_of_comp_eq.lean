import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_one_eq_mul_eq_inv_eq_of_comp_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of R))
    (e : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f)
    (m : pullback f f ⟶ A) (hm : m ≫ f = pullback.fst f f ≫ f)
    (h_one_mul : pullback.lift (f ≫ e.1) (𝟙 A) (by rw [Category.assoc, e.2, Category.comp_id, Category.id_comp]) ≫ m = 𝟙 A)
    (h_mul_one : pullback.lift (𝟙 A) (f ≫ e.1) (by rw [Category.assoc, e.2, Category.comp_id, Category.id_comp]) ≫ m = 𝟙 A)
    (h_assoc : pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ m) (pullback.snd (pullback.fst f f ≫ f) f)
          (by rw [Category.assoc, hm]; exact pullback.condition) ≫ m =
        pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ pullback.fst f f)
          (pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ pullback.snd f f) (pullback.snd (pullback.fst f f ≫ f) f)
              (by rw [Category.assoc, ← pullback.condition (f := f) (g := f)]; exact pullback.condition) ≫ m)
          (by rw [Category.assoc, Category.assoc, hm, pullback.lift_fst_assoc, Category.assoc,
                ← pullback.condition (f := f) (g := f)]) ≫ m)
    (i : A ⟶ A) (hi : i ≫ f = f)
    (h_inv_mul : pullback.lift i (𝟙 A) (by rw [hi, Category.id_comp]) ≫ m = f ≫ e.1) :
    ∃ L : RelativeGroupLaw R f, L.one (𝟙 _) = e ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f),
        (L.mul t x y).1 = pullback.lift x.1 y.1 (x.2.trans y.2.symm) ≫ m) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f), (L.inv t x).1 = x.1 ≫ i) ∧
      (∀ L' : RelativeGroupLaw R f, L'.one (𝟙 _) = e →
        (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f),
          (L'.mul t x y).1 = pullback.lift x.1 y.1 (x.2.trans y.2.symm) ≫ m) →
        ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f),
          L'.one t = L.one t ∧ L'.inv t x = L.inv t x ∧ ∀ y, L'.mul t x y = L.mul t x y) := by
  classical

  let pair : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (x y : SchemeHomOver t f), T ⟶ pullback f f :=
    fun x y => pullback.lift x.1 y.1 (x.2.trans y.2.symm)
  have pair_fst : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (x y : SchemeHomOver t f), pair x y ≫ pullback.fst f f = x.1 :=
    fun x y => pullback.lift_fst _ _ _
  have pair_snd : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (x y : SchemeHomOver t f), pair x y ≫ pullback.snd f f = y.1 :=
    fun x y => pullback.lift_snd _ _ _
  let μ : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)), SchemeHomOver t f → SchemeHomOver t f → SchemeHomOver t f :=
    fun t x y => ⟨pair x y ≫ m, by rw [Category.assoc, hm, ← Category.assoc, pair_fst, x.2]⟩
  let η : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)), SchemeHomOver t f :=
    fun t => ⟨t ≫ e.1, by rw [Category.assoc, e.2, Category.comp_id]⟩
  let ν : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)), SchemeHomOver t f → SchemeHomOver t f :=
    fun t x => ⟨x.1 ≫ i, by rw [Category.assoc, hi, x.2]⟩
  have hμ : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f), (μ t x y).1 = pair x y ≫ m := fun t x y => rfl

  have hone_mul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f), μ t (η t) x = x := by
    intro T t x
    apply Subtype.ext
    show pair (η t) x ≫ m = x.1
    have : pair (η t) x = x.1 ≫ pullback.lift (f ≫ e.1) (𝟙 A) (by rw [Category.assoc, e.2, Category.comp_id, Category.id_comp]) := by
      apply pullback.hom_ext
      · rw [pair_fst, Category.assoc, pullback.lift_fst, ← Category.assoc, x.2]
      · rw [pair_snd, Category.assoc, pullback.lift_snd, Category.comp_id]
    rw [this, Category.assoc, h_one_mul, Category.comp_id]
  have hmul_one : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f), μ t x (η t) = x := by
    intro T t x
    apply Subtype.ext
    show pair x (η t) ≫ m = x.1
    have : pair x (η t) = x.1 ≫ pullback.lift (𝟙 A) (f ≫ e.1) (by rw [Category.assoc, e.2, Category.comp_id, Category.id_comp]) := by
      apply pullback.hom_ext
      · rw [pair_fst, Category.assoc, pullback.lift_fst, Category.comp_id]
      · rw [pair_snd, Category.assoc, pullback.lift_snd, ← Category.assoc, x.2]
    rw [this, Category.assoc, h_mul_one, Category.comp_id]

  have hassoc : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y z : SchemeHomOver t f),
      μ t (μ t x y) z = μ t x (μ t y z) := by
    intro T t x y z
    apply Subtype.ext
    show pair (μ t x y) z ≫ m = pair x (μ t y z) ≫ m
    let τ : T ⟶ pullback (pullback.fst f f ≫ f) f :=
      pullback.lift (pair x y) z.1 (by rw [← Category.assoc, pair_fst, x.2, z.2])
    have hτ := congrArg (fun φ => τ ≫ φ) h_assoc
    have hL : τ ≫ pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ m) (pullback.snd (pullback.fst f f ≫ f) f)
        (by rw [Category.assoc, hm]; exact pullback.condition) = pair (μ t x y) z := by
      apply pullback.hom_ext
      · rw [Category.assoc, pullback.lift_fst, pair_fst, hμ, ← Category.assoc, pullback.lift_fst]
      · rw [Category.assoc, pullback.lift_snd, pair_snd, pullback.lift_snd]
    have hR : τ ≫ pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ pullback.fst f f)
          (pullback.lift (pullback.fst (pullback.fst f f ≫ f) f ≫ pullback.snd f f) (pullback.snd (pullback.fst f f ≫ f) f)
              (by rw [Category.assoc, ← pullback.condition (f := f) (g := f)]; exact pullback.condition) ≫ m)
          (by rw [Category.assoc, Category.assoc, hm, pullback.lift_fst_assoc, Category.assoc,
                ← pullback.condition (f := f) (g := f)]) = pair x (μ t y z) := by
      apply pullback.hom_ext
      · rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst, pair_fst, pair_fst]
      · rw [Category.assoc, pullback.lift_snd, pair_snd, hμ, ← Category.assoc]
        congr 1
        apply pullback.hom_ext
        · rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst, pair_snd, pair_fst]
        · rw [Category.assoc, pullback.lift_snd, pullback.lift_snd, pair_snd]
    rw [← Category.assoc, hL, ← Category.assoc, hR] at hτ
    exact hτ

  have hinv_mul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f), μ t (ν t x) x = η t := by
    intro T t x
    apply Subtype.ext
    show pair (ν t x) x ≫ m = t ≫ e.1
    have : pair (ν t x) x = x.1 ≫ pullback.lift i (𝟙 A) (by rw [hi, Category.id_comp]) := by
      apply pullback.hom_ext
      · rw [pair_fst, Category.assoc, pullback.lift_fst]
      · rw [pair_snd, Category.assoc, pullback.lift_snd, Category.comp_id]
    rw [this, Category.assoc, h_inv_mul, ← Category.assoc, x.2]

  have hnat : ∀ {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (t' : T' ⟶ Spec (CommRingCat.of R)) (ψ : T' ⟶ T) (hψ : ψ ≫ t = t')
      (x y : SchemeHomOver t f), schemeHomOverComp ψ hψ (μ t x y) = μ t' (schemeHomOverComp ψ hψ x) (schemeHomOverComp ψ hψ y) := by
    intro T T' t t' ψ hψ x y
    apply Subtype.ext
    show ψ ≫ pair x y ≫ m = pair (schemeHomOverComp ψ hψ x) (schemeHomOverComp ψ hψ y) ≫ m
    rw [← Category.assoc]
    congr 1
    apply pullback.hom_ext
    · rw [Category.assoc, pair_fst, pair_fst, schemeHomOverComp_coe]
    · rw [Category.assoc, pair_snd, pair_snd, schemeHomOverComp_coe]
  let L : RelativeGroupLaw R f :=
    { mul := μ, one := η, inv := ν, mul_assoc := hassoc, one_mul := hone_mul, mul_one := hmul_one,
      inv_mul_cancel := hinv_mul, mul_natural := hnat }
  refine ⟨L, ?_, fun t x y => rfl, fun t x => rfl, ?_⟩
  · exact Subtype.ext (Category.id_comp _)
  · intro L' hone' hmul' T t x

    have h1 : L'.one t = L.one t := by
      have h := L'.one_natural (𝟙 _) t t (Category.comp_id t)
      have h' := L.one_natural (𝟙 _) t t (Category.comp_id t)
      rw [hone'] at h
      rw [← h, ← h']
      rfl

    have h3 : ∀ y z : SchemeHomOver t f, L'.mul t y z = L.mul t y z := fun y z => Subtype.ext ((hmul' t y z).trans rfl)
    refine ⟨h1, ?_, h3 x⟩
    calc L'.inv t x = L'.mul t (L'.inv t x) (L'.one t) := (L'.mul_one t _).symm
      _ = L'.mul t (L'.inv t x) (L.mul t x (L.inv t x)) := by rw [h1, ← L.mul_inv_cancel t x]
      _ = L'.mul t (L'.inv t x) (L'.mul t x (L.inv t x)) := by simp only [h3]
      _ = L'.mul t (L'.mul t (L'.inv t x) x) (L.inv t x) := by rw [L'.mul_assoc]
      _ = L.inv t x := by rw [L'.inv_mul_cancel, L'.one_mul]
