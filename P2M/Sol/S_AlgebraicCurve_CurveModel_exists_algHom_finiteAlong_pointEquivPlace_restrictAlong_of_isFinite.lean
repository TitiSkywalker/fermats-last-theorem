import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_Correspondence
import P2M.Util
namespace P2MW.S_AlgebraicCurve_CurveModel_exists_algHom_finiteAlong_pointEquivPlace_restrictAlong_of_isFinite

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_CurveModel_exists_algHom_finiteAlong_pointEquivPlace_restrictAlong_of_isFinite.AlgebraicCurve TopologicalSpace"
open scoped nonZeroDivisors

noncomputable section

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "baseToFunctionField CurveModel CurveModel.placeEquiv_apply Place Place.ext algebraAlong FiniteAlong Place.eq_of_le_of_ne_top"
namespace FFLeg
p2m_open "AlgebraicCurve"

namespace FunctionFieldPull

variable {X Y Z : Scheme.{u}}

def pull [IrreducibleSpace X] [IrreducibleSpace Y] (f : X ⟶ Y)
    (h : f.base (genericPoint X) ⤳ genericPoint Y) : Y.functionField ⟶ X.functionField :=
  Y.presheaf.stalkSpecializes h ≫ f.stalkMap (genericPoint X)

section

variable [IrreducibleSpace X] [IrreducibleSpace Y] [IrreducibleSpace Z]

theorem pull_germ (f : X ⟶ Y) (h : f.base (genericPoint X) ⤳ genericPoint Y)
    (U : Y.Opens) (hU : genericPoint Y ∈ U) (s : Γ(Y, U)) :
    pull f h (Y.presheaf.germ U (genericPoint Y) hU s) =
      X.presheaf.germ (f ⁻¹ᵁ U) (genericPoint X) (h.mem_open U.isOpen hU) (f.app U s) := by
  simp only [pull, CommRingCat.comp_apply]
  rw [TopCat.Presheaf.germ_stalkSpecializes_apply, Scheme.Hom.germ_stalkMap_apply]

theorem pull_algebraMap (f : X ⟶ Y) (h : f.base (genericPoint X) ⤳ genericPoint Y) (x : X)
    (a : Y.presheaf.stalk (f.base x)) :
    pull f h (algebraMap (Y.presheaf.stalk (f.base x)) Y.functionField a) =
      algebraMap (X.presheaf.stalk x) X.functionField (f.stalkMap x a) := by
  simp only [pull, RingHom.algebraMap_toAlgebra, CommRingCat.comp_apply]
  rw [TopCat.Presheaf.stalkSpecializes_comp_apply (Y.presheaf)]
  have := Scheme.Hom.stalkSpecializes_stalkMap_apply f (genericPoint X) x
    ((genericPoint_spec X).specializes trivial) a
  convert this using 2

end

variable [IsIntegral X] [IsIntegral Y]

theorem pull_baseToFunctionField {K : Type u} [Field K] (f : X ⟶ Y)
    (h : f.base (genericPoint X) ⤳ genericPoint Y)
    (cX : X ⟶ Spec (CommRingCat.of K)) (cY : Y ⟶ Spec (CommRingCat.of K)) (hf : f ≫ cY = cX)
    (a : K) :
    pull f h (baseToFunctionField cY a) = baseToFunctionField cX a := by
  subst hf
  simp only [baseToFunctionField, RingHom.coe_comp, Function.comp_apply]
  change pull f h (Y.presheaf.germ ⊤ (genericPoint Y) trivial _) =
    X.presheaf.germ ⊤ (genericPoint X) trivial _
  rw [pull_germ]
  rfl

end FunctionFieldPull

theorem finite_of_isFractionRing_of_finite {A B K L : Type*} [CommRing A] [IsDomain A] [CommRing B] [IsDomain B]
    [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L] [IsFractionRing B L]
    (f : A →+* B) (hf : Function.Injective f) (hfin : f.Finite)
    (g : K →+* L) (hg : ∀ a, g (algebraMap A K a) = algebraMap B L (f a)) :
    letI := g.toAlgebra; Module.Finite K L := by
  letI algAB : Algebra A B := f.toAlgebra
  letI algKL : Algebra K L := g.toAlgebra
  letI algAL : Algebra A L := ((algebraMap B L).comp f).toAlgebra
  haveI : IsScalarTower A B L := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower A K L := IsScalarTower.of_algebraMap_eq (fun a => (hg a).symm)
  haveI : Module.Finite A B := hfin
  haveI : FaithfulSMul A B := (faithfulSMul_iff_algebraMap_injective A B).mpr hf
  haveI : Algebra.IsIntegral A B := Algebra.IsIntegral.of_finite A B
  haveI : Algebra.IsAlgebraic A B := Algebra.IsIntegral.isAlgebraic
  exact Module.Finite.of_isLocalization A B (Rₚ := K) (Sₚ := L) A⁰

private theorem _root_.ValuationSubring.ofPrime_eq_top_or_eq_self {F : Type*} [Field F] (A : ValuationSubring F)
    [IsPrincipalIdealRing ↥A] (P : Ideal ↥A) [hP : P.IsPrime] :
    A.ofPrime P = ⊤ ∨ A.ofPrime P = A := by
  by_cases hbot : P = ⊥
  · left; subst hbot; exact ValuationSubring.ofPrime_bot A
  · right
    have hmax : P.IsMaximal := IsPrime.to_maximal_ideal hbot
    have hPm : P = IsLocalRing.maximalIdeal ↥A := IsLocalRing.eq_maximalIdeal hmax
    revert hP
    rw [hPm]
    intro hP
    exact ValuationSubring.ofPrime_top A

p2m_alias "P2MW.S_AlgebraicCurve_CurveModel_exists_algHom_finiteAlong_pointEquivPlace_restrictAlong_of_isFinite.ValuationSubring.ofPrime_eq_top_or_eq_self" "ValuationSubring.ofPrime_eq_top_or_eq_self"

private theorem _root_.AlgebraicCurve.Place.eq_of_le_of_ne_top {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (S : ValuationSubring F) (h : v.toValuationSubring ≤ S) (hS : S ≠ ⊤) :
    v.toValuationSubring = S := by
  rcases ValuationSubring.ofPrime_eq_top_or_eq_self v.toValuationSubring
      (ValuationSubring.idealOfLE v.toValuationSubring S h) with h1 | h1
  · rw [ValuationSubring.ofPrime_idealOfLE] at h1; exact absurd h1 hS
  · rw [ValuationSubring.ofPrime_idealOfLE] at h1; exact h1.symm

p2m_alias "P2MW.S_AlgebraicCurve_CurveModel_exists_algHom_finiteAlong_pointEquivPlace_restrictAlong_of_isFinite.AlgebraicCurve.Place.eq_of_le_of_ne_top" "AlgebraicCurve.Place.eq_of_le_of_ne_top"
open FunctionFieldPull

section Leg

variable (k : Type) [Field k] [IsAlgClosed k]
  {L L' : Type} [Field L] [Field L'] [Algebra k L] [Algebra k L']
  (M : CurveModel k L) (M' : CurveModel k L')
  (d : M'.C ⟶ M.C) (hd : d ≫ M.toBase = M'.toBase)

theorem specializes_genericPoint (hsurj : Function.Surjective d.base) :
    d.base (genericPoint M'.C) ⤳ genericPoint M.C := by
  rw [specializes_iff_mem_closure]
  have h1 : d.base '' closure {genericPoint M'.C} ⊆ closure (d.base '' {genericPoint M'.C}) :=
    image_closure_subset_closure_image d.base.hom.continuous
  rw [(genericPoint_spec M'.C).def, Set.image_singleton] at h1
  have h2 : d.base '' (Set.univ : Set M'.C) = Set.univ := by
    rw [Set.image_univ, hsurj.range_eq]
  first
    | (rw [h2] at h1; exact h1 (Set.mem_univ _))
    | (rw [Set.top_eq_univ, h2] at h1; exact h1 (Set.mem_univ _))

def phi (hsurj : Function.Surjective d.base) : L →ₐ[k] L' :=
  { toRingHom := M'.ffEquiv.symm.toRingHom.comp
      ((pull d (specializes_genericPoint k M M' d hsurj)).hom.comp M.ffEquiv.toRingHom)
    commutes' := fun a => by
      show M'.ffEquiv.symm (pull d (specializes_genericPoint k M M' d hsurj) (M.ffEquiv (algebraMap k L a))) = algebraMap k L' a
      rw [M.ffEquiv_algebraMap, pull_baseToFunctionField d _ M'.toBase M.toBase hd, RingEquiv.symm_apply_eq,
        M'.ffEquiv_algebraMap] }

theorem phi_apply (hsurj : Function.Surjective d.base) (x : L) :
    phi k M M' d hd hsurj x = M'.ffEquiv.symm (pull d (specializes_genericPoint k M M' d hsurj) (M.ffEquiv x)) := rfl

theorem phi_germ (hsurj : Function.Surjective d.base)
    (U : M.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] [Nonempty (Scheme.Opens.toScheme (d ⁻¹ᵁ U))] (t : Γ(M.C, U)) :
    phi k M M' d hd hsurj (M.ffEquiv.symm (M.C.germToFunctionField U t)) =
      M'.ffEquiv.symm (M'.C.germToFunctionField (d ⁻¹ᵁ U) ((d.app U).hom t)) := by
  rw [phi_apply, RingEquiv.apply_symm_apply]
  congr 1
  exact pull_germ d (specializes_genericPoint k M M' d hsurj) U _ t

theorem finiteAlong_phi [IsFinite d] (hsurj : Function.Surjective d.base) : FiniteAlong k (phi k M M' d hd hsurj) := by
  classical

  obtain ⟨U, hUaff, hUη⟩ := M.finset_subset_affineOpen {genericPoint M.C}
  have hηU : genericPoint M.C ∈ U := hUη _ (Finset.mem_singleton_self _)
  haveI hU : Nonempty (Scheme.Opens.toScheme U) := ⟨⟨genericPoint M.C, hηU⟩⟩
  have hη'U : genericPoint M'.C ∈ d ⁻¹ᵁ U := (specializes_genericPoint k M M' d hsurj).mem_open U.isOpen hηU
  haveI hU' : Nonempty (Scheme.Opens.toScheme (d ⁻¹ᵁ U)) := ⟨⟨genericPoint M'.C, hη'U⟩⟩
  have hUaff' : IsAffineOpen (d ⁻¹ᵁ U) := hUaff.preimage d
  haveI : IsFractionRing Γ(M.C, U) M.C.functionField := functionField_isFractionRing_of_isAffineOpen M.C U hUaff
  haveI : IsFractionRing Γ(M'.C, d ⁻¹ᵁ U) M'.C.functionField := functionField_isFractionRing_of_isAffineOpen M'.C (d ⁻¹ᵁ U) hUaff'

  set g : M.C.functionField →+* M'.C.functionField := (pull d (specializes_genericPoint k M M' d hsurj)).hom with hg
  have hsq : ∀ a : Γ(M.C, U), g (algebraMap Γ(M.C, U) M.C.functionField a) =
      algebraMap Γ(M'.C, d ⁻¹ᵁ U) M'.C.functionField ((d.app U).hom a) := by
    intro a
    show pull d (specializes_genericPoint k M M' d hsurj) (M.C.germToFunctionField U a) = M'.C.germToFunctionField (d ⁻¹ᵁ U) ((d.app U).hom a)
    exact pull_germ d (specializes_genericPoint k M M' d hsurj) U _ a
  have hinj : Function.Injective (d.app U).hom := by
    intro a b hab
    have := congrArg (algebraMap Γ(M'.C, d ⁻¹ᵁ U) M'.C.functionField) hab
    rw [← hsq, ← hsq] at this
    exact IsFractionRing.injective Γ(M.C, U) M.C.functionField (g.injective this)
  have hfinKL := finite_of_isFractionRing_of_finite (d.app U).hom hinj (IsFinite.finite_app d U hUaff) g hsq

  letI : Algebra M.C.functionField M'.C.functionField := g.toAlgebra
  letI := algebraAlong (phi k M M' d hd hsurj)
  haveI : Module.Finite M.C.functionField M'.C.functionField := hfinKL
  exact Module.Finite.of_equiv_equiv M.ffEquiv.symm M'.ffEquiv.symm (by
    ext x
    show phi k M M' d hd hsurj (M.ffEquiv.symm x) = M'.ffEquiv.symm (g x)
    rw [phi_apply, RingEquiv.apply_symm_apply])

theorem isIntegral_phi [IsFinite d] (hsurj : Function.Surjective d.base) : (phi k M M' d hd hsurj).toRingHom.IsIntegral := by
  letI := algebraAlong (phi k M M' d hd hsurj)
  haveI : Module.Finite L L' := finiteAlong_phi k M M' d hd hsurj
  exact fun x => Algebra.IsIntegral.isIntegral x

theorem point_compat [IsFinite d] (hsurj : Function.Surjective d.base) (R : Place k L') :
    (M.pointEquivPlace.symm (R.restrictAlong (phi k M M' d hd hsurj) (isIntegral_phi k M M' d hd hsurj))).1 =
      (M'.pointEquivPlace.symm R).1 ≫ d := by
  classical
  set φ := phi k M M' d hd hsurj with hφ
  set hint := isIntegral_phi k M M' d hd hsurj

  set x' : closedPoints M'.C := M'.placeEquiv.symm R with hx'
  have hRx' : M'.placeOfPoint x' = R := by rw [hx', ← CurveModel.placeEquiv_apply, Equiv.apply_symm_apply]
  have hxcl : IsClosed ({d.base x'.1} : Set M.C) := by
    rw [← Set.image_singleton]
    exact d.isClosedMap _ x'.2
  set x : closedPoints M.C := ⟨d.base x'.1, hxcl⟩ with hx

  have hle : (M.placeOfPoint x).toValuationSubring ≤ (R.restrictAlong φ hint).toValuationSubring := by
    intro a ha
    have ha' : a ∈ (M.placeOfPoint x).toValuationSubring.toSubring := ha
    rw [← M.range_stalk_eq x] at ha'
    obtain ⟨s, rfl⟩ := RingHom.mem_range.mp ha'

    show (phi k M M' d hd hsurj) _ ∈ R.toValuationSubring
    rw [phi_apply]
    simp only [RingHom.coe_comp, RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, Function.comp_apply, RingEquiv.apply_symm_apply]
    rw [pull_algebraMap d (specializes_genericPoint k M M' d hsurj) x'.1 s, ← hRx']
    have : M'.ffEquiv.symm (algebraMap (M'.C.presheaf.stalk x'.1) M'.C.functionField (d.stalkMap x'.1 s)) ∈
        (M'.placeOfPoint x').toValuationSubring.toSubring := by
      rw [← M'.range_stalk_eq x']
      exact ⟨_, rfl⟩
    exact this
  have heq : M.placeOfPoint x = R.restrictAlong φ hint :=
    Place.ext (Place.eq_of_le_of_ne_top _ _ hle (R.restrictAlong φ hint).ne_top')

  apply ext_of_apply_closedPoint_eq M.toBase (M.pointEquivPlace.symm _).2
  · rw [Category.assoc, hd]; exact (M'.pointEquivPlace.symm R).2
  · have h1 : (M.pointEquivPlace.symm (R.restrictAlong φ hint)) = (pointEquivClosedPoint M.toBase).symm x := by
      show ((pointEquivClosedPoint M.toBase).trans M.placeEquiv).symm _ = _
      rw [Equiv.symm_trans_apply]
      congr 1
      rw [Equiv.symm_apply_eq, CurveModel.placeEquiv_apply]
      exact heq.symm
    have h2 : (M'.pointEquivPlace.symm R) = (pointEquivClosedPoint M'.toBase).symm x' := by
      show ((pointEquivClosedPoint M'.toBase).trans M'.placeEquiv).symm _ = _
      rw [Equiv.symm_trans_apply]
    rw [h1, h2]
    have e1 : (pointOfClosedPoint M.toBase x.1 x.2).base (IsLocalRing.closedPoint k) = x.1 := pointOfClosedPoint_apply _ _ _ _
    have e2 : (pointOfClosedPoint M'.toBase x'.1 x'.2).base (IsLocalRing.closedPoint k) = x'.1 := pointOfClosedPoint_apply _ _ _ _
    show (pointOfClosedPoint M.toBase x.1 x.2).base (IsLocalRing.closedPoint k) =
      d.base ((pointOfClosedPoint M'.toBase x'.1 x'.2).base (IsLocalRing.closedPoint k))
    rw [e1, e2]

end Leg

end AlgebraicCurve.FFLeg

open AlgebraicCurve.FFLeg

theorem solution
    (k : Type) [Field k] [IsAlgClosed k]
    {L L' : Type} [Field L] [Field L'] [Algebra k L] [Algebra k L']
    (M : CurveModel k L) (M' : CurveModel k L')
    (d : M'.C ⟶ M.C) (hd : d ≫ M.toBase = M'.toBase) [IsFinite d] (hsurj : Function.Surjective d.base) :
    ∃ (φ : L →ₐ[k] L') (hfin : FiniteAlong k φ) (hint : φ.toRingHom.IsIntegral),
      (∀ (U : M.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] [Nonempty (Scheme.Opens.toScheme (d ⁻¹ᵁ U))]
        (t : Γ(M.C, U)),
        φ (M.ffEquiv.symm (M.C.germToFunctionField U t)) =
          M'.ffEquiv.symm (M'.C.germToFunctionField (d ⁻¹ᵁ U) ((d.app U).hom t))) ∧
      ∀ R : Place k L',
        (M.pointEquivPlace.symm (R.restrictAlong φ hint)).1 = (M'.pointEquivPlace.symm R).1 ≫ d := by
  exact ⟨phi k M M' d hd hsurj, finiteAlong_phi k M M' d hd hsurj, isIntegral_phi k M M' d hd hsurj,
    fun U _ _ t => phi_germ k M M' d hd hsurj U t, fun R => point_compat k M M' d hd hsurj R⟩
