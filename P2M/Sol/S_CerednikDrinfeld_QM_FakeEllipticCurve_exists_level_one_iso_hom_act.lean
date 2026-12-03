import Definitions.Def_CerednikDrinfeld_QMModuli
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_level_one_iso_hom_act

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian IsDedekindDomain AlgebraicCurve QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion TensorProduct NumberField

universe u

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S : Type u} [CommRing S] (E : FakeEllipticCurve Λ N S) :
    ∃ (E₁ : FakeEllipticCurve Λ 1 S) (e : E.A ≅ E₁.A) (he : e.hom ≫ E₁.f = E.f),
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t E.f),
        mapPt e.hom he (E.L.mul t P Q) = E₁.L.mul t (mapPt e.hom he P) (mapPt e.hom he Q)) ∧
      (∀ x : ↥Λ, E.act x ≫ e.hom = e.hom ≫ E₁.act x) := by
  classical

  have one_nat : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)),
      (E.L.one t).1 = t ≫ (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 := by
    intro T t
    have := E.L.one_natural (𝟙 _) t t (Category.comp_id t)
    exact (congrArg Subtype.val this).symm
  have hpts : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t E.f),
      FactorsThrough (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 P ↔ P = E.L.one t := by
    intro T t P
    constructor
    · rintro ⟨c, hc⟩
      have hct : c = t := by
        rw [← Category.comp_id c, ← (E.L.one (𝟙 (Spec (CommRingCat.of S)))).2, ← Category.assoc, hc]; exact P.2
      apply Subtype.ext; rw [one_nat, ← hc, hct]
    · intro h; subst h; exact ⟨t, (one_nat t).symm⟩
  haveI : IsProper E.f := E.bundle.proper
  haveI : IsClosedImmersion ((E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ E.f) := by
    rw [(E.L.one (𝟙 (Spec (CommRingCat.of S)))).2]; infer_instance
  have hcl : IsClosedImmersion (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 := IsClosedImmersion.of_comp _ E.f
  have hcomp : (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 ≫ E.f = 𝟙 _ := (E.L.one (𝟙 (Spec (CommRingCat.of S)))).2
  refine ⟨
    { A := E.A
      f := E.f
      L := E.L
      comm := E.comm
      bundle := E.bundle
      dim_fibre := E.dim_fibre
      act := E.act
      act_over := E.act_over
      act_hom := E.act_hom
      act_one := E.act_one
      act_mul := E.act_mul
      act_add := E.act_add
      act_trace := E.act_trace
      C := Spec (CommRingCat.of S)
      lev := (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1
      lev_closed := hcl
      lev_sub := by
        intro T t P Q hP hQ
        rw [hpts] at hP hQ ⊢; rw [hpts]; subst hP hQ
        exact ⟨E.L.one_mul t _, by
          letI := E.L.pointGroup t
          exact inv_one⟩
      lev_one := fun t => (hpts t _).2 rfl
      lev_torsion := by
        intro T t P hP
        rw [hpts] at hP; subst hP
        show E.L.mul t (E.L.one t) (E.L.one t) = E.L.one t
        exact E.L.one_mul t _
      lev_stable := by
        intro x T t P hP
        rw [hpts] at hP ⊢; subst hP
        have h := E.act_hom x t (E.L.one t) (E.L.one t)
        rw [E.L.one_mul] at h
        letI := E.L.pointGroup t
        have := congrArg (fun z => E.L.mul t (E.L.inv t (pushPt (E.act x) (E.act_over x) (E.L.one t))) z) h
        rw [← E.L.mul_assoc, E.L.inv_mul_cancel, E.L.one_mul] at this
        exact this.symm
      lev_finite := by rw [hcomp]; infer_instance
      lev_flat := by rw [hcomp]; infer_instance
      lev_finitePresentation := by rw [hcomp]; infer_instance
      lev_rank := by
        intro s
        rw [hcomp, Scheme.Hom.finrank_eq_one_of_isIso]; simp
      lev_fibre := by
        intro k _ _ sk _
        haveI : Unique {P : SchemeHomOver (geomPoint k sk) E.f // FactorsThrough (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 P} :=
          { default := ⟨E.L.one _, (hpts _ _).2 rfl⟩
            uniq := fun P => Subtype.ext ((hpts _ _).1 P.2) }
        haveI : Unique (ZMod 1 × ZMod 1) :=
          { default := (0, 0)
            uniq := fun z => Prod.ext (Subsingleton.elim (α := Fin 1) _ _) (Subsingleton.elim (α := Fin 1) _ _) }
        refine ⟨Equiv.ofUnique _ _, fun x y => ?_⟩
        have h1 : ∀ z : ZMod 1 × ZMod 1, ((Equiv.ofUnique (ZMod 1 × ZMod 1) {P : SchemeHomOver (geomPoint k sk) E.f //
            FactorsThrough (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 P} z).1 : SchemeHomOver (geomPoint k sk) E.f) = E.L.one _ :=
          fun z => (hpts _ _).1 (Equiv.ofUnique (ZMod 1 × ZMod 1) {P : SchemeHomOver (geomPoint k sk) E.f //
            FactorsThrough (E.L.one (𝟙 (Spec (CommRingCat.of S)))).1 P} z).2
        rw [h1, h1, h1, E.L.one_mul] }, Iso.refl _, Category.id_comp _, ?_, ?_⟩
  · intro T t P Q
    have hid : ∀ R : SchemeHomOver t E.f, mapPt (Iso.refl E.A).hom (Category.id_comp E.f) R = R := by
      intro R; apply Subtype.ext; simp [mapPt]
    rw [hid, hid, hid]
  · intro x; simp
