import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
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
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_FixedPart_exists_trace_mul_ne_zero

set_option autoImplicit false

open scoped nonZeroDivisors

namespace TSEP

theorem exists_mul_isIdempotentElem_ne_zero
    {A : Type*} [CommRing A] [IsArtinianRing A] [IsReduced A] (a : A) (ha : a ≠ 0) :
    ∃ b : A, IsIdempotentElem (b * a) ∧ b * a ≠ 0 := by
  classical
  let e := IsArtinianRing.equivPi A
  have hone : ∀ i : MaximalSpectrum A, (1 : A ⧸ i.asIdeal) ≠ 0 := by
    intro i h
    have := (Ideal.Quotient.eq_zero_iff_mem).1 h
    exact i.isMaximal.ne_top ((Ideal.eq_top_iff_one _).2 this)

  have hex : ∃ i, e a i ≠ 0 := by
    by_contra h
    push Not at h
    apply ha
    apply e.injective
    rw [map_zero]
    ext i
    rw [h i, Pi.zero_apply]
  obtain ⟨i, hi⟩ := hex
  obtain ⟨c, hc⟩ := Ideal.Quotient.exists_inv hi
  refine ⟨e.symm (Pi.single i c), ?_, ?_⟩
  ·
    have hba : e (e.symm (Pi.single i c) * a) = Pi.single i 1 := by
      rw [map_mul, e.apply_symm_apply]
      ext k
      rw [Pi.mul_apply]
      by_cases hk : k = i
      · subst hk; rw [Pi.single_eq_same, Pi.single_eq_same, mul_comm, hc]
      · rw [Pi.single_eq_of_ne hk, Pi.single_eq_of_ne hk, zero_mul]
    show e.symm (Pi.single i c) * a * (e.symm (Pi.single i c) * a) = e.symm (Pi.single i c) * a
    apply e.injective
    rw [map_mul, hba]
    ext k
    rw [Pi.mul_apply]
    by_cases hk : k = i
    · subst hk; rw [Pi.single_eq_same, mul_one]
    · rw [Pi.single_eq_of_ne hk, mul_zero]
  · intro h0
    have h1 : e (e.symm (Pi.single i c) * a) = 0 := by rw [h0, map_zero]
    rw [map_mul, e.apply_symm_apply] at h1
    have h2 := congrFun h1 i
    rw [Pi.mul_apply, Pi.single_eq_same, Pi.zero_apply, mul_comm, hc] at h2
    exact hone i h2

theorem trace_ne_zero_of_isIdempotentElem
    {K : Type*} [Field K] [CharZero K] {A : Type*} [CommRing A] [Algebra K A] [Module.Finite K A]
    (ε : A) (hε : IsIdempotentElem ε) (hε0 : ε ≠ 0) : Algebra.trace K A ε ≠ 0 := by
  rw [Algebra.trace_apply]
  set f : A →ₗ[K] A := Algebra.lmul K A ε with hf
  have hfx : ∀ x, f x = ε * x := fun x => rfl
  have hproj : LinearMap.IsProj (LinearMap.range f) f :=
    { map_mem := fun x => LinearMap.mem_range_self f x
      map_id := by
        rintro x ⟨y, rfl⟩
        rw [hfx, hfx, ← mul_assoc, hε.eq] }
  rw [hproj.trace]
  have hpos : 0 < Module.finrank K ↥(LinearMap.range f) := by
    rw [Module.finrank_pos_iff_exists_ne_zero]
    refine ⟨⟨ε, ⟨1, by rw [hfx, mul_one]⟩⟩, ?_⟩
    intro h
    exact hε0 (congrArg Subtype.val h)
  exact_mod_cast hpos.ne'

theorem exists_trace_mul_ne_zero_field
    {K : Type*} [Field K] [CharZero K] {A : Type*} [CommRing A] [Algebra K A] [Module.Finite K A]
    [IsReduced A] (a : A) (ha : a ≠ 0) : ∃ t : A, Algebra.trace K A (a * t) ≠ 0 := by
  haveI : IsArtinianRing A := IsArtinianRing.of_finite K A
  obtain ⟨b, hid, hne⟩ := exists_mul_isIdempotentElem_ne_zero a ha
  refine ⟨b, ?_⟩
  rw [mul_comm]
  exact trace_ne_zero_of_isIdempotentElem (b * a) hid hne

end TSEP

theorem solution
    (R : Type) [CommRing R] [Module.Free ℤ R] [Module.Finite ℤ R] [IsReduced R] (r : R) (hr : r ≠ 0) :
    ∃ s : R, Algebra.trace ℤ R (r * s) ≠ 0 := by
  classical
  let S : Submonoid R := Algebra.algebraMapSubmonoid R (nonZeroDivisors ℤ)
  have hSint : ∀ x : R, x ∈ S → ∃ n : ℤ, n ≠ 0 ∧ x = n := by
    intro x hx
    obtain ⟨n, hn, hnx⟩ := (Submonoid.mem_map).1 hx
    exact ⟨n, nonZeroDivisors.ne_zero hn, by rw [← hnx, eq_intCast]⟩
  have hS : S ≤ nonZeroDivisors R := by
    intro x hx
    obtain ⟨n, hn0, hxn⟩ := hSint x hx
    rw [mem_nonZeroDivisors_iff_right]
    intro y hy
    have hy' : n • y = 0 := by
      rw [zsmul_eq_mul, ← hxn, mul_comm]; exact hy
    exact (smul_eq_zero_iff_right hn0).1 hy'
  let A := Localization S
  let K := FractionRing ℤ
  haveI : IsReduced A := isReduced_localizationPreserves S A inferInstance
  haveI : Module.Finite K A := Module.Finite.of_isLocalization ℤ R (nonZeroDivisors ℤ)
  have hinj : Function.Injective (algebraMap R A) := IsLocalization.injective A hS
  have ha : algebraMap R A r ≠ 0 := fun h => hr (hinj (h.trans (map_zero _).symm))
  obtain ⟨t, ht⟩ := TSEP.exists_trace_mul_ne_zero_field (K := K) (algebraMap R A r) ha

  obtain ⟨⟨s, u⟩, hsu⟩ := IsLocalization.mk'_surjective S t
  obtain ⟨n, hn0, hun⟩ := hSint u.1 u.2
  refine ⟨s, ?_⟩
  intro hzero

  have h1 : Algebra.trace K A (algebraMap R A (r * s)) = 0 := by
    rw [Algebra.trace_localization ℤ (nonZeroDivisors ℤ) (r * s), hzero, map_zero]

  have h2 : algebraMap R A (r * s) = (algebraMap R A r * t) * algebraMap R A (u : R) := by
    rw [map_mul, mul_assoc, ← hsu]
    congr 1
    exact (IsLocalization.mk'_spec A s u).symm
  have h3 : algebraMap R A (u : R) = algebraMap K A (n : K) := by
    rw [hun, map_intCast, map_intCast]
  rw [h2, h3, mul_comm, ← Algebra.smul_def, LinearMap.map_smul, smul_eq_zero] at h1
  rcases h1 with h1 | h1
  · exact hn0 (by exact_mod_cast h1)
  · exact ht h1

end S_FixedPart_exists_trace_mul_ne_zero
end P2MW

-- merged from Theorems/Thm_FixedPart_exists_trace_mul_ne_zero.lean
section
set_option autoImplicit false

open Submodule

theorem FixedPart.exists_trace_mul_ne_zero
    (R : Type) [CommRing R] [Module.Free ℤ R] [Module.Finite ℤ R] [IsReduced R] (r : R) (hr : r ≠ 0) :
    ∃ s : R, Algebra.trace ℤ R (r * s) ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_FixedPart_exists_trace_mul_ne_zero.solution

end
