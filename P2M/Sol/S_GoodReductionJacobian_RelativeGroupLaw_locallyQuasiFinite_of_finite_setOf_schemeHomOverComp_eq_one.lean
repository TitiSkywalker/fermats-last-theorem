import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quandle
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Countable
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_locallyQuasiFinite_of_finite_setOf_schemeHomOverComp_eq_one

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

namespace P2mKernelQuasiFinite

section Hom

variable {R : Type u} [CommRing R] {G H : Scheme.{u}}
  {gG : G ⟶ Spec (CommRingCat.of R)} {gH : H ⟶ Spec (CommRingCat.of R)}

noncomputable def pointHom (LG : RelativeGroupLaw R gG) (LH : RelativeGroupLaw R gH)
    (u : SchemeHomOver gG gH)
    (hu : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t gG),
      NeronModelInfra.schemeHomOverComp (LG.mul t x y) u =
        LH.mul t (NeronModelInfra.schemeHomOverComp x u)
          (NeronModelInfra.schemeHomOverComp y u))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) :
    letI := LG.pointGroup t
    letI := LH.pointGroup t
    SchemeHomOver t gG →* SchemeHomOver t gH :=
  letI := LG.pointGroup t
  letI := LH.pointGroup t
  MonoidHom.mk' (fun x => NeronModelInfra.schemeHomOverComp x u) (fun x y => hu t x y)

theorem finite_setOf_schemeHomOverComp_eq (LG : RelativeGroupLaw R gG) (LH : RelativeGroupLaw R gH)
    (u : SchemeHomOver gG gH)
    (hu : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t gG),
      NeronModelInfra.schemeHomOverComp (LG.mul t x y) u =
        LH.mul t (NeronModelInfra.schemeHomOverComp x u)
          (NeronModelInfra.schemeHomOverComp y u))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (hfin : {x : SchemeHomOver t gG | NeronModelInfra.schemeHomOverComp x u = LH.one t}.Finite)
    (c : SchemeHomOver t gH) :
    {x : SchemeHomOver t gG | NeronModelInfra.schemeHomOverComp x u = c}.Finite := by
  letI := LG.pointGroup t
  letI := LH.pointGroup t
  by_cases hne : {x : SchemeHomOver t gG | NeronModelInfra.schemeHomOverComp x u = c}.Nonempty
  · obtain ⟨b₀, hb₀⟩ := hne
    let φ := pointHom LG LH u hu t
    have hφ : ∀ x, φ x = NeronModelInfra.schemeHomOverComp x u := fun _ => rfl

    refine Set.Finite.of_finite_image (f := fun x => x * b₀⁻¹) (hfin.subset ?_) ?_
    · rintro _ ⟨x, hx, rfl⟩
      simp only [Set.mem_setOf_eq] at hx hb₀ ⊢
      rw [← hφ] at hx hb₀ ⊢
      rw [map_mul, map_inv, hx, hb₀, mul_inv_cancel]
      rfl
    · intro x _ y _ hxy
      exact mul_right_cancel hxy
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    rw [hne]
    exact Set.finite_empty

end Hom

theorem finite_of_finite_closedPoints {X : Type*} [TopologicalSpace X] [JacobsonSpace X]
    (h : (closedPoints X).Finite) : Finite X := by
  have hcl : IsClosed (closedPoints X) := by
    have : closedPoints X = ⋃ x ∈ closedPoints X, {x} := by
      ext x; simp
    rw [this]
    exact h.isClosed_biUnion fun x hx => hx
  have huniv : closedPoints X = Set.univ := by
    rw [← hcl.closure_eq]
    exact closure_closedPoints
  rw [huniv] at h
  exact Set.finite_univ_iff.mp h

section Fibre

variable {R : Type u} [CommRing R] {G H : Scheme.{u}}
  {gG : G ⟶ Spec (CommRingCat.of R)} {gH : H ⟶ Spec (CommRingCat.of R)}

theorem preimage_singleton_subset_range_fst (u : G ⟶ H) {Ω : Type u} [Field Ω]
    (ybar : Spec (CommRingCat.of Ω) ⟶ H) (y : H) (hybar : ∀ s, ybar s = y) :
    u ⁻¹' {y} ⊆ Set.range (pullback.fst u ybar) := by
  intro x hx
  have hx' : u x = ybar (IsLocalRing.closedPoint Ω) := by
    rw [hybar]; exact hx
  obtain ⟨z, hz, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := u) (g := ybar) x _ hx'
  exact ⟨z, hz⟩

theorem finite_sections_pullback (u : SchemeHomOver gG gH)
    {Ω : Type u} [Field Ω] (ybar : Spec (CommRingCat.of Ω) ⟶ H)
    (hfin : {x : SchemeHomOver (ybar ≫ gH) gG |
      NeronModelInfra.schemeHomOverComp x u = ⟨ybar, rfl⟩}.Finite) :
    Finite {p : Spec (CommRingCat.of Ω) ⟶ pullback u.1 ybar // p ≫ pullback.snd u.1 ybar = 𝟙 _} := by
  classical

  let σ : {p : Spec (CommRingCat.of Ω) ⟶ pullback u.1 ybar // p ≫ pullback.snd u.1 ybar = 𝟙 _} →
      SchemeHomOver (ybar ≫ gH) gG := fun p =>
    ⟨p.1 ≫ pullback.fst u.1 ybar, by
      calc (p.1 ≫ pullback.fst u.1 ybar) ≫ gG
          = p.1 ≫ (pullback.fst u.1 ybar ≫ u.1) ≫ gH := by
            simp only [Category.assoc]; rw [u.2]
        _ = p.1 ≫ (pullback.snd u.1 ybar ≫ ybar) ≫ gH := by rw [pullback.condition]
        _ = (p.1 ≫ pullback.snd u.1 ybar) ≫ ybar ≫ gH := by simp only [Category.assoc]
        _ = ybar ≫ gH := by rw [p.2, Category.id_comp]⟩
  have hσ_inj : Function.Injective σ := by
    intro p q hpq
    apply Subtype.ext
    apply pullback.hom_ext
    · exact congrArg Subtype.val hpq
    · rw [p.2, q.2]
  have hσ_mem : ∀ p, σ p ∈ {x : SchemeHomOver (ybar ≫ gH) gG |
      NeronModelInfra.schemeHomOverComp x u = ⟨ybar, rfl⟩} := by
    intro p
    simp only [Set.mem_setOf_eq]
    apply Subtype.ext
    simp only [NeronModelInfra.schemeHomOverComp_coe, σ, Category.assoc]
    rw [pullback.condition, ← Category.assoc, p.2, Category.id_comp]
  have : Finite {x : SchemeHomOver (ybar ≫ gH) gG |
      NeronModelInfra.schemeHomOverComp x u = ⟨ybar, rfl⟩} := hfin
  exact Finite.of_injective (fun p => (⟨σ p, hσ_mem p⟩ : {x : SchemeHomOver (ybar ≫ gH) gG |
      NeronModelInfra.schemeHomOverComp x u = ⟨ybar, rfl⟩}))
      (fun p q hpq => hσ_inj (congrArg Subtype.val hpq))

theorem finite_pullback [LocallyOfFiniteType gG] (u : SchemeHomOver gG gH)
    {Ω : Type u} [Field Ω] [IsAlgClosed Ω] (ybar : Spec (CommRingCat.of Ω) ⟶ H)
    (hfin : {x : SchemeHomOver (ybar ≫ gH) gG |
      NeronModelInfra.schemeHomOverComp x u = ⟨ybar, rfl⟩}.Finite) :
    Finite ↥(pullback u.1 ybar) := by
  have hlft : LocallyOfFiniteType u.1 := by
    have : LocallyOfFiniteType (u.1 ≫ gH) := by rw [u.2]; infer_instance
    exact locallyOfFiniteType_of_comp u.1 gH
  have : JacobsonSpace ↥(pullback u.1 ybar) :=
    LocallyOfFiniteType.jacobsonSpace (pullback.snd u.1 ybar)
  apply finite_of_finite_closedPoints
  have hsec := finite_sections_pullback u ybar hfin
  have : Finite (closedPoints ↥(pullback u.1 ybar)) :=
    Finite.of_equiv _ (pointEquivClosedPoint (pullback.snd u.1 ybar))
  exact Set.toFinite _

end Fibre

end P2mKernelQuasiFinite

open P2mKernelQuasiFinite in
theorem solution
    {R : Type u} [CommRing R] {G H : Scheme.{u}}
    {gG : G ⟶ Spec (CommRingCat.of R)} {gH : H ⟶ Spec (CommRingCat.of R)}
    [LocallyOfFiniteType gG]
    (LG : RelativeGroupLaw R gG) (LH : RelativeGroupLaw R gH)
    (u : SchemeHomOver gG gH)
    (hu : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t gG),
      NeronModelInfra.schemeHomOverComp (LG.mul t x y) u =
        LH.mul t (NeronModelInfra.schemeHomOverComp x u)
          (NeronModelInfra.schemeHomOverComp y u))
    (hfin : ∀ (Ω : Type u) [Field Ω] [IsAlgClosed Ω]
      (t : Spec (CommRingCat.of Ω) ⟶ Spec (CommRingCat.of R)),
      {x : SchemeHomOver t gG | NeronModelInfra.schemeHomOverComp x u = LH.one t}.Finite) :
    LocallyQuasiFinite u.1 := by
  have hlft : LocallyOfFiniteType u.1 := by
    have : LocallyOfFiniteType (u.1 ≫ gH) := by rw [u.2]; infer_instance
    exact locallyOfFiniteType_of_comp u.1 gH
  refine LocallyQuasiFinite.of_finite_preimage_singleton u.1 fun y => ?_

  let Ω : Type u := AlgebraicClosure (H.residueField y)
  let ybar : Spec (CommRingCat.of Ω) ⟶ H :=
    Spec.map (CommRingCat.ofHom (algebraMap (H.residueField y) Ω)) ≫ H.fromSpecResidueField y
  have hybar : ∀ s, ybar s = y := fun s => by
    simp only [ybar, Scheme.Hom.comp_base, TopCat.coe_comp, Function.comp_apply]
    exact H.fromSpecResidueField_apply y _
  have hF : Finite ↥(pullback u.1 ybar) :=
    finite_pullback u ybar
      (finite_setOf_schemeHomOverComp_eq LG LH u hu (ybar ≫ gH) (hfin Ω (ybar ≫ gH)) ⟨ybar, rfl⟩)
  exact (Set.finite_range (pullback.fst u.1 ybar)).subset
    (preimage_singleton_subset_range_fst u.1 ybar y hybar)
