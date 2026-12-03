import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Data.FinEnum
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.CompletePartialOrder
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
namespace P2MW.S_AlgebraicCurve_Place_isRational_of_range_stalk_section_eq

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry IsLocalRing Opposite

namespace RatPlaceAux

theorem residue_germ_surjective (k : Type u) [Field k] :
    Function.Surjective (fun t : Γ(Spec (CommRingCat.of k), ⊤) =>
      (Spec (CommRingCat.of k)).residue (closedPoint k)
        ((Spec (CommRingCat.of k)).presheaf.germ ⊤ (closedPoint k) trivial t)) := by
  intro z
  obtain ⟨s, rfl⟩ := (Spec (CommRingCat.of k)).residue_surjective (closedPoint k) z
  obtain ⟨U, hU, t, rfl⟩ := TopCat.Presheaf.germ_exist (Spec (CommRingCat.of k)).presheaf s
  have hUtop : U = ⊤ := by
    ext y
    simp only [TopologicalSpace.Opens.coe_top, Set.mem_univ, iff_true]
    rw [Subsingleton.elim y (closedPoint k)]
    exact hU
  subst hUtop
  exact ⟨t, rfl⟩

end RatPlaceAux

open RatPlaceAux in
theorem solution
    {k : Type u} [Field k] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of k)) [IsIntegral X]
    (σ : Spec (CommRingCat.of k) ⟶ X) (hσ : σ ≫ c = 𝟙 _) :
    letI := (AlgebraicCurve.baseToFunctionField c).toAlgebra
    ∀ (v : AlgebraicCurve.Place k X.functionField),
      (algebraMap (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) X.functionField).range =
        v.toValuationSubring.toSubring → v.IsRational := by
  letI := (AlgebraicCurve.baseToFunctionField c).toAlgebra
  intro v hv

  set x : X := σ.base (closedPoint k) with hxdef
  let A : Type u := X.presheaf.stalk x
  let φ : A →+* X.functionField := algebraMap A X.functionField
  have hφinj : Function.Injective φ := IsFractionRing.injective A X.functionField

  let ι : k →+* Γ(Spec (CommRingCat.of k), ⊤) := (Scheme.ΓSpecIso (CommRingCat.of k)).inv.hom
  let toA : k →+* A := (X.presheaf.germ ⊤ x trivial).hom.comp (c.appTop.hom.comp ι)
  have hcompat : ∀ a : k, φ (toA a) = algebraMap k X.functionField a := by
    intro a
    show φ ((X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom (ι a))) =
      (X.presheaf.germ ⊤ (genericPoint X) trivial).hom (c.appTop.hom (ι a))
    have := X.presheaf.germ_stalkSpecializes (U := ⊤) (y := x) trivial (x := genericPoint X)
      ((genericPoint_spec X).specializes (trivial : x ∈ (⊤ : Set X)))
    exact congrArg (fun f => f.hom (c.appTop.hom (ι a))) this

  let g : A →+* (Spec (CommRingCat.of k)).residueField (closedPoint k) :=
    ((Spec (CommRingCat.of k)).residue (closedPoint k)).hom.comp (σ.stalkMap (closedPoint k)).hom
  have hg : ∀ a : k, g (toA a) =
      (Spec (CommRingCat.of k)).residue (closedPoint k)
        ((Spec (CommRingCat.of k)).presheaf.germ ⊤ (closedPoint k) trivial (ι a)) := by
    intro a
    show (Spec (CommRingCat.of k)).residue (closedPoint k)
        ((X.presheaf.germ ⊤ x trivial ≫ σ.stalkMap (closedPoint k)).hom (c.appTop.hom (ι a))) = _
    rw [Scheme.Hom.germ_stalkMap σ ⊤ (closedPoint k) trivial]
    show (Spec (CommRingCat.of k)).residue (closedPoint k)
        (((Spec (CommRingCat.of k)).presheaf.germ ⊤ (closedPoint k) trivial).hom ((c.appTop ≫ σ.appTop).hom (ι a))) = _
    rw [← Scheme.Hom.comp_appTop, hσ, Scheme.Hom.id_appTop]
    rfl

  have hconst : ∀ s : A, ∃ a : k, s - toA a ∈ maximalIdeal A := by
    intro s
    obtain ⟨t, ht⟩ := residue_germ_surjective k (g s)
    obtain ⟨a, rfl⟩ := (Scheme.ΓSpecIso (CommRingCat.of k)).commRingCatIsoToRingEquiv.symm.surjective t
    refine ⟨a, ?_⟩
    have h0 : g (s - toA a) = 0 := by rw [map_sub, hg, sub_eq_zero]; exact ht.symm
    rw [mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    exact (hu.map g).ne_zero h0

  intro z
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective z
  have hy : (y : X.functionField) ∈ φ.range := by rw [hv]; exact y.2
  obtain ⟨s, hs⟩ := hy
  obtain ⟨a, ha⟩ := hconst s
  refine ⟨a, ?_⟩

  show Ideal.Quotient.mk _ (⟨algebraMap k X.functionField a, v.algebraMap_mem' a⟩ : v.toValuationSubring) = Ideal.Quotient.mk _ y
  rw [Ideal.Quotient.eq, mem_maximalIdeal, mem_nonunits_iff]

  have hm : toA a - s ∈ maximalIdeal A := by simpa using neg_mem ha
  rintro ⟨w, hw⟩

  have hw1 := congrArg Subtype.val w.val_inv
  rw [hw] at hw1
  obtain ⟨t, ht⟩ : ((w⁻¹ : (v.toValuationSubring)ˣ) : v.toValuationSubring).1 ∈ φ.range := by
    rw [hv]; exact ((w⁻¹ : (v.toValuationSubring)ˣ) : v.toValuationSubring).2
  have hval : ((⟨algebraMap k X.functionField a, v.algebraMap_mem' a⟩ : v.toValuationSubring) - y).1 = φ (toA a - s) := by
    show algebraMap k X.functionField a - (y : X.functionField) = _
    rw [map_sub, hcompat, hs]
  have hprod : φ ((toA a - s) * t) = φ 1 := by
    rw [map_mul, map_one, ← hval, ht]
    exact hw1
  have hunit : IsUnit (toA a - s) := IsUnit.of_mul_eq_one t (hφinj hprod)
  exact (mem_maximalIdeal _ |>.mp hm) hunit
