import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.Trace.Quotient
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_smul_algHom_eq_of_isInvariant_of_isDomain

set_option autoImplicit false

open MulSemiringAction Polynomial

namespace SecModG12

variable {A D R : Type} [CommRing A] [CommRing D] [Algebra A D] {G : Type} [Group G] [Finite G]
  [MulSemiringAction G D] [SMulCommClass G A D] [Algebra.IsInvariant A D G] [CommRing R] [IsDomain R] [Algebra A R]

theorem exists_smul_eq_apply (s s' : D →ₐ[A] R) (b : D) : ∃ g : G, s' b = s (g • b) := by
  classical
  cases nonempty_fintype G
  obtain ⟨p, hp⟩ := (Polynomial.mem_lifts _).1 (Algebra.IsInvariant.charpoly_mem_lifts A D G b)
  have h0 : Polynomial.aeval b p = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, hp]; exact eval_charpoly G b
  have h1 : Polynomial.aeval (s' b) p = 0 := by rw [Polynomial.aeval_algHom_apply, h0, map_zero]
  have hmap : p.map (algebraMap A R) = (charpoly G b).map (s : D →+* R) := by
    rw [← hp, Polynomial.map_map]
    congr 1
    ext a
    simp
  have h2 : Polynomial.aeval (s' b) p = ∏ g : G, (s' b - s (g • b)) := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, hmap, charpoly_eq, Polynomial.map_prod, Polynomial.eval_prod]
    refine Finset.prod_congr rfl fun g _ => ?_
    simp
  rw [h2, Finset.prod_eq_zero_iff] at h1
  obtain ⟨g, -, hg⟩ := h1
  exact ⟨g, sub_eq_zero.1 hg⟩

theorem core (s s' : D →ₐ[A] R) (hker : RingHom.ker (s' : D →+* R) = RingHom.ker (s : D →+* R)) :
    ∃ g : G, ∀ d : D, s' d = s (g • d) := by
  classical
  haveI hQ : (RingHom.ker (s : D →+* R)).IsPrime := RingHom.ker_isPrime _

  have hrange : (s' : D →+* R).range = (s : D →+* R).range := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨g, hg⟩ := exists_smul_eq_apply (G := G) s s' x
      exact ⟨g • x, hg.symm⟩
    · rintro ⟨x, rfl⟩
      obtain ⟨g, hg⟩ := exists_smul_eq_apply (G := G) s' s x
      exact ⟨g • x, hg.symm⟩
  let e : D ⧸ RingHom.ker (s : D →+* R) ≃+* (s : D →+* R).range := RingHom.quotientKerEquivRange (s : D →+* R)
  let e' : D ⧸ RingHom.ker (s' : D →+* R) ≃+* (s' : D →+* R).range := RingHom.quotientKerEquivRange (s' : D →+* R)
  let τ₀ : D ⧸ RingHom.ker (s : D →+* R) ≃+* D ⧸ RingHom.ker (s : D →+* R) :=
    ((Ideal.quotEquivOfEq hker.symm).trans e').trans ((RingEquiv.subringCongr hrange).trans e.symm)
  have he : ∀ x : D, (e (Ideal.Quotient.mk _ x) : R) = s x := fun x => rfl
  have hτ₀e : ∀ x : D, (e (τ₀ (Ideal.Quotient.mk _ x)) : R) = s' x := by
    intro x
    simp only [τ₀, RingEquiv.trans_apply, RingEquiv.apply_symm_apply]
    rfl
  have hτ₀_alg : ∀ a : A ⧸ (RingHom.ker (s : D →+* R)).under A,
      τ₀ (algebraMap _ (D ⧸ RingHom.ker (s : D →+* R)) a) = algebraMap _ (D ⧸ RingHom.ker (s : D →+* R)) a := by
    intro a
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective a
    apply e.injective
    apply Subtype.ext
    rw [Ideal.Quotient.algebraMap_mk_of_liesOver, hτ₀e, he, AlgHom.commutes, AlgHom.commutes]
  let τ : (D ⧸ RingHom.ker (s : D →+* R)) ≃ₐ[A ⧸ (RingHom.ker (s : D →+* R)).under A] (D ⧸ RingHom.ker (s : D →+* R)) :=
    AlgEquiv.ofRingEquiv (f := τ₀) hτ₀_alg
  obtain ⟨g, hg⟩ := Ideal.Quotient.stabilizerHom_surjective G ((RingHom.ker (s : D →+* R)).under A) (RingHom.ker (s : D →+* R)) τ
  refine ⟨(g : G), fun d => ?_⟩
  have h1 : τ (Ideal.Quotient.mk _ d) = Ideal.Quotient.mk _ ((g : G) • d) := by
    rw [← hg, Ideal.Quotient.stabilizerHom_apply]; rfl
  have h2 := congrArg (fun z => (e z : R)) h1
  rw [he] at h2
  rw [← h2]
  exact (hτ₀e d).symm

end SecModG12

theorem solution
    (A : Type) [CommRing A] (D : Type) [CommRing D] [Algebra A D]
    (G : Type) [Group G] [Finite G] [MulSemiringAction G D] [SMulCommClass G A D] [Algebra.IsInvariant A D G]
    (R : Type) [CommRing R] [IsDomain R] [Algebra A R]
    (s s' : D →ₐ[A] R) :
    ∃ g : G, ∀ d : D, s' d = s (g • d) := by
  classical
  haveI : (RingHom.ker (s : D →+* R)).IsPrime := RingHom.ker_isPrime _
  haveI : (RingHom.ker (s' : D →+* R)).IsPrime := RingHom.ker_isPrime _
  have hunder : (RingHom.ker (s : D →+* R)).under A = (RingHom.ker (s' : D →+* R)).under A := by
    ext a
    simp only [Ideal.under_def, Ideal.mem_comap, RingHom.mem_ker, RingHom.coe_coe, AlgHom.commutes]
  obtain ⟨g₀, hg₀⟩ := Algebra.IsInvariant.exists_smul_of_under_eq A D G
    (RingHom.ker (s : D →+* R)) (RingHom.ker (s' : D →+* R)) hunder

  let s₀ : D →ₐ[A] R := s.comp (MulSemiringAction.toAlgHom A D g₀⁻¹)
  have hs₀ : ∀ d : D, s₀ d = s (g₀⁻¹ • d) := fun d => rfl
  have hker : RingHom.ker (s' : D →+* R) = RingHom.ker (s₀ : D →+* R) := by
    rw [hg₀]
    ext d
    rw [Ideal.mem_pointwise_smul_iff_inv_smul_mem, RingHom.mem_ker, RingHom.mem_ker]
    rfl
  obtain ⟨g₁, hg₁⟩ := SecModG12.core (G := G) s₀ s' hker
  exact ⟨g₀⁻¹ * g₁, fun d => by rw [hg₁, hs₀, mul_smul]⟩

end S_AlgebraicGeometry_exists_smul_algHom_eq_of_isInvariant_of_isDomain
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_smul_algHom_eq_of_isInvariant_of_isDomain.lean
section
set_option autoImplicit false

theorem AlgebraicGeometry.exists_smul_algHom_eq_of_isInvariant_of_isDomain
    (A : Type) [CommRing A] (D : Type) [CommRing D] [Algebra A D]
    (G : Type) [Group G] [Finite G] [MulSemiringAction G D] [SMulCommClass G A D] [Algebra.IsInvariant A D G]
    (R : Type) [CommRing R] [IsDomain R] [Algebra A R]
    (s s' : D →ₐ[A] R) :
    ∃ g : G, ∀ d : D, s' d = s (g • d) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_smul_algHom_eq_of_isInvariant_of_isDomain.solution

end
