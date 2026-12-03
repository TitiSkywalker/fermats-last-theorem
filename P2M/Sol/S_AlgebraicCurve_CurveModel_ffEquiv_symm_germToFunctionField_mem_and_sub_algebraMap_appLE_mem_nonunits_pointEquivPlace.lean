import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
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
namespace P2MW.S_AlgebraicCurve_CurveModel_ffEquiv_symm_germToFunctionField_mem_and_sub_algebraMap_appLE_mem_nonunits_pointEquivPlace

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u v

namespace P2mValueAtPoint

open AlgebraicCurve IsLocalRing

variable {K : Type u} [Field K] [IsAlgClosed K] {L : Type v} [Field L] [Algebra K L]

theorem base_closedPoint_eq (M : CurveModel K L)
    (z : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _}) :
    z.1.base (closedPoint K) = (pointEquivClosedPoint M.toBase z).1 :=
  (pointEquivClosedPoint_apply_coe M.toBase z).symm

noncomputable def theta (M : CurveModel K L) (x : M.C) : M.C.presheaf.stalk x →+* L :=
  (M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp
    (algebraMap (M.C.presheaf.stalk x) M.C.functionField)

omit [IsAlgClosed K] in
theorem theta_germ (M : CurveModel K L) (U : M.C.Opens) [Nonempty (Scheme.Opens.toScheme U)]
    (x : M.C) (hx : x ∈ U) (s : Γ(M.C, U)) :
    theta M x ((M.C.presheaf.germ U x hx).hom s) = M.ffEquiv.symm ((M.C.germToFunctionField U).hom s) := by
  unfold theta
  simp only [RingHom.coe_comp, RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, Function.comp_apply]
  congr 1
  rw [RingHom.algebraMap_toAlgebra]
  exact TopCat.Presheaf.germ_stalkSpecializes_apply _ _ _ _

omit [IsAlgClosed K] in
theorem range_theta (M : CurveModel K L) (x : closedPoints M.C) :
    (theta M x.1).range = (M.placeOfPoint x).toValuationSubring.toSubring :=
  M.range_stalk_eq x

omit [IsAlgClosed K] in

theorem theta_mem_nonunits (M : CurveModel K L) (x : closedPoints M.C)
    (g : M.C.presheaf.stalk x.1) (hg : ¬ IsUnit g) :
    theta M x.1 g ∈ (M.placeOfPoint x).toValuationSubring.nonunits := by
  set P := M.placeOfPoint x
  have hrange := range_theta M x
  have hmem : ∀ t, theta M x.1 t ∈ P.toValuationSubring := fun t => by
    have : theta M x.1 t ∈ (theta M x.1).range := ⟨t, rfl⟩
    rw [hrange] at this
    exact this

  let θ' : M.C.presheaf.stalk x.1 →+* P.toValuationSubring :=
    (theta M x.1).codRestrict P.toValuationSubring.toSubring hmem
  have hsurj : Function.Surjective θ' := by
    intro a
    have ha : (a : L) ∈ (theta M x.1).range := by rw [hrange]; exact a.2
    obtain ⟨t, ht⟩ := ha
    exact ⟨t, Subtype.ext ht⟩
  haveI : IsLocalHom θ' := IsLocalHom.of_surjective θ' hsurj
  have hnu : ¬ IsUnit (θ' g) := fun h => hg (isUnit_of_map_unit θ' g h)
  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
  exact ⟨hmem g, (IsLocalRing.mem_maximalIdeal _).mpr hnu⟩

noncomputable def constSec (M : CurveModel K L) (c : K) (U : M.C.Opens) : Γ(M.C, U) :=
  (M.toBase.appLE ⊤ U le_top).hom ((Scheme.ΓSpecIso (CommRingCat.of K)).inv c)

omit [IsAlgClosed K] in
theorem germToFunctionField_constSec (M : CurveModel K L) (c : K) (U : M.C.Opens)
    [Nonempty (Scheme.Opens.toScheme U)] :
    (M.C.germToFunctionField U).hom (constSec M c U) = M.ffEquiv (algebraMap K L c) := by
  rw [M.ffEquiv_algebraMap]
  unfold constSec baseToFunctionField
  simp only [RingHom.coe_comp, Function.comp_apply]
  rw [Scheme.Hom.appLE, CommRingCat.hom_comp]
  simp only [RingHom.coe_comp, Function.comp_apply]
  erw [TopCat.Presheaf.germ_res_apply]
  rfl

omit [IsAlgClosed K] in
theorem appLE_constSec (M : CurveModel K L) (c : K) (U : M.C.Opens)
    (z : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _}) (hz : ⊤ ≤ z.1 ⁻¹ᵁ U) :
    (z.1.appLE U ⊤ hz).hom (constSec M c U) = (Scheme.ΓSpecIso (CommRingCat.of K)).inv c := by
  unfold constSec
  rw [← CommRingCat.comp_apply, Scheme.Hom.appLE_comp_appLE]
  have h : (z.1 ≫ M.toBase).appLE ⊤ ⊤ (le_top) = 𝟙 _ := by
    rw [z.2]
    rw [Scheme.Hom.appLE]
    simp
  have : (z.1 ≫ M.toBase).appLE ⊤ ⊤ (show (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ (z.1 ≫ M.toBase) ⁻¹ᵁ ⊤ from le_top) =
      (z.1 ≫ M.toBase).appLE ⊤ ⊤ le_top := rfl
  rw [h]
  rfl

theorem main (M : CurveModel K L) (U : M.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] (s : Γ(M.C, U))
    (z : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _}) (hz : ⊤ ≤ z.1 ⁻¹ᵁ U) :
    M.ffEquiv.symm ((M.C.germToFunctionField U).hom s) ∈ (M.pointEquivPlace z).toValuationSubring ∧
    M.ffEquiv.symm ((M.C.germToFunctionField U).hom s) -
        algebraMap K L ((Scheme.ΓSpecIso (CommRingCat.of K)).hom ((z.1.appLE U ⊤ hz).hom s)) ∈
      (M.pointEquivPlace z).toValuationSubring.nonunits := by
  set x : closedPoints M.C := pointEquivClosedPoint M.toBase z with hxdef
  have hxz : z.1.base (closedPoint K) = x.1 := base_closedPoint_eq M z
  have hxU : x.1 ∈ U := by
    rw [← hxz]
    exact hz (Set.mem_univ (closedPoint K))
  have hP : M.pointEquivPlace z = M.placeOfPoint x := M.pointEquivPlace_apply z
  rw [hP]
  refine ⟨?_, ?_⟩
  · have h1 : M.ffEquiv.symm ((M.C.germToFunctionField U).hom s) = theta M x.1 ((M.C.presheaf.germ U x.1 hxU).hom s) :=
      (theta_germ M U x.1 hxU s).symm
    rw [h1]
    have : theta M x.1 ((M.C.presheaf.germ U x.1 hxU).hom s) ∈ (theta M x.1).range := ⟨_, rfl⟩
    rw [range_theta M x] at this
    exact this
  · set c : K := (Scheme.ΓSpecIso (CommRingCat.of K)).hom ((z.1.appLE U ⊤ hz).hom s) with hc

    have hconst : algebraMap K L c = M.ffEquiv.symm ((M.C.germToFunctionField U).hom (constSec M c U)) := by
      rw [germToFunctionField_constSec, RingEquiv.symm_apply_apply]
    rw [hconst, ← map_sub, ← map_sub, ← theta_germ M U x.1 hxU]
    refine theta_mem_nonunits M x _ ?_

    intro hunit
    have hmem : x.1 ∈ M.C.basicOpen (s - constSec M c U) := (M.C.mem_basicOpen _ _ hxU).mpr hunit
    have hz0 : (z.1.appLE U ⊤ hz).hom (s - constSec M c U) = 0 := by
      rw [map_sub, appLE_constSec, hc, Iso.hom_inv_id_apply, sub_self]
    have hbo : (Spec (CommRingCat.of K)).basicOpen ((z.1.appLE U ⊤ hz).hom (s - constSec M c U)) =
        ⊤ ⊓ z.1 ⁻¹ᵁ M.C.basicOpen (s - constSec M c U) := Scheme.basicOpen_appLE _ _ _ _ _
    rw [hz0, Scheme.basicOpen_zero] at hbo
    have hpt : closedPoint K ∈ (⊤ ⊓ z.1 ⁻¹ᵁ M.C.basicOpen (s - constSec M c U) : (Spec (CommRingCat.of K)).Opens) := by
      refine ⟨Set.mem_univ _, ?_⟩
      show z.1.base (closedPoint K) ∈ M.C.basicOpen (s - constSec M c U)
      rw [hxz]
      exact hmem
    rw [← hbo] at hpt
    exact hpt

end P2mValueAtPoint

open AlgebraicCurve in
theorem solution
    {K : Type u} [Field K] [IsAlgClosed K] {L : Type v} [Field L] [Algebra K L]
    (M : CurveModel K L) (U : M.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] (s : Γ(M.C, U))
    (z : {q : Spec (CommRingCat.of K) ⟶ M.C // q ≫ M.toBase = 𝟙 _}) (hz : ⊤ ≤ z.1 ⁻¹ᵁ U) :
    M.ffEquiv.symm (M.C.germToFunctionField U s) ∈ (M.pointEquivPlace z).toValuationSubring ∧
    M.ffEquiv.symm (M.C.germToFunctionField U s) -
        algebraMap K L ((Scheme.ΓSpecIso (CommRingCat.of K)).hom (z.1.appLE U ⊤ hz s)) ∈
      (M.pointEquivPlace z).toValuationSubring.nonunits :=
  P2mValueAtPoint.main M U s z hz
