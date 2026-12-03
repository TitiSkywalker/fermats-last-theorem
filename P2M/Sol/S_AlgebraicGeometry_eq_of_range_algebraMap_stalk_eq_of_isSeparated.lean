import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Separated
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Over.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.AlgebraicGeometry IsLocalRing"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp Scheme.fromSpecStalk_closedPoint Scheme.Hom Scheme.SpecMap_stalkSpecializes_fromSpecStalk Spec IsIntegral Spec.map Scheme ext_of_isDominant IsSeparated Spec_closedPoint IsDominant Scheme.Hom.comp_apply"
namespace PointsByLocalRingsAux
p2m_open "AlgebraicGeometry"

variable {X : Scheme.{u}} [IsIntegral X]

theorem algebraMap_stalk_functionField_eq (x : X) :
    algebraMap (X.presheaf.stalk x) X.functionField =
      (X.presheaf.stalkSpecializes (genericPoint_specializes x)).hom := rfl

noncomputable def toSpecStalk (x : X) : Spec X.functionField ⟶ Spec (X.presheaf.stalk x) :=
  Spec.map (X.presheaf.stalkSpecializes (genericPoint_specializes x))

theorem toSpecStalk_fromSpecStalk (x : X) :
    toSpecStalk x ≫ X.fromSpecStalk x = X.fromSpecStalk (genericPoint X) :=
  Scheme.SpecMap_stalkSpecializes_fromSpecStalk _

scoped instance isDominant_toSpecStalk (x : X) : IsDominant (toSpecStalk x) := by
  classical
  refine ⟨fun q => ?_⟩

  let p₀ : Spec X.functionField := closedPoint X.functionField
  let g : Spec (X.presheaf.stalk x) := ⟨⊥, Ideal.isPrime_bot⟩
  have hinj : Function.Injective (algebraMap (X.presheaf.stalk x) X.functionField) :=
    IsFractionRing.injective _ _
  have hg : (toSpecStalk x).base p₀ = g := by
    apply PrimeSpectrum.ext
    change Ideal.comap (X.presheaf.stalkSpecializes (genericPoint_specializes x)).hom p₀.asIdeal = ⊥
    have hp₀ : p₀.asIdeal = ⊥ := by
      change IsLocalRing.maximalIdeal X.functionField = ⊥
      exact IsLocalRing.maximalIdeal_eq_bot
    rw [hp₀, ← algebraMap_stalk_functionField_eq]
    exact Ideal.comap_bot_of_injective _ hinj
  have hmem : g ∈ Set.range (toSpecStalk x).base := ⟨p₀, hg⟩
  have hgq : g ⤳ q := (PrimeSpectrum.le_iff_specializes g q).mp (show g.asIdeal ≤ q.asIdeal from bot_le)
  exact closure_mono (Set.singleton_subset_iff.mpr hmem) (specializes_iff_mem_closure.mp hgq)

end AlgebraicGeometry.PointsByLocalRingsAux
p2m_reactivate "P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.AlgebraicGeometry P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.AlgebraicGeometry.PointsByLocalRingsAux"
p2m_reactivate "P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.AlgebraicGeometry"

open AlgebraicGeometry.PointsByLocalRingsAux in
theorem solution
    {X : Scheme.{u}} [IsIntegral X] [X.IsSeparated] (x y : X)
    (h : (algebraMap (X.presheaf.stalk x) X.functionField).range =
      (algebraMap (X.presheaf.stalk y) X.functionField).range) :
    x = y := by
  classical
  set K := X.functionField with hK
  set R := X.presheaf.stalk x with hR
  set R' := X.presheaf.stalk y with hR'
  have hinjx : Function.Injective (algebraMap R K) := IsFractionRing.injective _ _
  have hinjy : Function.Injective (algebraMap R' K) := IsFractionRing.injective _ _

  let ex : R ≃+* (algebraMap R K).range :=
    RingEquiv.ofBijective (algebraMap R K).rangeRestrict
      ⟨fun a b hab => hinjx (congrArg Subtype.val hab), RingHom.rangeRestrict_surjective _⟩
  let ey : R' ≃+* (algebraMap R' K).range :=
    RingEquiv.ofBijective (algebraMap R' K).rangeRestrict
      ⟨fun a b hab => hinjy (congrArg Subtype.val hab), RingHom.rangeRestrict_surjective _⟩
  let e : R ≃+* R' := ex.trans ((RingEquiv.subringCongr h).trans ey.symm)
  have hey : ∀ s : (algebraMap R' K).range, algebraMap R' K (ey.symm s) = (s : K) := by
    intro s
    have h1 : ((ey (ey.symm s) : (algebraMap R' K).range) : K) = algebraMap R' K (ey.symm s) := rfl
    rw [← h1, RingEquiv.apply_symm_apply]
  have he : ∀ r : R, algebraMap R' K (e r) = algebraMap R K r := by
    intro r
    change algebraMap R' K (ey.symm (RingEquiv.subringCongr h (ex r))) = _
    rw [hey]
    rfl
  have he' : ∀ r' : R', algebraMap R K (e.symm r') = algebraMap R' K r' := by
    intro r'
    conv_rhs => rw [← e.apply_symm_apply r']
    rw [he]

  let ε : R' ⟶ R := CommRingCat.ofHom e.symm.toRingHom
  haveI : IsLocalHom ε.hom := by
    change IsLocalHom e.symm.toRingHom
    exact isLocalHom_of_leftInverse (g := e.toRingHom) (fun r' => e.apply_symm_apply r')
  let f : Spec R ⟶ X := X.fromSpecStalk x
  let g : Spec R ⟶ X := Spec.map ε ≫ X.fromSpecStalk y

  have hε : ε ≫ X.presheaf.stalkSpecializes (genericPoint_specializes x) =
      X.presheaf.stalkSpecializes (genericPoint_specializes y) := by
    ext r'
    change (X.presheaf.stalkSpecializes (genericPoint_specializes x)).hom (e.symm r') =
      (X.presheaf.stalkSpecializes (genericPoint_specializes y)).hom r'
    rw [← algebraMap_stalk_functionField_eq, ← algebraMap_stalk_functionField_eq]
    exact he' r'
  have hU : toSpecStalk x ≫ f = toSpecStalk x ≫ g := by
    change toSpecStalk x ≫ X.fromSpecStalk x = toSpecStalk x ≫ (Spec.map ε ≫ X.fromSpecStalk y)
    rw [toSpecStalk_fromSpecStalk, ← Category.assoc, toSpecStalk, ← Spec.map_comp, hε]
    exact (Scheme.SpecMap_stalkSpecializes_fromSpecStalk _).symm
  have hfg : f = g := ext_of_isDominant (toSpecStalk x) hU

  have hx : f (closedPoint R) = x := Scheme.fromSpecStalk_closedPoint
  have hy : g (closedPoint R) = y := by
    change (Spec.map ε ≫ X.fromSpecStalk y) (closedPoint R) = y
    rw [Scheme.Hom.comp_apply, Spec_closedPoint]
    exact Scheme.fromSpecStalk_closedPoint
  rw [← hx, hfg, hy]

end S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.lean
section
open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.eq_of_range_algebraMap_stalk_eq_of_isSeparated
    {X : Scheme.{u}} [IsIntegral X] [X.IsSeparated] (x y : X)
    (h : (algebraMap (X.presheaf.stalk x) X.functionField).range =
      (algebraMap (X.presheaf.stalk y) X.functionField).range) :
    x = y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.solution

end
