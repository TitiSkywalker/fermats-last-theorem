import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_locallyQuasiFinite_of_locallyQuasiFinite_kernel

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

set_option maxHeartbeats 800000

theorem solution
    {R : Type u} [CommRing R]
    {B : Scheme.{u}} {g : B ⟶ Spec (CommRingCat.of R)}
    {J : Scheme.{u}} {f : J ⟶ Spec (CommRingCat.of R)}
    (LB : RelativeGroupLaw R g) (L : RelativeGroupLaw R f) (u : SchemeHomOver g f)
    (hu : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp (LB.mul t x y) u =
        L.mul t (NeronModelInfra.schemeHomOverComp x u) (NeronModelInfra.schemeHomOverComp y u))
    [LocallyOfFiniteType g]
    [LocallyQuasiFinite (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)]
    [QuasiCompact (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)] :
    LocallyQuasiFinite u.1 := by

  have he : (L.one (𝟙 (Spec (CommRingCat.of R)))).1 ≫ f = 𝟙 _ := (L.one (𝟙 _)).2

  have hfin : ∀ b : B, ((pullback.fst g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)) ⁻¹'
      {b}).Finite := fun b => Scheme.Hom.finite_preimage_singleton _ b

  have hcondP := pullback.condition (f := g) (g := pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)
  have hcondK := pullback.condition (f := u.1) (g := (L.one (𝟙 (Spec (CommRingCat.of R)))).1)
  let tP := pullback.fst g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ≫ g
  let x₁ : SchemeHomOver tP g := ⟨pullback.fst _ _, rfl⟩
  have hx₂ : (pullback.snd g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ≫
      pullback.fst u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ≫ g = tP := by
    calc _ = pullback.snd g (pullback.snd u.1 (L.one (𝟙 _)).1) ≫
          (pullback.fst u.1 (L.one (𝟙 _)).1 ≫ u.1) ≫ f := by simp only [Category.assoc, u.2]
      _ = pullback.snd g (pullback.snd u.1 (L.one (𝟙 _)).1) ≫ pullback.snd u.1 (L.one (𝟙 _)).1 := by
          rw [hcondK, Category.assoc, he, Category.comp_id]
      _ = tP := hcondP.symm
  let x₂ : SchemeHomOver tP g := ⟨_, hx₂⟩
  have hx₂u : NeronModelInfra.schemeHomOverComp x₂ u = L.one tP := by
    rw [← L.one_natural (𝟙 _) tP (pullback.snd g (pullback.snd u.1 (L.one (𝟙 _)).1) ≫
      pullback.snd u.1 (L.one (𝟙 _)).1) (by rw [Category.comp_id]; exact hcondP.symm)]
    apply Subtype.ext
    show (pullback.snd g _ ≫ pullback.fst u.1 _) ≫ u.1 = (pullback.snd g _ ≫ pullback.snd u.1 _) ≫ _
    rw [Category.assoc, hcondK, Category.assoc]
  have hm : (LB.mul tP x₁ x₂).1 ≫ u.1 = pullback.fst g _ ≫ u.1 := by
    have := hu tP x₁ x₂
    rw [hx₂u, L.mul_one] at this
    exact congrArg Subtype.val this
  let σ : pullback g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) ⟶ pullback u.1 u.1 :=
    pullback.lift (pullback.fst _ _) (LB.mul tP x₁ x₂).1 hm.symm
  have hσ₁ : σ ≫ pullback.fst u.1 u.1 = pullback.fst _ _ := pullback.lift_fst _ _ _
  have hσ₂ : σ ≫ pullback.snd u.1 u.1 = (LB.mul tP x₁ x₂).1 := pullback.lift_snd _ _ _

  have hcondQ := pullback.condition (f := u.1) (g := u.1)
  let tQ := pullback.fst u.1 u.1 ≫ g
  let y₁ : SchemeHomOver tQ g := ⟨pullback.fst u.1 u.1, rfl⟩
  have hy₂ : pullback.snd u.1 u.1 ≫ g = tQ := by
    show _ ≫ g = pullback.fst u.1 u.1 ≫ g
    calc pullback.snd u.1 u.1 ≫ g = pullback.snd u.1 u.1 ≫ u.1 ≫ f := by rw [u.2]
      _ = pullback.fst u.1 u.1 ≫ u.1 ≫ f := by rw [← Category.assoc, ← hcondQ, Category.assoc]
      _ = _ := by rw [u.2]
  let y₂ : SchemeHomOver tQ g := ⟨pullback.snd u.1 u.1, hy₂⟩
  let d : SchemeHomOver tQ g := LB.mul tQ (LB.inv tQ y₁) y₂
  have hd : NeronModelInfra.schemeHomOverComp d u = L.one tQ := by
    letI := LB.pointGroup tQ
    letI := L.pointGroup tQ
    let φ : SchemeHomOver tQ g →* SchemeHomOver tQ f :=
      MonoidHom.mk' (fun x => NeronModelInfra.schemeHomOverComp x u) (hu tQ)
    have hy : φ y₂ = φ y₁ := by
      apply Subtype.ext
      show pullback.snd u.1 u.1 ≫ u.1 = pullback.fst u.1 u.1 ≫ u.1
      exact hcondQ.symm
    show φ (y₁⁻¹ * y₂) = 1
    rw [map_mul, map_inv, hy, _root_.inv_mul_cancel]
  have hone : (L.one tQ).1 = tQ ≫ (L.one (𝟙 (Spec (CommRingCat.of R)))).1 := by
    rw [← L.one_natural (𝟙 _) tQ tQ (Category.comp_id _)]
    rfl
  let k : pullback u.1 u.1 ⟶ pullback u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1 :=
    pullback.lift d.1 tQ (by rw [← hone, ← hd]; rfl)
  have hk₁ : k ≫ pullback.fst _ _ = d.1 := pullback.lift_fst _ _ _
  have hk₂ : k ≫ pullback.snd _ _ = tQ := pullback.lift_snd _ _ _
  let τ : pullback u.1 u.1 ⟶ pullback g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1) :=
    pullback.lift (pullback.fst u.1 u.1) k (by rw [hk₂])
  have hτ₁ : τ ≫ pullback.fst _ _ = pullback.fst u.1 u.1 := pullback.lift_fst _ _ _
  have hτ₂ : τ ≫ pullback.snd _ _ = k := pullback.lift_snd _ _ _
  have hτt : τ ≫ tP = tQ := by
    show τ ≫ pullback.fst _ _ ≫ g = pullback.fst u.1 u.1 ≫ g
    rw [← Category.assoc, hτ₁]
  have hτσ : τ ≫ σ = 𝟙 _ := by
    apply pullback.hom_ext
    · rw [Category.assoc, hσ₁, hτ₁, Category.id_comp]
    · rw [Category.assoc, hσ₂, Category.id_comp]
      have hnat := LB.mul_natural tP tQ τ hτt x₁ x₂
      have e₁ : GoodReductionJacobian.schemeHomOverComp τ hτt x₁ = y₁ := Subtype.ext hτ₁
      have e₂ : GoodReductionJacobian.schemeHomOverComp τ hτt x₂ = d := by
        apply Subtype.ext
        show τ ≫ pullback.snd g _ ≫ pullback.fst u.1 _ = d.1
        rw [← Category.assoc, hτ₂, hk₁]
      rw [e₁, e₂] at hnat
      have hgrp : LB.mul tQ y₁ d = y₂ := by
        letI := LB.pointGroup tQ
        show y₁ * (y₁⁻¹ * y₂) = y₂
        exact mul_inv_cancel_left y₁ y₂
      rw [hgrp] at hnat
      exact congrArg Subtype.val hnat
  have hσsurj : Function.Surjective σ := fun z =>
    ⟨τ z, by rw [← Scheme.Hom.comp_apply, hτσ]; rfl⟩

  haveI : LocallyOfFiniteType u.1 := by
    have : LocallyOfFiniteType (u.1 ≫ f) := by rw [u.2]; infer_instance
    exact locallyOfFiniteType_of_comp u.1 f
  refine LocallyQuasiFinite.of_finite_preimage_singleton u.1 fun y => ?_
  by_cases hy : (u.1 ⁻¹' {y} : Set B).Nonempty
  · obtain ⟨b₀, hb₀ : u.1 b₀ = y⟩ := hy
    refine (((hfin b₀).image σ).image (pullback.snd u.1 u.1)).subset fun b (hb : u.1 b = y) => ?_
    obtain ⟨z, hz₁, hz₂⟩ := Scheme.Pullback.exists_preimage_pullback b₀ b (hb₀.trans hb.symm)
    refine ⟨z, ⟨τ z, ?_, ?_⟩, hz₂⟩
    · show (pullback.fst g (pullback.snd u.1 (L.one (𝟙 (Spec (CommRingCat.of R)))).1)) (τ z) = b₀
      rw [← Scheme.Hom.comp_apply, hτ₁, hz₁]
    · rw [← Scheme.Hom.comp_apply, hτσ]; rfl
  · rw [Set.not_nonempty_iff_eq_empty.mp hy]
    exact Set.finite_empty
