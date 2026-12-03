import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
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
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Constructions.ZeroObjects
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_existsUnique_specMap_algebraMap_away_comp_eq_of_sum_eq_one_of_orthogonal

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped BigOperators

universe u

theorem solution
    {S : Type u} [CommRing S] {m : ℕ} (ε : Fin m → S)
    (hε : ∀ k, IsIdempotentElem (ε k)) (hsum : ∑ k, ε k = 1) (horth : ∀ k l, k ≠ l → ε k * ε l = 0)
    {A : Scheme.{u}} (x : ∀ k, Spec (CommRingCat.of (Localization.Away (ε k))) ⟶ A) :
    ∃! y : Spec (CommRingCat.of S) ⟶ A,
      ∀ k, Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away (ε k)))) ≫ y = x k := by
  classical

  have hs : Ideal.span (Set.range ε) = ⊤ := by
    rw [Ideal.eq_top_iff_one, ← hsum]
    exact Ideal.sum_mem _ fun k _ => Ideal.subset_span ⟨k, rfl⟩
  let 𝒰 : (Spec (CommRingCat.of S)).OpenCover :=
    (Scheme.affineOpenCoverOfSpanRangeEqTop (R := CommRingCat.of S) ε hs).openCover
  have h𝒰f : ∀ k : Fin m, 𝒰.f k = Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away (ε k)))) := fun _ => rfl

  have hrange : ∀ (k : Fin m) (p : ↥(Spec (CommRingCat.of (Localization.Away (ε k))))),
      ε k ∉ ((Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away (ε k))))).base p).asIdeal := by
    intro k p
    have hmem : (Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away (ε k))))).base p ∈
        Set.range (PrimeSpectrum.comap (algebraMap S (Localization.Away (ε k)))) := ⟨p, rfl⟩
    rw [PrimeSpectrum.localization_away_comap_range (Localization.Away (ε k)) (ε k)] at hmem
    exact hmem

  have hempty : ∀ k l : Fin m, k ≠ l → IsEmpty ↥(pullback (𝒰.f k) (𝒰.f l)) := by
    intro k l hkl
    refine ⟨fun p => ?_⟩
    let q := (pullback.fst (𝒰.f k) (𝒰.f l) ≫ 𝒰.f k).base p
    have hk : ε k ∉ q.asIdeal := by
      show ε k ∉ ((𝒰.f k).base ((pullback.fst (𝒰.f k) (𝒰.f l)).base p)).asIdeal
      exact hrange k _
    have hl : ε l ∉ q.asIdeal := by
      have : q = (pullback.snd (𝒰.f k) (𝒰.f l) ≫ 𝒰.f l).base p := by
        show (pullback.fst (𝒰.f k) (𝒰.f l) ≫ 𝒰.f k).base p = _
        rw [pullback.condition]
      rw [this]
      show ε l ∉ ((𝒰.f l).base ((pullback.snd (𝒰.f k) (𝒰.f l)).base p)).asIdeal
      exact hrange l _
    have h0 : ε k * ε l ∈ q.asIdeal := by rw [horth k l hkl]; exact q.asIdeal.zero_mem
    exact (q.isPrime.mem_or_mem h0).elim hk hl

  have hf : ∀ k l : Fin m, pullback.fst (𝒰.f k) (𝒰.f l) ≫ x k = pullback.snd _ _ ≫ x l := by
    intro k l
    by_cases hkl : k = l
    · subst hkl
      exact congrArg (fun t => t ≫ x k) (fst_eq_snd_of_mono_eq (𝒰.f k))
    · haveI := hempty k l hkl
      exact Limits.IsInitial.hom_ext isInitialOfIsEmpty _ _
  refine ⟨Scheme.Cover.glueMorphisms 𝒰 x hf, fun k => Scheme.Cover.ι_glueMorphisms 𝒰 x hf k, ?_⟩
  intro y hy
  exact Scheme.Cover.hom_ext 𝒰 _ _ fun k => by
    rw [Scheme.Cover.ι_glueMorphisms]
    exact hy k

end S_AlgebraicGeometry_existsUnique_specMap_algebraMap_away_comp_eq_of_sum_eq_one_of_orthogonal
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_existsUnique_specMap_algebraMap_away_comp_eq_of_sum_eq_one_of_orthogonal.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry
open scoped BigOperators

universe u

theorem AlgebraicGeometry.existsUnique_specMap_algebraMap_away_comp_eq_of_sum_eq_one_of_orthogonal
    {S : Type u} [CommRing S] {m : ℕ} (ε : Fin m → S)
    (hε : ∀ k, IsIdempotentElem (ε k)) (hsum : ∑ k, ε k = 1) (horth : ∀ k l, k ≠ l → ε k * ε l = 0)
    {A : Scheme.{u}} (x : ∀ k, Spec (CommRingCat.of (Localization.Away (ε k))) ⟶ A) :
    ∃! y : Spec (CommRingCat.of S) ⟶ A,
      ∀ k, Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away (ε k)))) ≫ y = x k := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_existsUnique_specMap_algebraMap_away_comp_eq_of_sum_eq_one_of_orthogonal.solution

end
