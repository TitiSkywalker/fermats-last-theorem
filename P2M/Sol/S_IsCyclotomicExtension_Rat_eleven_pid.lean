import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.ClassNumber.AdmissibleAbs
import Mathlib.NumberTheory.ClassNumber.Finite
import Mathlib.NumberTheory.NumberField.ClassNumber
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.CategoryTheory.Bicategory.Functor.Pseudofunctor
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.CategoryTheory.CancelIso
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import P2M.Util
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Order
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
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.DegreeLT
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_IsCyclotomicExtension_Rat_eleven_pid

p2m_open "NumberField Module NumberField.InfinitePlace Nat Real RingOfIntegers NumberField.RingOfIntegers Finset IsCyclotomicExtension.Rat Polynomial Real.Polynomial Polynomial.cyclotomic Ideal NumberField.Ideal"

p2m_open_scoped "NumberField NumberField.InfinitePlace.NumberField Pointwise"

namespace M3dS11

variable {K : Type*} [Field K] [NumberField K]

local notation "M " K:70 => (4 / π) ^ nrComplexPlaces K *
  ((finrank ℚ K)! / (finrank ℚ K) ^ (finrank ℚ K) * √|discr K|)

scoped instance fact_prime_eleven : Fact (Nat.Prime 11) := ⟨by norm_num⟩

scoped instance fact_prime_twentythree : Fact (Nat.Prime 23) := ⟨by norm_num⟩

lemma crazy11 : ⌊(4 / π) ^ 5 * (10! / 10 ^ 10 * √2357947691)⌋₊ = 58 := by
  refine (floor_eq_iff (by positivity)).mpr ⟨?_, ?_⟩
  · calc
      _ ≥ (4 / 3.14159265358979323847) ^ 5 * (10! / 10 ^ 10 * √2357947691) := by
        gcongr; exact pi_lt_d20.le
      _ ≥ (4 / 3.14159265358979323847) ^ 5 * (10! / 10 ^ 10 * 48558) := by
        gcongr; exact (le_sqrt (by norm_num) (by norm_num)).mpr (by norm_num)
      _ ≥ 58 := by norm_num
  · calc
      _ < (4 / 3.14159265358979323846) ^ 5 * (10! / 10 ^ 10 * √2357947691) := by
        gcongr; exact pi_gt_d20
      _ ≤ (4 / 3.14159265358979323846) ^ 5 * (10! / 10 ^ 10 * 48559) := by
        gcongr; exact (sqrt_le_left (by norm_num)).mpr (by norm_num)
      _ ≤ _ := by norm_num

section Cyclo

variable [hK : IsCyclotomicExtension {11} ℚ K]

theorem M11 : ⌊(M K)⌋₊ = 58 := by
  rw [discr_prime 11 K, IsCyclotomicExtension.finrank (n := 11) K
    (irreducible_rat (by norm_num)), nrComplexPlaces_eq_totient_div_two 11, totient_prime
      (by norm_num)]
  simp only [Nat.add_one_sub_one, reduceDiv, cast_ofNat, Int.reduceNeg, Int.reducePow,
    reduceSub, neg_mul, one_mul, Int.cast_neg, Int.cast_ofNat, abs_neg, abs_ofNat]
  exact crazy11

lemma not_pow_orderOf_le {a : ZMod 11} {p B : ℕ} (k : ℕ) (h10 : a ^ 10 = 1) (hp : 0 < p)
    (hk : B < p ^ (k + 1)) (hne : ∀ i ∈ Finset.Icc 1 k, a ^ i ≠ 1) : ¬ p ^ orderOf a ≤ B := by
  intro hle
  have hfin : IsOfFinOrder a := isOfFinOrder_iff_pow_eq_one.mpr ⟨10, by norm_num, h10⟩
  have hpos : 0 < orderOf a := hfin.orderOf_pos
  have hord : k + 1 ≤ orderOf a := by
    by_contra hlt
    push Not at hlt
    exact hne (orderOf a) (Finset.mem_Icc.mpr ⟨hpos, by omega⟩) (pow_orderOf_eq_one a)
  have := Nat.pow_le_pow_right hp hord
  omega

theorem isPrincipal_of_liesOver_twentythree (P : Ideal (𝓞 K)) [hP : P.IsPrime]
    [hP23 : P.LiesOver (span {(23 : ℤ)})] : Submodule.IsPrincipal P := by
  have hζ := hK.zeta_spec
  set z : 𝓞 K := hζ.toInteger with hz

  have hrel : z ^ 10 + z ^ 9 + z ^ 8 + z ^ 7 + z ^ 6 + z ^ 5 + z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0 := by
    have h := hζ.geom_sum_eq_zero (by norm_num : 1 < 11)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero] at h
    have hzK : algebraMap (𝓞 K) K z = IsCyclotomicExtension.zeta 11 ℚ K := by
      rw [hz]; rfl
    refine (map_eq_zero_iff (algebraMap (𝓞 K) K) (RingOfIntegers.coe_injective)).mp ?_
    simp only [map_add, map_pow, map_one, hzK]
    linear_combination h

  let pb := hζ.integralPowerBasis
  have hgen : pb.gen = z := by rw [hz]; exact hζ.integralPowerBasis_gen
  have hmin : minpoly ℤ pb.gen = cyclotomic 11 ℤ := by
    rw [hgen, hz, cyclotomic_eq_minpoly hζ (by norm_num)]
    exact (minpoly.algebraMap_eq RingOfIntegers.coe_injective hζ.toInteger).symm
  have h4 : aeval (4 : ZMod 23) (minpoly ℤ pb.gen) = 0 := by
    rw [hmin, cyclotomic_prime, map_sum]
    simp only [map_pow, aeval_X]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    decide
  let f23 : 𝓞 K →ₐ[ℤ] ZMod 23 := pb.lift 4 h4
  have hφz : f23 z = 4 := by rw [← hgen]; exact pb.lift_gen 4 h4

  set P₀ : Ideal (𝓞 K) := RingHom.ker f23.toRingHom with hP₀
  haveI hP₀prime : P₀.IsPrime := RingHom.ker_isPrime _
  haveI hP₀over : P₀.LiesOver (span {(23 : ℤ)}) := by
    refine ⟨?_⟩
    rw [Ideal.under_def, hP₀, RingHom.comap_ker]
    have : f23.toRingHom.comp (algebraMap ℤ (𝓞 K)) = Int.castRingHom (ZMod 23) :=
      RingHom.ext_int _ _
    rw [this, ZMod.ker_intCastRingHom]
    rfl

  set α : 𝓞 K := z ^ 3 + z + 1 with hα
  set β : 𝓞 K := -15 * z ^ 9 - 6 * z ^ 8 - 16 * z ^ 7 - 10 * z ^ 6 - 9 * z ^ 5 - 5 * z ^ 4
    - 12 * z ^ 3 - 17 * z ^ 2 - 14 * z - 2 with hβ
  set γ : 𝓞 K := 3 * z ^ 9 + z ^ 8 + 3 * z ^ 7 + 2 * z ^ 6 + 2 * z ^ 5 + z ^ 4 + 2 * z ^ 3
    + 3 * z ^ 2 + 3 * z + 1 with hγ
  have hαβ : α * β = 23 := by
    rw [hα, hβ]; linear_combination (-15 * z ^ 2 + 9 * z - 25) * hrel
  have hαγ : α * γ = z - 4 := by
    rw [hα, hγ]; linear_combination (3 * z ^ 2 - 2 * z + 5) * hrel

  have hP₀eq : P₀ = span {α} := by
    apply le_antisymm
    · intro x hx
      have hx0 : f23 x = 0 := hx
      obtain ⟨b, rfl⟩ := pb.exists_eq_aeval' x
      rw [pb.lift_aeval 4 h4] at hx0
      have e4 : aeval (4 : ZMod 23) b = ((b.eval 4 : ℤ) : ZMod 23) := by
        have := Polynomial.aeval_algebraMap_apply_eq_algebraMap_eval (A := ZMod 23) (4 : ℤ) b
        simpa using this
      rw [e4, ZMod.intCast_zmod_eq_zero_iff_dvd] at hx0
      obtain ⟨m, hm⟩ := hx0

      obtain ⟨q, hq⟩ := X_sub_C_dvd_sub_C_eval (p := b) (a := (4 : ℤ))
      have hb : b = (X - C 4) * q + C (b.eval 4) := by rw [← hq]; ring
      have ex : aeval pb.gen b = (z - 4) * aeval z q + ((b.eval 4 : ℤ) : 𝓞 K) := by
        rw [hgen]
        conv_lhs => rw [hb]
        rw [map_add, map_mul, map_sub, aeval_X, aeval_C, aeval_C, map_ofNat, eq_intCast]
      rw [ex, hm]
      refine Ideal.mem_span_singleton'.mpr ⟨γ * aeval z q + β * (m : 𝓞 K), ?_⟩
      push_cast
      linear_combination (aeval z q) * hαγ + (m : 𝓞 K) * hαβ
    · rw [span_le, Set.singleton_subset_iff]
      show f23 α = 0
      rw [hα]
      simp only [map_add, map_pow, map_one, hφz]
      decide

  haveI : IsGalois ℚ K := IsCyclotomicExtension.isGalois {(11 : ℕ)} ℚ K
  obtain ⟨σ, hσ⟩ := Ideal.exists_smul_eq_of_isGaloisGroup (span {(23 : ℤ)}) P₀ P Gal(K/ℚ)
  refine ⟨⟨σ • α, ?_⟩⟩
  rw [← hσ, hP₀eq, Ideal.submodule_span_eq, Ideal.smul_closure, Set.smul_set_singleton]

variable (K) in

theorem eleven_pid : IsPrincipalIdealRing (𝓞 K) := by
  refine RingOfIntegers.isPrincipalIdealRing_of_isPrincipal_of_pow_le_of_mem_primesOver_of_mem_Icc
    (fun p hple hp P hPmem hle ↦ ?_)
  rw [M11] at hple hle
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : P.IsPrime := hPmem.1
  haveI : P.LiesOver (span {(p : ℤ)}) := hPmem.2
  by_cases h11 : p = 11
  · subst h11
    exact ⟨⟨hK.zeta_spec.toInteger - 1, by
      rw [eq_span_zeta_sub_one_of_liesOver' 11 K hK.zeta_spec P]⟩⟩
  by_cases h23 : p = 23
  · subst h23
    exact isPrincipal_of_liesOver_twentythree P
  exfalso
  have hndvd : ¬ p ∣ 11 := fun h => h11 ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp h)
  rw [inertiaDeg_eq_of_not_dvd p K P (m := 11) hndvd] at hle
  obtain ⟨hp1, hp58⟩ := Finset.mem_Icc.mp hple
  interval_cases p
  all_goals (first
    | (exact absurd rfl h11)
    | (exact absurd rfl h23)
    | (exact absurd hp (by decide))
    | (exact not_pow_orderOf_le 5 (by decide) (by decide) (by decide) (by decide) hle)
    | (exact not_pow_orderOf_le 3 (by decide) (by decide) (by decide) (by decide) hle)
    | (exact not_pow_orderOf_le 1 (by decide) (by decide) (by decide) (by decide) hle))

end Cyclo

end M3dS11
p2m_reactivate "P2MW.S_IsCyclotomicExtension_Rat_eleven_pid.M3dS11"

theorem solution (K : Type*) [Field K] [NumberField K] [IsCyclotomicExtension {11} ℚ K] : IsPrincipalIdealRing (𝓞 K) :=
  M3dS11.eleven_pid K

end S_IsCyclotomicExtension_Rat_eleven_pid
end P2MW

-- merged from Theorems/Thm_IsCyclotomicExtension_Rat_eleven_pid.lean
section
open scoped NumberField
theorem IsCyclotomicExtension.Rat.eleven_pid (K : Type*) [Field K] [NumberField K] [IsCyclotomicExtension {11} ℚ K] : IsPrincipalIdealRing (𝓞 K) := by p2m_exact_reverting @_root_.P2MW.S_IsCyclotomicExtension_Rat_eleven_pid.solution

end
