import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.SpreadingOut
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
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
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Spec_exists_forall_away_specMap_comp_eq_of_atPrime_specMap_comp_eq

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    {A : Type} [CommRing A] [IsNoetherianRing A] (𝔭 : Ideal A) [𝔭.IsPrime]
    (L : Type) [CommRing L] [Algebra A L] [IsLocalization.AtPrime L 𝔭]
    {X : Scheme.{0}} (y y' : Spec (CommRingCat.of A) ⟶ X)
    (h : Spec.map (CommRingCat.ofHom (algebraMap A L)) ≫ y = Spec.map (CommRingCat.ofHom (algebraMap A L)) ≫ y') :
    ∃ f : A, f ∉ 𝔭 ∧ ∀ (Af : Type) [CommRing Af] [Algebra A Af] [IsLocalization.Away f Af],
      Spec.map (CommRingCat.ofHom (algebraMap A Af)) ≫ y = Spec.map (CommRingCat.ofHom (algebraMap A Af)) ≫ y' := by
  classical
  let x : ↥(Spec (CommRingCat.of A)) := (⟨𝔭, ‹𝔭.IsPrime›⟩ : PrimeSpectrum A)

  letI : Algebra A ↑((Spec (CommRingCat.of A)).presheaf.stalk x) := StructureSheaf.stalkAlgebra A x
  haveI : IsLocalization.AtPrime (↑((Spec (CommRingCat.of A)).presheaf.stalk x)) 𝔭 :=
    StructureSheaf.IsLocalization.to_stalk A x
  let e : L ≃ₐ[A] ↑((Spec (CommRingCat.of A)).presheaf.stalk x) := IsLocalization.algEquiv 𝔭.primeCompl _ _
  let ι₂ : CommRingCat.of L ⟶ (Spec (CommRingCat.of A)).presheaf.stalk x := CommRingCat.ofHom e.toRingHom
  have hto : StructureSheaf.toStalk A x = CommRingCat.ofHom (algebraMap A L) ≫ ι₂ := by
    ext a
    show algebraMap A _ a = e (algebraMap A L a)
    rw [AlgEquiv.commutes]
  have hstalk : (Spec (CommRingCat.of A)).fromSpecStalk x ≫ y = (Spec (CommRingCat.of A)).fromSpecStalk x ≫ y' := by
    have e0 : (Spec (CommRingCat.of A)).fromSpecStalk x =
        Spec.map ι₂ ≫ Spec.map (CommRingCat.ofHom (algebraMap A L)) := by
      rw [Spec.fromSpecStalk_eq', ← Spec.map_comp]
      exact congrArg Spec.map hto
    rw [e0, Category.assoc, Category.assoc, h]
  obtain ⟨U, hxU, hU⟩ := spread_out_unique_of_isGermInjective' y y' hstalk

  obtain ⟨V, hV, hxf, hfU⟩ := PrimeSpectrum.isBasis_basic_opens.exists_subset_of_mem_open hxU U.isOpen
  obtain ⟨W, ⟨f, rfl⟩, rfl⟩ := hV
  refine ⟨f, (PrimeSpectrum.mem_basicOpen (R := A) f x).mp hxf, ?_⟩
  intro Af _ _ _
  have hrange : Set.range ⇑(Spec.map (CommRingCat.ofHom (algebraMap A Af))) ⊆ Set.range ⇑U.ι := by
    rw [Scheme.Opens.range_ι]
    intro q hq
    apply hfU
    have : Set.range ⇑(Spec.map (CommRingCat.ofHom (algebraMap A Af))) = (PrimeSpectrum.basicOpen f : Set (PrimeSpectrum A)) := by
      show Set.range (PrimeSpectrum.comap (algebraMap A Af)) = _
      exact PrimeSpectrum.localization_away_comap_range Af f
    rw [this] at hq
    exact hq
  have hfac := IsOpenImmersion.lift_fac U.ι (Spec.map (CommRingCat.ofHom (algebraMap A Af))) hrange
  rw [← hfac, Category.assoc, hU, ← Category.assoc]

end S_AlgebraicGeometry_Spec_exists_forall_away_specMap_comp_eq_of_atPrime_specMap_comp_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Spec_exists_forall_away_specMap_comp_eq_of_atPrime_specMap_comp_eq.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Spec.exists_forall_away_specMap_comp_eq_of_atPrime_specMap_comp_eq
    {A : Type} [CommRing A] [IsNoetherianRing A] (𝔭 : Ideal A) [𝔭.IsPrime]
    (L : Type) [CommRing L] [Algebra A L] [IsLocalization.AtPrime L 𝔭]
    {X : Scheme.{0}} (y y' : Spec (CommRingCat.of A) ⟶ X)
    (h : Spec.map (CommRingCat.ofHom (algebraMap A L)) ≫ y = Spec.map (CommRingCat.ofHom (algebraMap A L)) ≫ y') :
    ∃ f : A, f ∉ 𝔭 ∧ ∀ (Af : Type) [CommRing Af] [Algebra A Af] [IsLocalization.Away f Af],
      Spec.map (CommRingCat.ofHom (algebraMap A Af)) ≫ y = Spec.map (CommRingCat.ofHom (algebraMap A Af)) ≫ y' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Spec_exists_forall_away_specMap_comp_eq_of_atPrime_specMap_comp_eq.solution

end
