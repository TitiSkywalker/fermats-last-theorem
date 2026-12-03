import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_map_delta_eq_delta_map

set_option autoImplicit false
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_map_delta_eq_delta_map.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "cochainsFunctor cochainsMap cochainsMap_comp map π δ map_cochainsFunctor_shortExact"
namespace InfLes
p2m_open "groupCohomology"

variable {k G G' : Type} [CommRing k] [Group G] [Group G'] (π : G' →* G)

lemma cochainsMap_square {A B : Rep k G} {A' B' : Rep k G'} (f : A ⟶ B) (f' : A' ⟶ B')
    (φ : Rep.res π A ⟶ A') (ψ : Rep.res π B ⟶ B') (w : (Rep.resFunctor π).map f ≫ ψ = φ ≫ f') :
    (cochainsFunctor k G).map f ≫ cochainsMap π ψ = cochainsMap π φ ≫ (cochainsFunctor k G').map f' := by
  have h₁ : cochainsMap ((MonoidHom.id G).comp π) ((Rep.resFunctor π).map f ≫ ψ) =
      (cochainsFunctor k G).map f ≫ cochainsMap π ψ := cochainsMap_comp (MonoidHom.id G) π f ψ
  have h₂ : cochainsMap (π.comp (MonoidHom.id G')) ((Rep.resFunctor (MonoidHom.id G')).map φ ≫ f') =
      cochainsMap π φ ≫ (cochainsFunctor k G').map f' := cochainsMap_comp π (MonoidHom.id G') φ f'
  rw [← h₁, ← h₂, w]
  rfl

private noncomputable def _root_.groupCohomology.InfLes.hom {X : ShortComplex (Rep k G)} {X' : ShortComplex (Rep k G')}
    (φ₁ : Rep.res π X.X₁ ⟶ X'.X₁) (φ₂ : Rep.res π X.X₂ ⟶ X'.X₂) (φ₃ : Rep.res π X.X₃ ⟶ X'.X₃)
    (w₁ : (Rep.resFunctor π).map X.f ≫ φ₂ = φ₁ ≫ X'.f) (w₂ : (Rep.resFunctor π).map X.g ≫ φ₃ = φ₂ ≫ X'.g) :
    X.map (cochainsFunctor k G) ⟶ X'.map (cochainsFunctor k G') where
  τ₁ := cochainsMap π φ₁
  τ₂ := cochainsMap π φ₂
  τ₃ := cochainsMap π φ₃
  comm₁₂ := (cochainsMap_square π X.f X'.f φ₁ φ₂ w₁).symm
  comm₂₃ := (cochainsMap_square π X.g X'.g φ₂ φ₃ w₂).symm

p2m_export "groupCohomology.InfLes" "hom"
end groupCohomology.InfLes

open CategoryTheory _root_.groupCohomology _root_.P2MW.S_groupCohomology_map_delta_eq_delta_map.groupCohomology in

theorem solution
    {k G G' : Type} [CommRing k] [Group G] [Group G'] (π : G' →* G)
    {X : ShortComplex (Rep k G)} (hX : X.ShortExact) {X' : ShortComplex (Rep k G')} (hX' : X'.ShortExact)
    (φ₁ : Rep.res π X.X₁ ⟶ X'.X₁) (φ₂ : Rep.res π X.X₂ ⟶ X'.X₂) (φ₃ : Rep.res π X.X₃ ⟶ X'.X₃)
    (w₁ : (Rep.resFunctor π).map X.f ≫ φ₂ = φ₁ ≫ X'.f) (w₂ : (Rep.resFunctor π).map X.g ≫ φ₃ = φ₂ ≫ X'.g)
    (i j : ℕ) (hij : i + 1 = j) (y : groupCohomology X.X₃ i) :
    (groupCohomology.map π φ₁ j).hom ((groupCohomology.δ hX i j hij).hom y) =
      (groupCohomology.δ hX' i j hij).hom ((groupCohomology.map π φ₃ i).hom y) := by
  have h := HomologicalComplex.HomologySequence.δ_naturality (groupCohomology.InfLes.hom π φ₁ φ₂ φ₃ w₁ w₂)
    (map_cochainsFunctor_shortExact hX) (map_cochainsFunctor_shortExact hX') i j hij
  exact congrArg (fun F => F.hom y) h

end S_groupCohomology_map_delta_eq_delta_map
end P2MW

-- merged from Theorems/Thm_groupCohomology_map_delta_eq_delta_map.lean
section
set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.map_delta_eq_delta_map
    {k G G' : Type} [CommRing k] [Group G] [Group G'] (π : G' →* G)
    {X : ShortComplex (Rep k G)} (hX : X.ShortExact) {X' : ShortComplex (Rep k G')} (hX' : X'.ShortExact)
    (φ₁ : Rep.res π X.X₁ ⟶ X'.X₁) (φ₂ : Rep.res π X.X₂ ⟶ X'.X₂) (φ₃ : Rep.res π X.X₃ ⟶ X'.X₃)
    (w₁ : (Rep.resFunctor π).map X.f ≫ φ₂ = φ₁ ≫ X'.f) (w₂ : (Rep.resFunctor π).map X.g ≫ φ₃ = φ₂ ≫ X'.g)
    (i j : ℕ) (hij : i + 1 = j) (y : groupCohomology X.X₃ i) :
    (groupCohomology.map π φ₁ j).hom ((groupCohomology.δ hX i j hij).hom y) =
      (groupCohomology.δ hX' i j hij).hom ((groupCohomology.map π φ₃ i).hom y) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_map_delta_eq_delta_map.solution

end
