import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_finite_quotient_maximalIdeal_of_isFractionRing

set_option autoImplicit false

namespace ResFinite

theorem eq_zero_of_forall_dvd {ι : Type*} [Fintype ι] (p : ℕ) (hp : 1 < p)
    (P : (ι → ℤ) → Prop)
    (hP : ∀ g : ι → ℤ, P g → (∀ i, (p : ℤ) ∣ g i))
    (hdiv : ∀ g : ι → ℤ, P (fun i => (p : ℤ) * g i) → P g) :
    ∀ g : ι → ℤ, P g → g = 0 := by

  suffices h : ∀ (N : ℕ) (g : ι → ℤ), (∑ i, (g i).natAbs) ≤ N → P g → g = 0 from
    fun g hg => h _ g le_rfl hg
  intro N
  induction N with
  | zero =>
    intro g hN _
    funext i
    have : (g i).natAbs = 0 := by
      have := Finset.sum_eq_zero_iff.mp (Nat.le_zero.mp hN) i (Finset.mem_univ i)
      exact this
    exact Int.natAbs_eq_zero.mp this
  | succ N ih =>
    intro g hN hg
    by_cases hg0 : g = 0
    · exact hg0

    have hall := hP g hg
    choose g' hg' using hall
    have hgg' : g = fun i => (p : ℤ) * g' i := funext hg'
    have hPg' : P g' := hdiv g' (hgg' ▸ hg)

    have hlt : (∑ i, (g' i).natAbs) < ∑ i, (g i).natAbs := by
      have hle : ∀ i ∈ Finset.univ, (g' i).natAbs ≤ (g i).natAbs := by
        intro i _
        rw [hg' i, Int.natAbs_mul, Int.natAbs_natCast]
        exact Nat.le_mul_of_pos_left _ (by omega)
      obtain ⟨i₀, hi₀⟩ : ∃ i, g i ≠ 0 := by
        by_contra h
        push_neg at h
        exact hg0 (funext h)
      have hlt₀ : (g' i₀).natAbs < (g i₀).natAbs := by
        have hg'i : g' i₀ ≠ 0 := by
          intro h; apply hi₀; rw [hg' i₀, h, mul_zero]
        rw [hg' i₀, Int.natAbs_mul, Int.natAbs_natCast]
        have : 0 < (g' i₀).natAbs := Int.natAbs_pos.mpr hg'i
        nlinarith
      exact Finset.sum_lt_sum hle ⟨i₀, Finset.mem_univ _, hlt₀⟩
    have := ih g' (by omega) hPg'
    rw [hgg', this]
    funext i
    simp

end ResFinite

open IsLocalRing in
theorem solution (A : Type*) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (L : Type*) [Field L] [CharZero L] [Algebra A L] [IsFractionRing A L] [FiniteDimensional ℚ L]
    (p : ℕ) [Fact p.Prime] (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) :
    Finite (A ⧸ IsLocalRing.maximalIdeal A) := by
  classical
  set κ := A ⧸ maximalIdeal A
  have hp : p.Prime := Fact.out

  have hpκ : (p : κ) = 0 := by
    rw [← map_natCast (Ideal.Quotient.mk (maximalIdeal A)) p, Ideal.Quotient.eq_zero_iff_mem]
    exact hAp
  haveI : CharP κ p := by
    obtain ⟨ℓ, hℓ⟩ := CharP.exists κ
    have hdvd : ℓ ∣ p := (CharP.cast_eq_zero_iff κ ℓ p).mp hpκ
    rcases CharP.char_is_prime_or_zero κ ℓ with hℓp | rfl
    · have : ℓ = p := (Nat.prime_dvd_prime_iff_eq hℓp hp).mp hdvd
      subst this; exact hℓ
    · exact absurd (zero_dvd_iff.mp hdvd) hp.ne_zero
  letI : Algebra (ZMod p) κ := ZMod.algebra κ p

  have key : ∀ s : Finset κ, LinearIndependent (ZMod p) ((↑) : s → κ) → s.card ≤ Module.finrank ℚ L := by
    intro s hs

    choose a ha using fun i : s => Ideal.Quotient.mk_surjective (I := maximalIdeal A) (i : κ)
    set x : s → L := fun i => algebraMap A L (a i) with hx
    have hinj : Function.Injective (algebraMap A L) := IsFractionRing.injective A L
    have hZ : LinearIndependent ℤ x := by
      rw [Fintype.linearIndependent_iff]
      intro g hg
      have := ResFinite.eq_zero_of_forall_dvd p hp.one_lt
        (fun g : s → ℤ => ∑ i, g i • x i = 0) ?_ ?_ g hg
      · exact fun i => congrFun this i
      ·
        intro g hg i
        have hA : ∑ i, (g i : A) * a i = 0 := by
          apply hinj
          rw [map_sum, map_zero]
          simpa [hx, zsmul_eq_mul] using hg
        have hκ' : ∑ i, ((g i : ℤ) : ZMod p) • ((i : s) : κ) = 0 := by
          have := congrArg (Ideal.Quotient.mk (maximalIdeal A)) hA
          rw [map_sum, map_zero] at this
          refine (Finset.sum_congr rfl fun i _ => ?_).symm.trans this
          rw [map_mul, map_intCast, ha, Algebra.smul_def, map_intCast]
        have hall := (Fintype.linearIndependent_iff.mp hs) (fun i => ((g i : ℤ) : ZMod p)) hκ' i
        exact (ZMod.intCast_zmod_eq_zero_iff_dvd (g i) p).mp hall
      ·
        intro g hg
        have : (p : L) • ∑ i, g i • x i = 0 := by
          rw [Finset.smul_sum]
          refine (Finset.sum_congr rfl fun i _ => ?_).trans hg
          simp only [zsmul_eq_mul, smul_eq_mul]
          push_cast
          ring
        exact (smul_eq_zero.mp this).resolve_left (Nat.cast_ne_zero.mpr hp.ne_zero)
    have hQ : LinearIndependent ℚ x := (LinearIndependent.iff_fractionRing ℤ ℚ).mp hZ
    have := hQ.fintype_card_le_finrank
    simpa using this

  have hrank : Module.rank (ZMod p) κ ≤ Module.finrank ℚ L := rank_le key
  haveI : Module.Finite (ZMod p) κ :=
    Module.rank_lt_aleph0_iff.mp (lt_of_le_of_lt hrank (Cardinal.natCast_lt_aleph0))
  exact Module.finite_of_finite (ZMod p)

end S_IsDiscreteValuationRing_finite_quotient_maximalIdeal_of_isFractionRing
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_finite_quotient_maximalIdeal_of_isFractionRing.lean
section
set_option autoImplicit false

theorem IsDiscreteValuationRing.finite_quotient_maximalIdeal_of_isFractionRing (A : Type*) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (L : Type*) [Field L] [CharZero L] [Algebra A L] [IsFractionRing A L] [FiniteDimensional ℚ L]
    (p : ℕ) [Fact p.Prime] (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) :
    Finite (A ⧸ IsLocalRing.maximalIdeal A) := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_finite_quotient_maximalIdeal_of_isFractionRing.solution

end
