import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_natCard_H1_eq_natCard_H2_of_finite

set_option autoImplicit false

universe u

p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_natCard_H1_eq_natCard_H2_of_finite.groupCohomology"
open Rep.FiniteCyclicGroup

namespace groupCohomology
p2m_export "groupCohomology" "H2 H1"
namespace Herbrand
p2m_open "groupCohomology"

section HomologyCount
variable {R : Type} [Ring R]

private theorem natCard_ker_eq_natCard_homology_mul (S : ShortComplex (ModuleCat R)) [Finite S.X₂] :
    Nat.card (LinearMap.ker S.g.hom) = Nat.card S.homology * Nat.card (LinearMap.range S.f.hom) := by
  rw [Nat.card_congr S.moduleCatHomologyIso.toLinearEquiv.toEquiv]

  have h1 : Nat.card (LinearMap.ker S.g.hom)
      = Nat.card (LinearMap.ker S.g.hom ⧸ LinearMap.range S.moduleCatToCycles)
        * Nat.card (LinearMap.range S.moduleCatToCycles) :=
    AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup (LinearMap.range S.moduleCatToCycles).toAddSubgroup
  have h2 : Nat.card (LinearMap.range S.moduleCatToCycles) = Nat.card (LinearMap.range S.f.hom) := by
    refine Nat.card_congr (Equiv.ofBijective
      (fun x => ⟨(x.1 : S.X₂), ?_⟩) ⟨?_, ?_⟩)
    · obtain ⟨y, hy⟩ := x.2
      exact ⟨y, by rw [← hy]; rfl⟩
    · rintro ⟨x, hx⟩ ⟨y, hy⟩ h
      have h' := congrArg (fun z : LinearMap.range S.f.hom => (z : S.X₂)) h
      exact Subtype.ext (Subtype.ext h')
    · rintro ⟨x, y, rfl⟩
      exact ⟨⟨S.moduleCatToCycles y, y, rfl⟩, rfl⟩
  rw [h1, h2]
  rfl

end HomologyCount

section FiniteModule
variable {k G : Type} [CommRing k] [CommGroup G] [Fintype G] (A : Rep k G) (g : G)

private theorem natCard_eq_natCard_ker_mul_natCard_range {R : Type} [Ring R] {M N : Type*} [AddCommGroup M]
    [AddCommGroup N] [Module R M] [Module R N] (f : M →ₗ[R] N) :
    Nat.card M = Nat.card (LinearMap.ker f) * Nat.card (LinearMap.range f) := by
  rw [← Nat.card_congr f.quotKerEquivRange.toEquiv, mul_comm]
  exact AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup (LinearMap.ker f).toAddSubgroup

private theorem finite_homology_of_finite (S : ShortComplex (ModuleCat k)) [Finite S.X₂] :
    Finite S.homology := by
  haveI : Finite (LinearMap.ker S.g.hom ⧸ LinearMap.range S.moduleCatToCycles) :=
    Finite.of_surjective _ (Submodule.mkQ_surjective _)
  haveI : Finite S.moduleCatLeftHomologyData.H :=
    inferInstanceAs (Finite (LinearMap.ker S.g.hom ⧸ LinearMap.range S.moduleCatToCycles))
  exact Finite.of_equiv _ S.moduleCatHomologyIso.toLinearEquiv.toEquiv.symm

private theorem natCard_homology_normHomCompSub_eq [Finite A] :
    Nat.card (normHomCompSub A g).homology = Nat.card (subCompNormHom A g).homology := by
  haveI : Finite (normHomCompSub A g).X₂ := inferInstanceAs (Finite A)
  haveI : Finite (subCompNormHom A g).X₂ := inferInstanceAs (Finite A)
  set N : A →ₗ[k] A := A.norm.hom.toLinearMap
  set D : A →ₗ[k] A := (A.applyAsHom g - 𝟙 A).hom.toLinearMap
  have hS0 : Nat.card (LinearMap.ker D) = Nat.card (normHomCompSub A g).homology * Nat.card (LinearMap.range N) :=
    natCard_ker_eq_natCard_homology_mul (normHomCompSub A g)
  have hS1 : Nat.card (LinearMap.ker N) = Nat.card (subCompNormHom A g).homology * Nat.card (LinearMap.range D) :=
    natCard_ker_eq_natCard_homology_mul (subCompNormHom A g)
  have hD := natCard_eq_natCard_ker_mul_natCard_range D
  have hN := natCard_eq_natCard_ker_mul_natCard_range N
  have hpos : 0 < Nat.card (LinearMap.range N) * Nat.card (LinearMap.range D) :=
    Nat.mul_pos Nat.card_pos Nat.card_pos
  have key : Nat.card (normHomCompSub A g).homology * (Nat.card (LinearMap.range N) * Nat.card (LinearMap.range D))
      = Nat.card (subCompNormHom A g).homology * (Nat.card (LinearMap.range N) * Nat.card (LinearMap.range D)) := by
    calc _ = Nat.card (LinearMap.ker D) * Nat.card (LinearMap.range D) := by rw [hS0]; ring
      _ = Nat.card A := hD.symm
      _ = Nat.card (LinearMap.ker N) * Nat.card (LinearMap.range N) := hN
      _ = _ := by rw [hS1]; ring
  exact Nat.eq_of_mul_eq_mul_right hpos key

end FiniteModule

end groupCohomology.Herbrand

open groupCohomology.Herbrand

theorem solution
    {G : Type} [Group G] [Finite G] [IsCyclic G] (A : Rep ℤ G) [Finite A] :
    Finite (H1 A) ∧ Finite (H2 A) ∧ Nat.card (H1 A) = Nat.card (H2 A) := by
  classical
  letI : CommGroup G := IsCyclic.commGroup
  letI : Fintype G := Fintype.ofFinite G
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := G)
  haveI : Finite (normHomCompSub A g).X₂ := inferInstanceAs (Finite A)
  haveI : Finite (subCompNormHom A g).X₂ := inferInstanceAs (Finite A)
  have e1 := (Rep.FiniteCyclicGroup.groupCohomologyIsoOdd A g hg 1 (by decide)).toLinearEquiv.toEquiv
  have e2 := (Rep.FiniteCyclicGroup.groupCohomologyIsoEven A g hg 2 (by decide)).toLinearEquiv.toEquiv
  haveI := groupCohomology.Herbrand.finite_homology_of_finite (normHomCompSub A g)
  haveI := groupCohomology.Herbrand.finite_homology_of_finite (subCompNormHom A g)
  refine ⟨Finite.of_equiv _ e1.symm, Finite.of_equiv _ e2.symm, ?_⟩
  rw [Nat.card_congr e1, Nat.card_congr e2]
  exact (groupCohomology.Herbrand.natCard_homology_normHomCompSub_eq A g).symm

end S_groupCohomology_natCard_H1_eq_natCard_H2_of_finite
end P2MW

-- merged from Theorems/Thm_groupCohomology_natCard_H1_eq_natCard_H2_of_finite.lean
section
set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.natCard_H1_eq_natCard_H2_of_finite
    {G : Type} [Group G] [Finite G] [IsCyclic G] (A : Rep ℤ G) [Finite A] :
    Finite (H1 A) ∧ Finite (H2 A) ∧ Nat.card (H1 A) = Nat.card (H2 A) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_natCard_H1_eq_natCard_H2_of_finite.solution

end
