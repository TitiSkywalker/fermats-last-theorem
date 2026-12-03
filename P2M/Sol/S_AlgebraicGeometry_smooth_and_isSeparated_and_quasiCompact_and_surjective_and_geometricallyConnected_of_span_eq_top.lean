import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace PropLoc

scoped instance isZariskiLocalAtTarget_geometricallyConnected :
    IsZariskiLocalAtTarget @GeometricallyConnected :=
  GeometricallyConnected.eq_geometrically ▸ inferInstance

theorem of_span_eq_top (P : MorphismProperty Scheme.{u}) [IsZariskiLocalAtTarget P]
    {R : Type u} [CommRing R] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of R))
    {ι : Type u} (f : ι → R) (hf : Ideal.span (Set.range f) = ⊤)
    (h : ∀ i : ι,
      P (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i))))))) :
    P g :=
  IsZariskiLocalAtTarget.of_openCover
    (Scheme.affineOpenCoverOfSpanRangeEqTop (R := CommRingCat.of R) f hf).openCover
    fun i => h i

end PropLoc
p2m_reactivate "P2MW.S_AlgebraicGeometry_smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top.PropLoc"

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of R))
    {ι : Type u} (f : ι → R) (hf : Ideal.span (Set.range f) = ⊤)
    (h : ∀ i : ι,
      Smooth (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      IsSeparated (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      QuasiCompact (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      Surjective (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      GeometricallyConnected (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i))))))) :
    Smooth g ∧ IsSeparated g ∧ QuasiCompact g ∧ Surjective g ∧ GeometricallyConnected g :=
  ⟨PropLoc.of_span_eq_top @Smooth g f hf fun i => (h i).1,
    PropLoc.of_span_eq_top @IsSeparated g f hf fun i => (h i).2.1,
    PropLoc.of_span_eq_top @QuasiCompact g f hf fun i => (h i).2.2.1,
    PropLoc.of_span_eq_top @Surjective g f hf fun i => (h i).2.2.2.1,
    PropLoc.of_span_eq_top @GeometricallyConnected g f hf fun i => (h i).2.2.2.2⟩

end S_AlgebraicGeometry_smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top
    {R : Type u} [CommRing R] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of R))
    {ι : Type u} (f : ι → R) (hf : Ideal.span (Set.range f) = ⊤)
    (h : ∀ i : ι,
      Smooth (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      IsSeparated (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      QuasiCompact (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      Surjective (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i)))))) ∧
      GeometricallyConnected (pullback.snd g (Spec.map (CommRingCat.ofHom (algebraMap R (Localization.Away (f i))))))) :
    Smooth g ∧ IsSeparated g ∧ QuasiCompact g ∧ Surjective g ∧ GeometricallyConnected g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_smooth_and_isSeparated_and_quasiCompact_and_surjective_and_geometricallyConnected_of_span_eq_top.solution

end
