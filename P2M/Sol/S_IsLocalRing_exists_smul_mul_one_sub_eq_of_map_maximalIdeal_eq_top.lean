import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace RED1c

theorem isUnit_of_forall_maximal_not_mem {L : Type*} [CommRing L] (x : L)
    (h : ∀ M : Ideal L, M.IsMaximal → x ∉ M) : IsUnit x := by
  by_contra hx
  have hne : Ideal.span {x} ≠ ⊤ := by
    intro htop
    exact hx (Ideal.span_singleton_eq_top.mp htop)
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hne
  exact h M hM (hle (Ideal.subset_span rfl))

theorem isUnit_algebraMap_of_map_maximalIdeal_eq_top
    {R : Type} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [IsLocalRing R]
    {L : Type} [CommRing L] [Algebra R L]
    (hgen : Ideal.map (algebraMap R L) (IsLocalRing.maximalIdeal R) = ⊤) {d : R} (hd : d ≠ 0) :
    IsUnit (algebraMap R L d) := by
  apply isUnit_of_forall_maximal_not_mem
  intro M hM hdM

  let P : Ideal R := M.comap (algebraMap R L)
  haveI : P.IsPrime := Ideal.comap_isPrime _ _
  have hPne : P ≠ IsLocalRing.maximalIdeal R := by
    intro hP
    apply hM.ne_top
    rw [eq_top_iff, ← hgen, Ideal.map_le_iff_le_comap, ← hP]
  have hPbot : P = ⊥ := by
    by_contra hne
    exact hPne (IsLocalRing.eq_maximalIdeal (Ideal.IsPrime.isMaximal inferInstance hne))
  have : d ∈ P := hdM
  rw [hPbot, Ideal.mem_bot] at this
  exact hd this

theorem algebraMap_away_surjective {H : Type*} [CommRing H] {e : H} (he : IsIdempotentElem e)
    (L : Type*) [CommRing L] [Algebra H L] [IsLocalization.Away (1 - e) L] :
    Function.Surjective (algebraMap H L) := by
  intro w
  obtain ⟨⟨h, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers (1 - e)) w

  have h1e : IsIdempotentElem (1 - e) := he.one_sub
  obtain ⟨n, hn⟩ := (Submonoid.mem_powers_iff _ _).mp s.2
  have hs1 : algebraMap H L s = 1 := by
    have hu : IsUnit (algebraMap H L (1 - e)) := IsLocalization.Away.algebraMap_isUnit (1 - e)
    have hid : IsIdempotentElem (algebraMap H L (1 - e)) := h1e.map (algebraMap H L)
    have h11 : algebraMap H L (1 - e) = 1 := by
      obtain ⟨u, hu'⟩ := hu
      have := hid.eq
      rw [← hu'] at this ⊢
      have h2 : (u : L) * u * ↑u⁻¹ = u * ↑u⁻¹ := by rw [this]
      rw [mul_assoc, Units.mul_inv, mul_one] at h2
      exact h2
    rw [← hn, map_pow, h11, one_pow]
  refine ⟨h, ?_⟩
  show algebraMap H L h = IsLocalization.mk' L h s
  rw [IsLocalization.eq_mk'_iff_mul_eq, hs1, mul_one]

end RED1c

open RED1c in
theorem solution
    (R : Type) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [IsLocalRing R]
    (H : Type) [CommRing H] [Algebra R H] (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e) := by
  intro d hd y
  set L := Localization.Away (1 - e)
  have hu : IsUnit (algebraMap R L d) := isUnit_algebraMap_of_map_maximalIdeal_eq_top hgen hd
  obtain ⟨u, hu'⟩ := hu

  obtain ⟨z, hz⟩ := algebraMap_away_surjective he L (↑u⁻¹ * algebraMap H L y)
  refine ⟨z, ?_⟩

  have hdz : algebraMap H L (d • z) = algebraMap H L y := by
    rw [Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply, ← hu', hz, ← mul_assoc, Units.mul_inv,
      one_mul]
  have hker : algebraMap H L (d • z - y) = 0 := by rw [map_sub, hdz, sub_self]
  obtain ⟨⟨m, hm⟩, hm0⟩ := (IsLocalization.map_eq_zero_iff (Submonoid.powers (1 - e)) L _).mp hker
  obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hm

  have h1e : IsIdempotentElem (1 - e) := he.one_sub
  have hkill : (1 - e) * (d • z - y) = 0 := by
    have hm0' : (1 - e) ^ n * (d • z - y) = 0 := hm0
    calc (1 - e) * (d • z - y) = (1 - e) * ((1 - e) ^ n * (d • z - y)) := by
          rw [← mul_assoc, ← pow_succ', h1e.pow_succ_eq]
      _ = 0 := by rw [hm0', mul_zero]
  have hfin : (d • z - y) * (1 - e) = 0 := by rw [mul_comm]; exact hkill
  rw [sub_mul, sub_eq_zero, Algebra.smul_def, mul_assoc] at hfin
  rw [Algebra.smul_def, ← mul_assoc]
  rw [← mul_assoc] at hfin
  exact hfin

end S_IsLocalRing_exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top.lean
section
set_option autoImplicit false

theorem IsLocalRing.exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top
    (R : Type) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [IsLocalRing R]
    (H : Type) [CommRing H] [Algebra R H] (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top.solution

end
