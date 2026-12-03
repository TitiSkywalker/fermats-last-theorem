import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_ringEquiv_apply_eq_pow_of_isPrimitiveRoot_of_pow_sq_sub_one_eq_of_apply_eq_mul

set_option autoImplicit false

open IsLocalRing

theorem solution
    {A : Type*} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (q : ℕ) [Fact q.Prime] (hAq : (q : A) ∈ IsLocalRing.maximalIdeal A)
    (ζ : A) (hζ : IsPrimitiveRoot ζ q)
    (π : A) (hπ : π ^ (q ^ 2 - 1) = (q : A))
    (σ : A ≃+* A) (hσ : ∀ a : A, σ a - a ∈ IsLocalRing.maximalIdeal A)
    (α : A) (hσπ : σ π = α * π)
    (d : ℕ) (hd : α ^ (q + 1) - (d : A) ∈ IsLocalRing.maximalIdeal A) :
    σ ζ = ζ ^ d := by
  classical
  have hqp : q.Prime := Fact.out
  have hq1 : 1 < q := hqp.one_lt
  have hq0 : 0 < q := hqp.pos
  haveI : NeZero q := ⟨hqp.ne_zero⟩
  set u : A := ζ - 1 with hu
  have hu0 : u ≠ 0 := hζ.sub_one_ne_zero hq1
  have hqA0 : (q : A) ≠ 0 := (hζ.neZero').out
  have hπ0 : π ≠ 0 := by
    intro h; apply hqA0; rw [← hπ, h, zero_pow]; exact Nat.sub_ne_zero_of_lt (by nlinarith)

  have hprod : (q : A) = ∏ μ ∈ primitiveRoots q A, (1 - μ) := by
    have h := Polynomial.eval_one_cyclotomic_prime (R := A) (p := q)
    rw [Polynomial.cyclotomic_eq_prod_X_sub_primitiveRoots hζ, Polynomial.eval_prod] at h
    simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h
    exact h.symm

  have hassoc : ∀ μ ∈ primitiveRoots q A, Associated (1 - μ) u := by
    intro μ hμ
    have hμ' : IsPrimitiveRoot μ q := (mem_primitiveRoots hq0).mp hμ
    obtain ⟨i, -, rfl⟩ := hζ.eq_pow_of_pow_eq_one hμ'.pow_eq_one
    obtain ⟨k, -, hk⟩ := hμ'.eq_pow_of_pow_eq_one hζ.pow_eq_one
    apply associated_of_dvd_dvd
    ·
      have h1 : (1 - ζ ^ i) ∣ (1 ^ k - (ζ ^ i) ^ k) := sub_dvd_pow_sub_pow 1 (ζ ^ i) k
      rw [one_pow, hk] at h1
      have h2 : u = -(1 - ζ) := by rw [hu]; ring
      rw [h2]; exact h1.neg_right
    ·
      have h1 : (ζ - 1) ∣ (ζ ^ i - 1 ^ i) := sub_dvd_pow_sub_pow ζ 1 i
      rw [one_pow] at h1
      have h2 : (1 - ζ ^ i) = -(ζ ^ i - 1) := by ring
      rw [h2]; exact h1.neg_right

  have hcard : (primitiveRoots q A).card = q - 1 := by
    rw [hζ.card_primitiveRoots, Nat.totient_prime hqp]
  have hq_assoc : Associated (q : A) (u ^ (q - 1)) := by
    rw [hprod, ← hcard, ← Finset.prod_const]
    exact Associated.prod _ _ _ hassoc

  have hvu_ne : IsDiscreteValuationRing.addVal A u ≠ ⊤ := by
    rwa [Ne, IsDiscreteValuationRing.addVal_eq_top_iff]
  have hvπ_ne : IsDiscreteValuationRing.addVal A π ≠ ⊤ := by
    rwa [Ne, IsDiscreteValuationRing.addVal_eq_top_iff]
  obtain ⟨b, hb⟩ := ENat.ne_top_iff_exists.mp hvu_ne
  obtain ⟨a, ha⟩ := ENat.ne_top_iff_exists.mp hvπ_ne
  have hval : (q - 1) • IsDiscreteValuationRing.addVal A u = (q ^ 2 - 1) • IsDiscreteValuationRing.addVal A π := by
    rw [← IsDiscreteValuationRing.addVal_pow, ← IsDiscreteValuationRing.addVal_pow, hπ]
    exact ((IsDiscreteValuationRing.addVal_eq_iff_associated _ _).mpr hq_assoc).symm
  have hba : b = (q + 1) * a := by
    rw [← hb, ← ha] at hval
    have h' : ((q - 1) * b : ℕ) = (q ^ 2 - 1) * a := by
      have := hval
      rw [nsmul_eq_mul, nsmul_eq_mul] at this
      exact_mod_cast this
    have hq2 : q ^ 2 - 1 = (q - 1) * (q + 1) := by
      have : 1 ≤ q := hq1.le
      zify [this, Nat.one_le_pow 2 q hq0]
      ring
    rw [hq2, mul_assoc] at h'
    exact Nat.eq_of_mul_eq_mul_left (Nat.sub_pos_of_lt hq1) h'
  have hu_assoc : Associated u (π ^ (q + 1)) := by
    rw [← IsDiscreteValuationRing.addVal_eq_iff_associated, IsDiscreteValuationRing.addVal_pow, ← hb, ← ha, hba]
    norm_cast
  obtain ⟨w, hw⟩ := hu_assoc.symm

  obtain ⟨m, -, hζm⟩ := hζ.eq_pow_of_pow_eq_one (ξ := σ ζ) (by rw [← map_pow, hζ.pow_eq_one, map_one])

  set G : A := ∑ i ∈ Finset.range m, ζ ^ i with hG
  have hσu : σ u = G * u := by
    rw [hu, map_sub, map_one, ← hζm, hG]
    exact (geom_sum_mul ζ m).symm
  have hσu' : σ u = α ^ (q + 1) * (σ (w : A) * (w⁻¹ : Aˣ)) * u := by
    have h1 : σ u = α ^ (q + 1) * π ^ (q + 1) * σ (w : A) := by
      rw [← hw, map_mul, map_pow, hσπ, mul_pow]
    rw [h1, ← hw]
    rw [show α ^ (q + 1) * (σ (w : A) * (w⁻¹ : Aˣ)) * (π ^ (q + 1) * (w : A))
        = α ^ (q + 1) * π ^ (q + 1) * σ (w : A) * ((w⁻¹ : Aˣ) * (w : A)) by ring]
    rw [Units.inv_mul, mul_one]
  have hG_eq : G = α ^ (q + 1) * (σ (w : A) * (w⁻¹ : Aˣ)) :=
    mul_right_cancel₀ hu0 (hσu.symm.trans hσu')

  have hπ𝔪 : π ∈ maximalIdeal A := by
    apply (maximalIdeal.isMaximal A).isPrime.mem_of_pow_mem (q ^ 2 - 1); rw [hπ]; exact hAq
  have hu𝔪 : u ∈ maximalIdeal A := by
    rw [← hw]; exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hπ𝔪 _ (Nat.succ_le_succ (Nat.zero_le _)))
  have hζres : residue A ζ = 1 := by
    have : residue A u = 0 := (Ideal.Quotient.eq_zero_iff_mem).mpr hu𝔪
    rw [hu, map_sub, map_one, sub_eq_zero] at this; exact this
  have hGres : residue A G = (m : ResidueField A) := by
    rw [hG, map_sum]; simp [map_pow, hζres]
  have hwres : residue A (σ (w : A) * (w⁻¹ : Aˣ)) = 1 := by
    have h1 : residue A (σ (w : A)) = residue A w := by
      rw [← sub_eq_zero, ← map_sub]; exact (Ideal.Quotient.eq_zero_iff_mem).mpr (hσ w)
    rw [map_mul, h1, ← map_mul, Units.mul_inv, map_one]
  have hαres : residue A (α ^ (q + 1)) = (d : ResidueField A) := by
    rw [← sub_eq_zero, ← map_natCast (residue A), ← map_sub]
    exact (Ideal.Quotient.eq_zero_iff_mem).mpr hd
  have hmd : ((m : ℤ) - (d : ℤ) : A) ∈ maximalIdeal A := by
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    change residue A _ = 0
    have : residue A G = residue A (α ^ (q + 1)) := by rw [hG_eq, map_mul, hwres, mul_one]
    rw [hGres, hαres] at this
    push_cast; rw [map_sub, map_natCast, map_natCast, this, sub_self]

  have hdvd : (q : ℤ) ∣ (m : ℤ) - (d : ℤ) := by
    let J : Ideal ℤ := (maximalIdeal A).comap (Int.castRingHom A)
    have hJq : Ideal.span {(q : ℤ)} ≤ J := by
      rw [Ideal.span_le]; intro x hx; rw [Set.mem_singleton_iff.mp hx]
      show ((q : ℤ) : A) ∈ maximalIdeal A; exact_mod_cast hAq
    have hJne : J ≠ ⊤ := by
      intro h; have : (1 : ℤ) ∈ J := h ▸ Submodule.mem_top
      exact (maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).mpr (by simpa [J] using this))
    have hmax : (Ideal.span {(q : ℤ)}).IsMaximal :=
      PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.mp hqp).irreducible
    have hJeq : Ideal.span {(q : ℤ)} = J := hmax.eq_of_le hJne hJq
    have hmem : ((m : ℤ) - (d : ℤ)) ∈ J := by
      show (((m : ℤ) - (d : ℤ) : ℤ) : A) ∈ maximalIdeal A; exact_mod_cast hmd
    rw [← hJeq] at hmem; exact Ideal.mem_span_singleton.mp hmem
  have hmod : m ≡ d [MOD q] := by
    rw [Nat.modEq_iff_dvd]; have := hdvd; rwa [← neg_sub, dvd_neg]
  have hpm : ∀ n : ℕ, ζ ^ n = ζ ^ (n % q) := fun n => by
    conv_lhs => rw [← Nat.div_add_mod n q]
    rw [pow_add, pow_mul, hζ.pow_eq_one, one_pow, one_mul]
  rw [← hζm, hpm m, hpm d, (hmod : m % q = d % q)]

end S_IsDiscreteValuationRing_ringEquiv_apply_eq_pow_of_isPrimitiveRoot_of_pow_sq_sub_one_eq_of_apply_eq_mul
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_ringEquiv_apply_eq_pow_of_isPrimitiveRoot_of_pow_sq_sub_one_eq_of_apply_eq_mul.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsDiscreteValuationRing.ringEquiv_apply_eq_pow_of_isPrimitiveRoot_of_pow_sq_sub_one_eq_of_apply_eq_mul
    {A : Type*} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (q : ℕ) [Fact q.Prime] (hAq : (q : A) ∈ IsLocalRing.maximalIdeal A)
    (ζ : A) (hζ : IsPrimitiveRoot ζ q)
    (π : A) (hπ : π ^ (q ^ 2 - 1) = (q : A))
    (σ : A ≃+* A) (hσ : ∀ a : A, σ a - a ∈ IsLocalRing.maximalIdeal A)
    (α : A) (hσπ : σ π = α * π)
    (d : ℕ) (hd : α ^ (q + 1) - (d : A) ∈ IsLocalRing.maximalIdeal A) :
    σ ζ = ζ ^ d := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_ringEquiv_apply_eq_pow_of_isPrimitiveRoot_of_pow_sq_sub_one_eq_of_apply_eq_mul.solution

end
