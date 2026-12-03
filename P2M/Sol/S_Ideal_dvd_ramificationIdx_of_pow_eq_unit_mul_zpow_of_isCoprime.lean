import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_Ideal_dvd_ramificationIdx_of_pow_eq_unit_mul_zpow_of_isCoprime

set_option autoImplicit false
set_option maxHeartbeats 800000

open IsDedekindDomain in
theorem solution
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra O R]
    {E : Type*} [Field E] [Algebra R E] [IsFractionRing R E] [Algebra O E] [IsScalarTower O R E]
    (ϖ : O) (hϖ : Irreducible ϖ) (u : Oˣ) (m : ℤ) (n : ℕ) (hn : 0 < n) (hmn : IsCoprime m (n : ℤ))
    (a : E) (hab : a ^ n = algebraMap O E (u : O) * algebraMap O E ϖ ^ m)
    (𝔓 : Ideal R) [𝔓.IsPrime] (h𝔓 : 𝔓 ≠ ⊥) [𝔓.LiesOver (IsLocalRing.maximalIdeal O)] :
    n ∣ (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 := by
  classical
  have hmap : Ideal.map (algebraMap O R) (IsLocalRing.maximalIdeal O) = Ideal.span {algebraMap O R ϖ} := by
    rw [hϖ.maximalIdeal_eq, Ideal.map_span, Set.image_singleton]
  by_cases hϖR : algebraMap O R ϖ = 0
  ·
    have hbot : Ideal.map (algebraMap O R) (IsLocalRing.maximalIdeal O) = ⊥ := by
      rw [hmap, Ideal.span_singleton_eq_bot]
      exact hϖR
    have h0 : (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 = 0 :=
      Ideal.ramificationIdx_eq_zero fun k => ⟨k + 1, by rw [hbot]; exact bot_le, Nat.lt_succ_self k⟩
    rw [h0]
    exact dvd_zero n

  let v : HeightOneSpectrum R := ⟨𝔓, inferInstance, h𝔓⟩
  let val := HeightOneSpectrum.valuation E v
  have hne : v.intValuation (algebraMap O R ϖ) ≠ 0 := HeightOneSpectrum.intValuation_ne_zero v _ hϖR
  obtain ⟨k, hk⟩ : ∃ k : ℤ, v.intValuation (algebraMap O R ϖ) = WithZero.exp k := ⟨_, (WithZero.exp_log hne).symm⟩
  have hk0 : k ≤ 0 := by
    have h1 := HeightOneSpectrum.intValuation_le_one v (algebraMap O R ϖ)
    rw [hk, ← WithZero.exp_zero, WithZero.exp_le_exp] at h1
    exact h1
  obtain ⟨t, rfl⟩ : ∃ t : ℕ, k = -(t : ℤ) := ⟨(-k).toNat, by omega⟩

  have he : (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 = t := by
    apply Ideal.ramificationIdx_spec
    · rw [hmap]
      exact Ideal.dvd_iff_le.mp ((v.intValuation_le_pow_iff_dvd _ t).mp (le_of_eq hk))
    · rw [hmap]
      intro hle
      have h2 := (v.intValuation_le_pow_iff_dvd _ (t + 1)).mpr (Ideal.dvd_iff_le.mpr hle)
      rw [hk, WithZero.exp_le_exp] at h2
      omega

  have hvϖ : val (algebraMap O E ϖ) = WithZero.exp (-(t : ℤ)) := by
    rw [IsScalarTower.algebraMap_apply O R E, HeightOneSpectrum.valuation_of_algebraMap, hk]
  have hvu : val (algebraMap O E (u : O)) = 1 := by
    rw [IsScalarTower.algebraMap_apply O R E, HeightOneSpectrum.valuation_of_algebraMap,
      HeightOneSpectrum.intValuation_eq_one_iff]
    intro hmem
    have hu𝔪 : (u : O) ∈ IsLocalRing.maximalIdeal O := (Ideal.mem_of_liesOver 𝔓 _ (u : O)).mpr hmem
    exact (IsLocalRing.mem_maximalIdeal _).mp hu𝔪 u.isUnit

  have hva : val a ^ n = WithZero.exp (-(t : ℤ)) ^ m := by
    have h := congrArg val hab
    rwa [map_pow, map_mul, map_zpow₀, hvu, one_mul, hvϖ] at h
  have ha0 : val a ≠ 0 := by
    intro h0
    rw [h0, zero_pow hn.ne', ← WithZero.exp_zsmul] at hva
    exact WithZero.exp_ne_zero hva.symm
  obtain ⟨ka, hka⟩ : ∃ ka : ℤ, val a = WithZero.exp ka := ⟨_, (WithZero.exp_log ha0).symm⟩
  rw [hka, ← WithZero.exp_nsmul, ← WithZero.exp_zsmul, WithZero.exp_inj, nsmul_eq_mul, smul_eq_mul] at hva

  have hdvd : (n : ℤ) ∣ m * (t : ℤ) := ⟨-ka, by linarith⟩
  have hnt : (n : ℤ) ∣ (t : ℤ) := hmn.symm.dvd_of_dvd_mul_left hdvd
  rw [he]
  exact Int.natCast_dvd_natCast.mp hnt

end S_Ideal_dvd_ramificationIdx_of_pow_eq_unit_mul_zpow_of_isCoprime
end P2MW

-- merged from Theorems/Thm_Ideal_dvd_ramificationIdx_of_pow_eq_unit_mul_zpow_of_isCoprime.lean
section
set_option autoImplicit false

theorem Ideal.dvd_ramificationIdx_of_pow_eq_unit_mul_zpow_of_isCoprime
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra O R]
    {E : Type*} [Field E] [Algebra R E] [IsFractionRing R E] [Algebra O E] [IsScalarTower O R E]
    (ϖ : O) (hϖ : Irreducible ϖ) (u : Oˣ) (m : ℤ) (n : ℕ) (hn : 0 < n) (hmn : IsCoprime m (n : ℤ))
    (a : E) (hab : a ^ n = algebraMap O E (u : O) * algebraMap O E ϖ ^ m)
    (𝔓 : Ideal R) [𝔓.IsPrime] (h𝔓 : 𝔓 ≠ ⊥) [𝔓.LiesOver (IsLocalRing.maximalIdeal O)] :
    n ∣ (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_dvd_ramificationIdx_of_pow_eq_unit_mul_zpow_of_isCoprime.solution

end
