import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_Correspondence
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
namespace P2MW.S_AlgebraicCurve_CurveModel_ramificationIndexAlong_pointEquivPlace_eq_one_of_formallyUnramified

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve
open Topology

noncomputable section

namespace E1bSol

section FieldMap

variable {X Y Z : Scheme.{u}} [IsIntegral X] [IsIntegral Y] [IsIntegral Z]

noncomputable def fieldMap (f : X ⟶ Y) (h : f.base (genericPoint X) = genericPoint Y) :
    Y.functionField →+* X.functionField :=
  (f.stalkMap (genericPoint X)).hom.comp
    (Y.presheaf.stalkSpecializes (specializes_of_eq h : f.base (genericPoint X) ⤳ genericPoint Y)).hom

theorem fieldMap_eq (f : X ⟶ Y) (h : f.base (genericPoint X) = genericPoint Y) :
    CommRingCat.ofHom (fieldMap f h) =
      Y.presheaf.stalkSpecializes (specializes_of_eq h : f.base (genericPoint X) ⤳ genericPoint Y) ≫
        f.stalkMap (genericPoint X) := rfl

theorem algebraMap_stalkMap (f : X ⟶ Y) (h : f.base (genericPoint X) = genericPoint Y)
    (p : X) (s : Y.presheaf.stalk (f.base p)) :
    algebraMap _ X.functionField (f.stalkMap p s) = fieldMap f h (algebraMap _ Y.functionField s) := by
  change (X.presheaf.stalkSpecializes (genericPoint_specializes p)).hom (f.stalkMap p s) =
    (f.stalkMap (genericPoint X)).hom ((Y.presheaf.stalkSpecializes _).hom
      ((Y.presheaf.stalkSpecializes (genericPoint_specializes (f.base p))).hom s))
  rw [← Scheme.Hom.stalkSpecializes_stalkMap_apply f (genericPoint X) p (genericPoint_specializes p) s]
  congr 1
  rw [← CommRingCat.comp_apply, TopCat.Presheaf.stalkSpecializes_comp]

theorem fieldMap_eq_of_fromSpecStalk_comp_eq (f : X ⟶ Y) (h : f.base (genericPoint X) = genericPoint Y)
    (c : Y.functionField →+* X.functionField)
    (hc : X.fromSpecStalk (genericPoint X) ≫ f = Spec.map (CommRingCat.ofHom c) ≫ Y.fromSpecStalk (genericPoint Y)) :
    fieldMap f h = c := by
  have key : Spec.map (CommRingCat.ofHom (fieldMap f h)) ≫ Y.fromSpecStalk (genericPoint Y) =
      Spec.map (CommRingCat.ofHom c) ≫ Y.fromSpecStalk (genericPoint Y) := by
    rw [← hc, fieldMap_eq, Spec.map_comp, Category.assoc, Scheme.SpecMap_stalkSpecializes_fromSpecStalk,
      Scheme.SpecMap_stalkMap_fromSpecStalk]
  have := (cancel_mono (Y.fromSpecStalk (genericPoint Y))).mp key
  have := Spec.map_injective this
  exact congrArg CommRingCat.Hom.hom this

end FieldMap

theorem map_maximalIdeal_ringEquiv {A B : Type*} [CommRing A] [CommRing B] [IsLocalRing A] [IsLocalRing B]
    (e : A ≃+* B) : (IsLocalRing.maximalIdeal A).map e.toRingHom = IsLocalRing.maximalIdeal B := by
  apply le_antisymm
  · rw [Ideal.map_le_iff_le_comap]
    intro x hx
    rw [Ideal.mem_comap]
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hx ⊢
    intro hu
    apply hx
    have h := hu.map e.symm
    simpa using h
  · intro y hy
    have : y = e.toRingHom (e.symm y) := (e.apply_symm_apply y).symm
    rw [this]
    apply Ideal.mem_map_of_mem
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hy ⊢
    intro hu
    apply hy
    have h := hu.map e
    simpa using h

end E1bSol

open E1bSol in
set_option maxHeartbeats 3200000 in
theorem solution
    {K : Type u} [Field K] [IsAlgClosed K]
    {L : Type u} [Field L] [Algebra K L] {L' : Type u} [Field L'] [Algebra K L']
    (M : CurveModel K L) (M' : CurveModel K L')
    (φ : L' →ₐ[K] L) (hφ : φ.toRingHom.IsIntegral)
    (πM : M.C ⟶ M'.C) (hπM : πM ≫ M'.toBase = M.toBase)
    (hgen : M.C.fromSpecStalk (genericPoint M.C) ≫ πM =
      Spec.map (CommRingCat.ofHom (M.ffEquiv.toRingHom.comp (φ.toRingHom.comp M'.ffEquiv.symm.toRingHom))) ≫
        M'.C.fromSpecStalk (genericPoint M'.C))
    (y : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _})
    (V : M.C.Opens) (hyV : y.1.base (IsLocalRing.closedPoint K) ∈ V)
    (hV : FormallyUnramified (V.ι ≫ πM)) :
    Place.ramificationIndexAlong φ (M.pointEquivPlace y) = 1 := by
  classical

  set x₀ : ↥M.C := y.1.base (IsLocalRing.closedPoint K) with hx₀
  let y' : {q : Spec (CommRingCat.of K) ⟶ M'.C // q ≫ M'.toBase = 𝟙 _} :=
    ⟨y.1 ≫ πM, by rw [Category.assoc, hπM]; exact y.2⟩
  let x : closedPoints M.C := pointEquivClosedPoint M.toBase y
  let x' : closedPoints M'.C := pointEquivClosedPoint M'.toBase y'
  have hxval : x.1 = x₀ := rfl
  have hx'val : x'.1 = πM.base x₀ := by
    show (y.1 ≫ πM).base (IsLocalRing.closedPoint K) = πM.base (y.1.base (IsLocalRing.closedPoint K))
    rw [Scheme.Hom.comp_apply]

  have hξ : πM.base (genericPoint M.C) = genericPoint M'.C := by
    have h := congrArg (fun g => g.base (IsLocalRing.closedPoint M.C.functionField)) hgen
    simp only [Scheme.Hom.comp_apply, Scheme.fromSpecStalk_closedPoint] at h
    rw [h]
    have : (Spec.map (CommRingCat.ofHom (M.ffEquiv.toRingHom.comp (φ.toRingHom.comp M'.ffEquiv.symm.toRingHom)))).base
        (IsLocalRing.closedPoint M.C.functionField) = IsLocalRing.closedPoint M'.C.functionField := Subsingleton.elim _ _
    rw [this, Scheme.fromSpecStalk_closedPoint]
  have hB : fieldMap πM hξ = M.ffEquiv.toRingHom.comp (φ.toRingHom.comp M'.ffEquiv.symm.toRingHom) :=
    fieldMap_eq_of_fromSpecStalk_comp_eq πM hξ _ hgen

  let S := M.C.presheaf.stalk x₀
  let S' := M'.C.presheaf.stalk (πM.base x₀)
  let ρ : S →+* L := M.ffEquiv.symm.toRingHom.comp (algebraMap S M.C.functionField)
  let ρ' : S' →+* L' := M'.ffEquiv.symm.toRingHom.comp (algebraMap S' M'.C.functionField)
  have hρinj : Function.Injective ρ :=
    M.ffEquiv.symm.injective.comp (IsFractionRing.injective S M.C.functionField)
  have hρ'inj : Function.Injective ρ' :=
    M'.ffEquiv.symm.injective.comp (IsFractionRing.injective S' M'.C.functionField)

  have hcompat : ∀ t : S', ρ ((πM.stalkMap x₀).hom t) = φ (ρ' t) := fun t => by
    show M.ffEquiv.symm (algebraMap S M.C.functionField ((πM.stalkMap x₀).hom t)) =
      φ (M'.ffEquiv.symm (algebraMap S' M'.C.functionField t))
    rw [algebraMap_stalkMap πM hξ x₀ t, hB]
    simp only [RingHom.coe_comp, RingEquiv.toRingHom_eq_coe, Function.comp_apply, RingHom.coe_coe,
      AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, RingEquiv.symm_apply_apply]
    try rfl

  set w : Place K L := M.pointEquivPlace y with hw
  have hwx : w = M.placeOfPoint x := rfl
  let w' : Place K L' := M'.placeOfPoint ⟨πM.base x₀, hx'val ▸ x'.2⟩
  have hrange : ρ.range = w.toValuationSubring.toSubring := M.range_stalk_eq x
  have hrange' : ρ'.range = w'.toValuationSubring.toSubring := M'.range_stalk_eq ⟨πM.base x₀, hx'val ▸ x'.2⟩
  have hmemO : ∀ s : S, ρ s ∈ w.toValuationSubring := fun s => by
    rw [← ValuationSubring.mem_toSubring, ← hrange]; exact ⟨s, rfl⟩
  have hmemO' : ∀ s : S', ρ' s ∈ w'.toValuationSubring := fun s => by
    rw [← ValuationSubring.mem_toSubring, ← hrange']; exact ⟨s, rfl⟩
  let ρO : S →+* ↥w.toValuationSubring := ρ.codRestrict w.toValuationSubring hmemO
  let ρO' : S' →+* ↥w'.toValuationSubring := ρ'.codRestrict w'.toValuationSubring hmemO'
  have hbij : Function.Bijective ρO := by
    refine ⟨fun a b h => hρinj (congrArg Subtype.val h), fun z => ?_⟩
    have hz : (z : L) ∈ ρ.range := by rw [hrange]; exact z.2
    obtain ⟨s, hs⟩ := hz
    exact ⟨s, Subtype.ext hs⟩
  have hbij' : Function.Bijective ρO' := by
    refine ⟨fun a b h => hρ'inj (congrArg Subtype.val h), fun z => ?_⟩
    have hz : (z : L') ∈ ρ'.range := by rw [hrange']; exact z.2
    obtain ⟨s, hs⟩ := hz
    exact ⟨s, Subtype.ext hs⟩
  let eS : S ≃+* ↥w.toValuationSubring := RingEquiv.ofBijective ρO hbij
  let eS' : S' ≃+* ↥w'.toValuationSubring := RingEquiv.ofBijective ρO' hbij'
  have heS : ∀ s : S, ((eS s : ↥w.toValuationSubring) : L) = ρ s := fun s => rfl
  have heS' : ∀ s : S', ((eS' s : ↥w'.toValuationSubring) : L') = ρ' s := fun s => rfl

  haveI : Smooth M.toBase := SmoothOfRelativeDimension.smooth 1 _
  haveI : Smooth M'.toBase := SmoothOfRelativeDimension.smooth 1 _
  haveI : LocallyOfFiniteType πM := by
    have : LocallyOfFiniteType (πM ≫ M'.toBase) := by rw [hπM]; infer_instance
    exact locallyOfFiniteType_of_comp πM M'.toBase
  have hFUst : (πM.stalkMap x₀).hom.FormallyUnramified := by
    haveI := hV
    have h1 := FormallyUnramified.stalkMap (V.ι ≫ πM) ⟨x₀, hyV⟩
    rw [Scheme.Hom.stalkMap_comp] at h1
    haveI : IsIso (V.ι.stalkMap ⟨x₀, hyV⟩) := by
      rw [← Scheme.Opens.stalkIso_inv]; infer_instance
    exact (RingHom.FormallyUnramified.respectsIso.cancel_right_isIso (πM.stalkMap (V.ι.base ⟨x₀, hyV⟩))
      (V.ι.stalkMap ⟨x₀, hyV⟩)).mp h1
  letI alg : Algebra S' S := (πM.stalkMap x₀).hom.toAlgebra
  haveI : IsLocalHom (algebraMap S' S) := inferInstanceAs (IsLocalHom (πM.stalkMap x₀).hom)
  haveI : Algebra.EssFiniteType S' S := LocallyOfFiniteType.stalkMap πM x₀
  haveI : Algebra.FormallyUnramified S' S := hFUst
  have hmap : (IsLocalRing.maximalIdeal S').map (algebraMap S' S) = IsLocalRing.maximalIdeal S :=
    Algebra.FormallyUnramified.map_maximalIdeal

  obtain ⟨ϖ', hϖ'⟩ := IsDiscreteValuationRing.exists_irreducible (↥w'.toValuationSubring)
  let t' : S' := eS'.symm ϖ'
  have ht'max : IsLocalRing.maximalIdeal S' = Ideal.span {t'} := by
    have h1 : IsLocalRing.maximalIdeal (↥w'.toValuationSubring) = Ideal.span {ϖ'} :=
      (IsDiscreteValuationRing.irreducible_iff_uniformizer _).mp hϖ'
    have h2 := map_maximalIdeal_ringEquiv eS'.symm
    rw [h1, Ideal.map_span, Set.image_singleton] at h2
    exact h2.symm
  have hSmax : IsLocalRing.maximalIdeal S = Ideal.span {(πM.stalkMap x₀).hom t'} := by
    rw [← hmap, ht'max, Ideal.map_span, Set.image_singleton]
    rfl
  have hOmax : IsLocalRing.maximalIdeal (↥w.toValuationSubring) = Ideal.span {eS ((πM.stalkMap x₀).hom t')} := by
    rw [← map_maximalIdeal_ringEquiv eS, hSmax, Ideal.map_span, Set.image_singleton]
    rfl
  have hirr : Irreducible (eS ((πM.stalkMap x₀).hom t')) :=
    (IsDiscreteValuationRing.irreducible_iff_uniformizer _).mpr hOmax
  have hord : w.ord (φ (ρ' t')) = 1 := by
    rw [← hcompat t', ← heS]
    exact w.ord_coe_irreducible hirr

  have hne : ρ' t' ≠ 0 := by
    intro h0
    have : φ (ρ' t') = 0 := by rw [h0, map_zero]
    have h1 := hord
    rw [this, Place.ord_zero] at h1
    exact zero_ne_one h1
  letI := algebraAlong φ
  haveI := isScalarTower_along φ
  haveI := isIntegral_along φ hφ
  have hle : (Place.ramificationIndexAlong φ w : ℤ) ≤ 1 := by
    have := w.ramificationIndex_le_ord (F := L') hne (by rw [show algebraMap L' L = φ.toRingHom from rfl]; simp [hord])
    rw [show algebraMap L' L (ρ' t') = φ (ρ' t') from rfl, hord] at this
    exact this
  have hpos : 0 < Place.ramificationIndexAlong φ w := w.ramificationIndex_pos (F := L')
  show Place.ramificationIndexAlong φ w = 1
  omega

end

