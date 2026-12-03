import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_RelCartier
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_isInvertible_and_isInvertible_of_mul_of_sup_eq_top

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace T7COPRIME

p2m_open "AlgebraicGeometry.Scheme.IdealSheafData"

variable {X : Scheme.{u}}

theorem mem_basicOpen_of_notMem {W : X.affineOpens} {x : X} (hxW : x ∈ (W : X.Opens))
    (b : Γ(X, W)) (hb : b ∉ (W.2.primeIdealOf ⟨x, hxW⟩).asIdeal) : x ∈ X.basicOpen b := by
  have h2 : W.2.primeIdealOf ⟨x, hxW⟩ ∈ PrimeSpectrum.basicOpen b :=
    (PrimeSpectrum.mem_basicOpen _ _).mpr hb
  rw [← W.2.fromSpec_preimage_basicOpen] at h2
  have h3 : W.2.fromSpec (W.2.primeIdealOf ⟨x, hxW⟩) ∈ X.basicOpen b := h2
  rwa [W.2.fromSpec_primeIdealOf] at h3

theorem at_affine {I J : X.IdealSheafData} {x : X} (W : X.affineOpens) (hxW : x ∈ (W : X.Opens))
    (g : Γ(X, W)) (hg : g ∈ nonZeroDivisors Γ(X, W))
    (hmul : I.ideal W * J.ideal W = Ideal.span {g}) (hsup : I.ideal W ⊔ J.ideal W = ⊤) :
    ∃ (U' : X.affineOpens) (f' : Γ(X, U')), x ∈ X.basicOpen f' ∧
      ∃ g' ∈ nonZeroDivisors Γ(X, X.affineBasicOpen f'),
        I.ideal (X.affineBasicOpen f') = Ideal.span {g'} := by

  have key : ∀ (b : Γ(X, W)), b ∉ (W.2.primeIdealOf ⟨x, hxW⟩).asIdeal →
      (b ∈ J.ideal W ∨ b ∈ I.ideal W) →
      ∃ (U' : X.affineOpens) (f' : Γ(X, U')), x ∈ X.basicOpen f' ∧
        ∃ g' ∈ nonZeroDivisors Γ(X, X.affineBasicOpen f'),
          I.ideal (X.affineBasicOpen f') = Ideal.span {g'} := by
    intro b hb𝔭 hb
    have hle : (X.affineBasicOpen b : X.Opens) ≤ W := X.basicOpen_le b
    letI := W.2.isLocalization_basicOpen b
    have hunit : IsUnit ((X.presheaf.map (homOfLE hle).op).hom b) :=
      IsLocalization.Away.algebraMap_isUnit (S := Γ(X, X.basicOpen b)) b
    refine ⟨W, b, mem_basicOpen_of_notMem hxW b hb𝔭, ?_⟩
    rcases hb with hbJ | hbI
    ·
      refine ⟨(X.presheaf.map (homOfLE hle).op).hom g, ?_, ?_⟩
      · exact IsLocalization.nonZeroDivisors_le_comap (M := .powers b)
          (S := Γ(X, X.basicOpen b)) hg
      · have hJtop : (J.ideal W).map (X.presheaf.map (homOfLE hle).op).hom = ⊤ :=
          Ideal.eq_top_of_isUnit_mem _ (Ideal.mem_map_of_mem _ hbJ) hunit
        have hIJ : ((I.ideal W).map (X.presheaf.map (homOfLE hle).op).hom) *
            ((J.ideal W).map (X.presheaf.map (homOfLE hle).op).hom)
              = Ideal.span {(X.presheaf.map (homOfLE hle).op).hom g} := by
          rw [← Ideal.map_mul, hmul, Ideal.map_span, Set.image_singleton]
        rw [← I.map_ideal hle, ← hIJ, hJtop, Ideal.mul_top]
        rfl
    ·
      refine ⟨1, one_mem _, ?_⟩
      rw [← I.map_ideal hle, Ideal.span_singleton_one]
      exact Ideal.eq_top_of_isUnit_mem _ (Ideal.mem_map_of_mem _ hbI) hunit
  by_cases hJ : J.ideal W ≤ (W.2.primeIdealOf ⟨x, hxW⟩).asIdeal
  · have hI : ¬ I.ideal W ≤ (W.2.primeIdealOf ⟨x, hxW⟩).asIdeal := by
      intro hI
      have : I.ideal W ⊔ J.ideal W ≤ (W.2.primeIdealOf ⟨x, hxW⟩).asIdeal := sup_le hI hJ
      rw [hsup, top_le_iff] at this
      exact (W.2.primeIdealOf ⟨x, hxW⟩).isPrime.ne_top this
    obtain ⟨a, haI, ha𝔭⟩ := SetLike.not_le_iff_exists.mp hI
    exact key a ha𝔭 (Or.inr haI)
  · obtain ⟨b, hbJ, hb𝔭⟩ := SetLike.not_le_iff_exists.mp hJ
    exact key b hb𝔭 (Or.inl hbJ)

theorem left {I J : X.IdealSheafData} (hIJ : (I * J).IsInvertible) (hcop : I ⊔ J = ⊤) :
    I.IsInvertible := by
  intro x
  obtain ⟨U, f, hxf, g, hg, hg'⟩ := hIJ x
  refine at_affine (J := J) (X.affineBasicOpen f) hxf g hg ?_ ?_
  · rw [← hg', ideal_mul, Pi.mul_apply]
  · have := congrArg (fun K : X.IdealSheafData => K.ideal (X.affineBasicOpen f)) hcop
    simpa [ideal_sup, ideal_top] using this

theorem main {I J : X.IdealSheafData} (hIJ : (I * J).IsInvertible) (hcop : I ⊔ J = ⊤) :
    I.IsInvertible ∧ J.IsInvertible :=
  ⟨left hIJ hcop, left (by rwa [mul_comm]) (by rwa [sup_comm])⟩

end T7COPRIME

theorem solution
    {X : Scheme.{u}} {I J : X.IdealSheafData} (hIJ : (I * J).IsInvertible) (hcop : I ⊔ J = ⊤) :
    I.IsInvertible ∧ J.IsInvertible :=
  T7COPRIME.main hIJ hcop
