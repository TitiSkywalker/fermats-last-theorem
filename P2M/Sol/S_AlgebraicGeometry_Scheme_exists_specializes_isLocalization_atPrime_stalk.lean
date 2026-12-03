import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_specializes_isLocalization_atPrime_stalk

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {X : Scheme.{u}} (y : X) (P : Ideal (X.presheaf.stalk y)) [P.IsPrime] :
    ∃ (x : X) (h : x ⤳ y),
      letI := (X.presheaf.stalkSpecializes h).hom.toAlgebra
      IsLocalization.AtPrime (X.presheaf.stalk x) P := by
  classical
  obtain ⟨_, ⟨U, hU, rfl⟩, hyU, -⟩ :=
    X.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ y) isOpen_univ
  letI algy := X.presheaf.algebra_section_stalk ⟨y, hyU⟩
  have hLy := hU.isLocalization_stalk ⟨y, hyU⟩
  set q := hU.primeIdealOf ⟨y, hyU⟩ with hq

  let p₀ : PrimeSpectrum Γ(X, U) := ⟨P.comap (X.presheaf.germ U y hyU).hom, Ideal.comap_isPrime _ _⟩
  have hPle : P ≤ IsLocalRing.maximalIdeal (X.presheaf.stalk y) := IsLocalRing.le_maximalIdeal (Ideal.IsPrime.ne_top inferInstance)
  have hp₀q : p₀ ≤ q := by
    intro a ha
    have ha' : (X.presheaf.germ U y hyU).hom a ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk y) := hPle ha
    have := (@IsLocalization.AtPrime.to_map_mem_maximal_iff _ _ (X.presheaf.stalk y) _ _ q.asIdeal _ hLy a _).mp ha'
    exact this

  let x : X := hU.fromSpec.base p₀
  have hxU : x ∈ (U : Set X) := by
    rw [← hU.range_fromSpec]; exact ⟨p₀, rfl⟩
  have hyq : hU.fromSpec.base q = y := hU.fromSpec_primeIdealOf ⟨y, hyU⟩
  have h : x ⤳ y := by
    rw [← hyq]
    exact ((PrimeSpectrum.le_iff_specializes p₀ q).mp hp₀q).map hU.fromSpec.base.hom.continuous
  refine ⟨x, h, ?_⟩

  have hLx : @IsLocalization.AtPrime _ _ (X.presheaf.stalk x) _ (X.presheaf.algebra_section_stalk ⟨x, hxU⟩) p₀.asIdeal _ :=
    hU.isLocalization_stalk' p₀ hxU
  letI algx := X.presheaf.algebra_section_stalk ⟨x, hxU⟩
  letI := (X.presheaf.stalkSpecializes h).hom.toAlgebra
  have htower : ∀ a : Γ(X, U), algebraMap (X.presheaf.stalk y) (X.presheaf.stalk x) (algebraMap Γ(X, U) (X.presheaf.stalk y) a) =
      algebraMap Γ(X, U) (X.presheaf.stalk x) a := by
    intro a
    change (X.presheaf.stalkSpecializes h).hom ((X.presheaf.germ U y hyU).hom a) = (X.presheaf.germ U x hxU).hom a
    rw [← CommRingCat.comp_apply, TopCat.Presheaf.germ_stalkSpecializes]
  haveI : IsScalarTower Γ(X, U) (X.presheaf.stalk y) (X.presheaf.stalk x) := IsScalarTower.of_algebraMap_eq (fun a => (htower a).symm)
  have hcompl : q.asIdeal.primeCompl ≤ p₀.asIdeal.primeCompl := fun s hs hs' => hs (hp₀q hs')
  have hN := IsLocalization.isLocalization_of_submonoid_le (S := X.presheaf.stalk y) (T := X.presheaf.stalk x)
    q.asIdeal.primeCompl p₀.asIdeal.primeCompl hcompl

  refine @IsLocalization.of_le _ _ _ (X.presheaf.stalk x) _ _ hN P.primeCompl ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩
    exact ha
  · intro z hz
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective q.asIdeal.primeCompl z
    dsimp only at hz ⊢

    have ha : a ∉ p₀.asIdeal := by
      intro ha
      apply hz
      rw [IsLocalization.mk'_eq_mul_mk'_one]
      exact Ideal.mul_mem_right _ _ ha
    have hs : (s : Γ(X, U)) ∉ p₀.asIdeal := fun hs => s.2 (hp₀q hs)

    have hspec := IsLocalization.mk'_spec (X.presheaf.stalk y) a s
    have himg : algebraMap (X.presheaf.stalk y) (X.presheaf.stalk x) (IsLocalization.mk' (X.presheaf.stalk y) a s) *
        algebraMap Γ(X, U) (X.presheaf.stalk x) s = algebraMap Γ(X, U) (X.presheaf.stalk x) a := by
      rw [← htower s, ← map_mul, hspec, htower]
    have hua : IsUnit (algebraMap Γ(X, U) (X.presheaf.stalk x) a) :=
      (@IsLocalization.AtPrime.isUnit_to_map_iff _ _ (X.presheaf.stalk x) _ _ p₀.asIdeal _ hLx a).mpr ha
    rw [← himg] at hua
    exact isUnit_of_mul_isUnit_left hua

end S_AlgebraicGeometry_Scheme_exists_specializes_isLocalization_atPrime_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_specializes_isLocalization_atPrime_stalk.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.exists_specializes_isLocalization_atPrime_stalk
    {X : Scheme.{u}} (y : X) (P : Ideal (X.presheaf.stalk y)) [P.IsPrime] :
    ∃ (x : X) (h : x ⤳ y),
      letI := (X.presheaf.stalkSpecializes h).hom.toAlgebra
      IsLocalization.AtPrime (X.presheaf.stalk x) P := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_specializes_isLocalization_atPrime_stalk.solution

end
