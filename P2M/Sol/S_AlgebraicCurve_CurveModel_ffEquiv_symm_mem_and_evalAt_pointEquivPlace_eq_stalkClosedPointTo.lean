import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Homology.DerivedCategory.DerivabilityStructureInjectives
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Data.FinEnum
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_PlaceEvaluation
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
namespace P2MW.S_AlgebraicCurve_CurveModel_ffEquiv_symm_mem_and_evalAt_pointEquivPlace_eq_stalkClosedPointTo
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry AlgebraicCurve

universe u v

theorem solution
    {K : Type u} [Field K] [IsAlgClosed K] {L : Type v} [Field L] [Algebra K L]
    (M : CurveModel K L) (pt : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _})
    (s : M.C.presheaf.stalk (pt.1.base (IsLocalRing.closedPoint K))) :
    ∃ h : M.ffEquiv.symm (algebraMap _ M.C.functionField s) ∈ (M.pointEquivPlace pt).toValuationSubring,
      IsLocalRing.residue (M.pointEquivPlace pt).toValuationSubring ⟨_, h⟩ =
        algebraMap K (M.pointEquivPlace pt).ResidueField ((Scheme.stalkClosedPointTo pt.1).hom s) ∧
      (M.pointEquivPlace pt).evalAt (M.ffEquiv.symm (algebraMap _ M.C.functionField s)) =
        (Scheme.stalkClosedPointTo pt.1).hom s := by
  classical

  let x₀ : closedPoints M.C := pointEquivClosedPoint M.toBase pt
  have hx₀ : x₀.1 = pt.1.base (IsLocalRing.closedPoint K) := rfl
  let ι : M.C.presheaf.stalk (pt.1.base (IsLocalRing.closedPoint K)) →+* L :=
    (M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp (algebraMap _ M.C.functionField)
  have hιapp : ∀ r, ι r = M.ffEquiv.symm (algebraMap _ M.C.functionField r) := fun r => rfl
  have hrange : ι.range = (M.pointEquivPlace pt).toValuationSubring.toSubring := M.range_stalk_eq x₀
  have hmem : ∀ r, ι r ∈ (M.pointEquivPlace pt).toValuationSubring := fun r => by
    have h : ι r ∈ ι.range := ⟨r, rfl⟩
    rw [hrange] at h
    exact h
  have hιinj : Function.Injective ι :=
    (M.ffEquiv.symm.injective).comp (IsFractionRing.injective _ _)
  refine ⟨hmem s, ?_⟩

  set c : K := (Scheme.stalkClosedPointTo pt.1).hom s with hc
  let κ : K →+* M.C.presheaf.stalk (pt.1.base (IsLocalRing.closedPoint K)) :=
    (M.C.presheaf.germ ⊤ (pt.1.base (IsLocalRing.closedPoint K)) trivial).hom.comp
      (M.toBase.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom)

  have hsec : ∀ y : Γ(Spec (CommRingCat.of K), ⊤), (pt.1.app ⊤).hom (M.toBase.appTop.hom y) = y := by
    intro y
    have h := Scheme.Hom.comp_appTop pt.1 M.toBase
    rw [pt.2] at h
    have h2 := congrArg (fun φ : Γ(Spec (CommRingCat.of K), ⊤) ⟶ Γ(Spec (CommRingCat.of K), ⊤) => φ.hom y) h
    simp at h2
    exact h2.symm
  have hκeval : ∀ a : K, (Scheme.stalkClosedPointTo pt.1).hom (κ a) = a := by
    intro a
    show ((M.C.presheaf.germ ⊤ (pt.1.base (IsLocalRing.closedPoint K)) trivial) ≫
      Scheme.stalkClosedPointTo pt.1).hom (M.toBase.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom a)) = a
    rw [Scheme.germ_stalkClosedPointTo pt.1 ⊤ trivial]
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, Iso.trans_hom, Functor.mapIso_hom,
      Iso.op_hom, eqToIso.hom, hsec]
    try simp only [RingHom.id_apply]
    change ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom a = a
    rw [Iso.inv_hom_id]
    rfl

  have hκι : ∀ a : K, ι (κ a) = algebraMap K L a := by
    intro a
    have h1 : algebraMap (M.C.presheaf.stalk (pt.1.base (IsLocalRing.closedPoint K))) M.C.functionField (κ a) =
        baseToFunctionField M.toBase a := by
      change (M.C.presheaf.germ ⊤ (pt.1.base (IsLocalRing.closedPoint K)) trivial ≫
        M.C.presheaf.stalkSpecializes _).hom (M.toBase.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom a)) = _
      rw [TopCat.Presheaf.germ_stalkSpecializes]
      rfl
    rw [hιapp, h1]
    apply M.ffEquiv.injective
    rw [RingEquiv.apply_symm_apply, M.ffEquiv_algebraMap]

  set m := s - κ c with hm
  have hm0 : (Scheme.stalkClosedPointTo pt.1).hom m = 0 := by
    rw [hm, map_sub, hκeval, hc, sub_self]
  have hmunit : ¬ IsUnit m := by
    intro hu
    have := hu.map (Scheme.stalkClosedPointTo pt.1).hom
    rw [hm0] at this
    exact not_isUnit_zero this
  have hιm : ¬ IsUnit (⟨ι m, hmem m⟩ : (M.pointEquivPlace pt).toValuationSubring) := by
    rintro ⟨u, hu⟩
    apply hmunit

    have hinv : ((u⁻¹ : ((M.pointEquivPlace pt).toValuationSubring)ˣ) : (M.pointEquivPlace pt).toValuationSubring).1 ∈ ι.range := by
      rw [hrange]; exact ((u⁻¹ : ((M.pointEquivPlace pt).toValuationSubring)ˣ) : (M.pointEquivPlace pt).toValuationSubring).2
    obtain ⟨m', hm'⟩ := hinv
    have hmul : ι (m * m') = ι 1 := by
      rw [map_mul, map_one, hm']
      have := congrArg (fun z : (M.pointEquivPlace pt).toValuationSubring => (z : L)) u.mul_inv
      simpa [hu] using this
    exact IsUnit.of_mul_eq_one m' (hιinj hmul)
  have hres0 : IsLocalRing.residue (M.pointEquivPlace pt).toValuationSubring ⟨ι m, hmem m⟩ = 0 := by
    rw [IsLocalRing.residue_eq_zero_iff]
    exact (IsLocalRing.mem_maximalIdeal _).mpr hιm

  have hsplit : (⟨ι s, hmem s⟩ : (M.pointEquivPlace pt).toValuationSubring) =
      algebraMap K (M.pointEquivPlace pt).toValuationSubring c + ⟨ι m, hmem m⟩ := by
    apply Subtype.ext
    show ι s = (algebraMap K (M.pointEquivPlace pt).toValuationSubring c : L) + ι m
    rw [Place.coe_algebraMap, ← hκι c, ← map_add, hm, add_sub_cancel]
  have hres : IsLocalRing.residue (M.pointEquivPlace pt).toValuationSubring ⟨ι s, hmem s⟩ =
      algebraMap K (M.pointEquivPlace pt).ResidueField c := by
    rw [hsplit, map_add, hres0, add_zero]
    rfl
  refine ⟨?_, ?_⟩
  · simpa only [hιapp] using hres
  · rw [← hιapp s, Place.evalAt_of_mem _ (hmem s), hres]
    exact Place.residueInv_algebraMap _ c
