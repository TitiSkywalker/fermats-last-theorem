import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.FinPartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_isDomain_quotient_of_isReduced_of_isCompl_of_existsUnique_minimalPrimes

set_option autoImplicit false

theorem solution
    (R : Type) [CommRing R] [IsReduced R] (I J : Ideal R) (hIJ : IsCompl I J)
    [Nontrivial (R ⧸ I)]
    (huniq : ∃! 𝔭 : Ideal R, 𝔭 ∈ (⊥ : Ideal R).minimalPrimes ∧ I ≤ 𝔭) :
    IsDomain (R ⧸ I) := by
  have hinf : I ⊓ J = ⊥ := hIJ.inf_eq_bot
  have hsup : I ⊔ J = ⊤ := hIJ.sup_eq_top
  have hIJ0 : I * J = ⊥ := le_bot_iff.mp (Ideal.mul_le_inf.trans hinf.le)

  have hrad : I.IsRadical := by
    intro x hx
    obtain ⟨n, hn⟩ := (Ideal.mem_radical_iff).mp hx
    obtain ⟨i, hi, j, hj, hij⟩ := Ideal.isCoprime_iff_exists.mp (Ideal.isCoprime_iff_sup_eq.mpr hsup)
    rcases Nat.eq_zero_or_pos n with h0 | hnpos
    · subst h0
      rw [pow_zero] at hn
      have : I = ⊤ := I.eq_top_of_isUnit_mem hn isUnit_one
      rw [this]; trivial
    have hxj : IsNilpotent (x * j) := by
      refine ⟨n, ?_⟩
      have hmem : (x * j) ^ n ∈ I * J := by
        rw [mul_pow]
        exact Ideal.mul_mem_mul hn (J.pow_mem_of_mem hj n hnpos)
      rw [hIJ0] at hmem
      exact (Ideal.mem_bot).mp hmem
    have hxj0 : x * j = 0 := hxj.eq_zero
    have : x = x * i := by
      calc x = x * (i + j) := by rw [hij, mul_one]
        _ = x * i := by rw [mul_add, hxj0, add_zero]
    rw [this]
    exact I.mul_mem_left x hi

  obtain ⟨𝔭, ⟨h𝔭min, hI𝔭⟩, h𝔭uniq⟩ := huniq
  haveI h𝔭p : 𝔭.IsPrime := h𝔭min.1.1

  have hmin : ∀ 𝔮 ∈ I.minimalPrimes, 𝔮 = 𝔭 := by
    intro 𝔮 h𝔮
    apply h𝔭uniq
    refine ⟨⟨⟨h𝔮.1.1, bot_le⟩, ?_⟩, h𝔮.1.2⟩
    rintro r ⟨hr, -⟩ hr𝔮
    have hIr : I ≤ r := by
      have hIJr : I * J ≤ r := by rw [hIJ0]; exact bot_le
      rcases hr.mul_le.mp hIJr with h | h
      · exact h
      · exfalso
        apply h𝔮.1.1.ne_top
        rw [eq_top_iff, ← hsup]
        exact sup_le h𝔮.1.2 (h.trans hr𝔮)
    exact h𝔮.2 ⟨hr, hIr⟩ hr𝔮

  obtain ⟨𝔮₀, h𝔮₀, -⟩ := Ideal.exists_minimalPrimes_le hI𝔭
  have h𝔭I : 𝔭 ∈ I.minimalPrimes := hmin 𝔮₀ h𝔮₀ ▸ h𝔮₀
  have hIeq : I = 𝔭 := by
    apply le_antisymm hI𝔭
    calc 𝔭 ≤ sInf I.minimalPrimes := le_sInf fun 𝔮 h𝔮 => (hmin 𝔮 h𝔮).symm.le
      _ = I.radical := Ideal.sInf_minimalPrimes
      _ = I := (Ideal.radical_eq_iff).mpr hrad
  rw [Ideal.Quotient.isDomain_iff_prime, hIeq]
  exact h𝔭p

end S_Ideal_isDomain_quotient_of_isReduced_of_isCompl_of_existsUnique_minimalPrimes
end P2MW

-- merged from Theorems/Thm_Ideal_isDomain_quotient_of_isReduced_of_isCompl_of_existsUnique_minimalPrimes.lean
section
set_option autoImplicit false

theorem Ideal.isDomain_quotient_of_isReduced_of_isCompl_of_existsUnique_minimalPrimes
    (R : Type) [CommRing R] [IsReduced R] (I J : Ideal R) (hIJ : IsCompl I J)
    [Nontrivial (R ⧸ I)]
    (huniq : ∃! 𝔭 : Ideal R, 𝔭 ∈ (⊥ : Ideal R).minimalPrimes ∧ I ≤ 𝔭) :
    IsDomain (R ⧸ I) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_isDomain_quotient_of_isReduced_of_isCompl_of_existsUnique_minimalPrimes.solution

end
