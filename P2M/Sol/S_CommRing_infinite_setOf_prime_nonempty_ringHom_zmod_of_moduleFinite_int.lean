import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.DedekindZeta
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.Real.Irrational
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
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FrobeniusDensity_PrimeSums
import Theorems.Thm_FrobeniusDensity_degOneSum_add_log_isBigO

namespace P2MW.S_CommRing_infinite_setOf_prime_nonempty_ringHom_zmod_of_moduleFinite_int

set_option autoImplicit false

open Filter Topology Asymptotics

namespace DegreeOnePrimes

theorem exists_int_ne_zero_eq_mul {R : Type*} [CommRing R] [IsDomain R] [Module.Finite ℤ R]
    {x : R} (hx : x ≠ 0) : ∃ c : ℤ, c ≠ 0 ∧ ∃ y : R, (c : R) = x * y := by
  have hint : IsIntegral ℤ x := Algebra.IsIntegral.isIntegral x
  obtain ⟨p, hpm, hpx⟩ := hint
  have hp0 : p ≠ 0 := hpm.ne_zero
  obtain ⟨q, hpq, hq⟩ := Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd p hp0 0
  rw [map_zero, sub_zero] at hpq hq
  rw [Polynomial.X_dvd_iff] at hq
  have hqx : Polynomial.aeval x q = 0 := by
    have h : Polynomial.aeval x p = 0 := hpx
    rw [hpq, map_mul, map_pow, Polynomial.aeval_X] at h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd (pow_eq_zero_iff'.mp h).1 hx
    · exact h
  refine ⟨q.coeff 0, hq, -(Polynomial.aeval x q.divX), ?_⟩
  have hdecomp : q = Polynomial.C (q.coeff 0) + Polynomial.X * q.divX := by
    rw [add_comm, Polynomial.X_mul_divX_add]
  have h2 : Polynomial.aeval x q = (q.coeff 0 : R) + x * Polynomial.aeval x q.divX := by
    conv_lhs => rw [hdecomp]
    rw [map_add, map_mul, Polynomial.aeval_C, Polynomial.aeval_X]
    simp
  rw [hqx] at h2
  linear_combination -h2

section fracfield

variable (R : Type*) [CommRing R] [IsDomain R] [CharZero R] [Module.Finite ℤ R]

theorem charZero_fractionRing : CharZero (FractionRing R) :=
  charZero_of_injective_algebraMap (IsFractionRing.injective R (FractionRing R))

theorem finiteDimensional_fractionRing :
    haveI := charZero_fractionRing R
    FiniteDimensional ℚ (FractionRing R) := by
  classical
  haveI := charZero_fractionRing R
  set K := FractionRing R
  obtain ⟨n, v, hv⟩ := Module.Finite.exists_fin (R := ℤ) (M := R)

  let w : Fin n → K := fun i => algebraMap R K (v i)
  have himg : ∀ r : R, algebraMap R K r ∈ Submodule.span ℚ (Set.range w) := by
    intro r
    have hr : r ∈ Submodule.span ℤ (Set.range v) := by rw [hv]; exact Submodule.mem_top
    refine Submodule.span_induction (p := fun r _ => algebraMap R K r ∈ Submodule.span ℚ (Set.range w))
      ?_ ?_ ?_ ?_ hr
    · rintro _ ⟨i, rfl⟩
      exact Submodule.subset_span ⟨i, rfl⟩
    · show algebraMap R K 0 ∈ _
      rw [map_zero]; exact zero_mem _
    · intro a b _ _ ha hb
      show algebraMap R K (a + b) ∈ _
      rw [map_add]; exact add_mem ha hb
    · intro c a _ ha
      show algebraMap R K (c • a) ∈ _
      rw [map_zsmul]
      exact Submodule.smul_of_tower_mem _ c ha
  have htop : Submodule.span ℚ (Set.range w) = ⊤ := by
    rw [eq_top_iff]
    intro z _
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := R) z
    have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
    obtain ⟨c, hc, y, hcy⟩ := exists_int_ne_zero_eq_mul hb0
    have hbK : algebraMap R K b ≠ 0 :=
      fun h => hb0 ((IsFractionRing.injective R K) (by rw [h, map_zero]))
    have hcK : (c : K) ≠ 0 := by exact_mod_cast hc
    have hby : algebraMap R K b * algebraMap R K y = (c : K) := by
      rw [← map_mul, ← hcy, map_intCast]
    have hyK : algebraMap R K y ≠ 0 := by
      intro h
      rw [h, mul_zero] at hby
      exact hcK hby.symm

    have hkey : algebraMap R K a / algebraMap R K b = (c : ℚ)⁻¹ • algebraMap R K (a * y) := by
      rw [Rat.smul_def, Rat.cast_inv, Rat.cast_intCast, ← hby, map_mul, inv_mul_eq_div,
        mul_div_mul_right _ _ hyK]
    rw [hkey]
    exact Submodule.smul_mem _ _ (himg _)
  exact ⟨⟨(Finset.univ.image w), by rw [Finset.coe_image, Finset.coe_univ, Set.image_univ, htop]⟩⟩

theorem numberField_fractionRing :
    haveI := charZero_fractionRing R
    NumberField (FractionRing R) := by
  haveI := charZero_fractionRing R
  haveI := finiteDimensional_fractionRing R
  exact NumberField.mk

end fracfield

open NumberField in

theorem nonempty_ringHom_zmod {R : Type*} [CommRing R] (K : Type*) [Field K] [NumberField K]
    (i : R →+* 𝓞 K) {ℓ : ℕ} (h : FrobeniusDensity.degOneCount K ℓ ≠ 0) :
    ℓ.Prime ∧ Nonempty (R →+* ZMod ℓ) := by
  classical
  unfold FrobeniusDensity.degOneCount at h
  by_cases hℓ : ℓ.Prime
  · rw [if_pos hℓ] at h
    obtain ⟨𝔮, -, h𝔮⟩ := Set.nonempty_of_ncard_ne_zero h
    have hcard : Nat.card (𝓞 K ⧸ 𝔮) = ℓ := h𝔮
    haveI : Finite (𝓞 K ⧸ 𝔮) := Nat.finite_of_card_ne_zero (by rw [hcard]; exact hℓ.ne_zero)
    letI : Fintype (𝓞 K ⧸ 𝔮) := Fintype.ofFinite _
    have hcard' : Fintype.card (𝓞 K ⧸ 𝔮) = ℓ := by rw [← Nat.card_eq_fintype_card, hcard]
    let e : ZMod ℓ ≃+* 𝓞 K ⧸ 𝔮 := ZMod.ringEquivOfPrime (𝓞 K ⧸ 𝔮) hℓ hcard'
    exact ⟨hℓ, ⟨e.symm.toRingHom.comp ((Ideal.Quotient.mk 𝔮).comp i)⟩⟩
  · rw [if_neg hℓ] at h
    exact absurd rfl h

theorem tendsto_log_sub_one : Tendsto (fun s : ℝ => Real.log (s - 1)) (𝓝[>] (1 : ℝ)) atBot := by
  have h1 : Tendsto (fun s : ℝ => s - 1) (𝓝[>] (1 : ℝ)) (𝓝[>] (0 : ℝ)) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · have : Tendsto (fun s : ℝ => s - 1) (𝓝 (1 : ℝ)) (𝓝 (1 - 1)) :=
        (continuous_sub_right (1 : ℝ)).tendsto 1
      rw [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact Set.mem_Ioi.mpr (sub_pos.mpr (Set.mem_Ioi.mp hs))
  exact Real.tendsto_log_nhdsGT_zero.comp h1

theorem infinite_setOf_degOneCount_ne_zero (K : Type*) [Field K] [NumberField K] :
    {ℓ : ℕ | FrobeniusDensity.degOneCount K ℓ ≠ 0}.Infinite := by
  intro hfin
  set S₀ : Finset ℕ := hfin.toFinset with hS₀
  have hzero : ∀ ℓ : ℕ, (if ℓ ∈ S₀ then (0 : ℝ) else (FrobeniusDensity.degOneCount K ℓ : ℝ)) = 0 := by
    intro ℓ
    split_ifs with hmem
    · rfl
    · have : ¬ (FrobeniusDensity.degOneCount K ℓ ≠ 0) := fun h => hmem (hfin.mem_toFinset.mpr h)
      push Not at this
      rw [this, Nat.cast_zero]
  have hbig := FrobeniusDensity.degOneSum_add_log_isBigO K S₀
  have hfun : (fun s : ℝ => (∑' ℓ : ℕ, (if ℓ ∈ S₀ then 0 else
      (FrobeniusDensity.degOneCount K ℓ : ℝ)) * (ℓ : ℝ) ^ (-s)) + Real.log (s - 1)) =
      fun s : ℝ => Real.log (s - 1) := by
    funext s
    simp only [hzero, zero_mul, tsum_zero, zero_add]
  rw [hfun] at hbig
  obtain ⟨c, hc⟩ := hbig.bound
  have hev₁ : ∀ᶠ s in 𝓝[>] (1 : ℝ), -c ≤ Real.log (s - 1) := by
    filter_upwards [hc] with s hs
    rw [Real.norm_eq_abs, norm_one, mul_one] at hs
    exact neg_le_of_abs_le hs
  have hev₂ : ∀ᶠ s in 𝓝[>] (1 : ℝ), Real.log (s - 1) ≤ -c - 1 :=
    tendsto_log_sub_one.eventually_le_atBot _
  obtain ⟨s, h1, h2⟩ := (hev₁.and hev₂).exists
  linarith

end DegreeOnePrimes

open DegreeOnePrimes in

theorem solution
    (R : Type) [CommRing R] [IsDomain R] [CharZero R] [Module.Finite ℤ R] :
    {ℓ : ℕ | ℓ.Prime ∧ Nonempty (R →+* ZMod ℓ)}.Infinite := by
  haveI := charZero_fractionRing R
  haveI := numberField_fractionRing R

  have hint : ∀ x : R, algebraMap R (FractionRing R) x ∈
      @integralClosure ℤ (FractionRing R) _ (FractionRing.field R).toCommRing
        (Ring.toIntAlgebra (FractionRing R)) := by
    intro x
    obtain ⟨p, hp, hpx⟩ := Algebra.IsIntegral.isIntegral (R := ℤ) x
    refine ⟨p, hp, ?_⟩
    have h := Polynomial.hom_eval₂ p (algebraMap ℤ R) (algebraMap R (FractionRing R)) x
    rw [hpx, map_zero] at h
    convert h.symm using 2 <;> first | rfl | exact Subsingleton.elim _ _
  let i : R →+* NumberField.RingOfIntegers (FractionRing R) :=
    { toFun := fun x => ⟨algebraMap R (FractionRing R) x, hint x⟩
      map_one' := NumberField.RingOfIntegers.ext (by
        simp [NumberField.RingOfIntegers.coe_eq_algebraMap]; rfl)
      map_mul' := fun x y => NumberField.RingOfIntegers.ext (by
        simp [NumberField.RingOfIntegers.coe_eq_algebraMap])
      map_zero' := NumberField.RingOfIntegers.ext (by
        simp [NumberField.RingOfIntegers.coe_eq_algebraMap]; rfl)
      map_add' := fun x y => NumberField.RingOfIntegers.ext (by
        simp [NumberField.RingOfIntegers.coe_eq_algebraMap]) }
  refine (infinite_setOf_degOneCount_ne_zero (FractionRing R)).mono ?_
  intro ℓ hℓ
  exact nonempty_ringHom_zmod (FractionRing R) i hℓ

end S_CommRing_infinite_setOf_prime_nonempty_ringHom_zmod_of_moduleFinite_int
end P2MW

-- merged from Theorems/Thm_CommRing_infinite_setOf_prime_nonempty_ringHom_zmod_of_moduleFinite_int.lean
section
attribute [-instance] FrobeniusDensity.liesOver_ratBelow FrobeniusDensity.isMaximal_ratPrimeIdeal
attribute [-simp] TaylorWiles.Seed.mk.injEq TaylorWiles.Seed.mk.sizeOf_spec

set_option autoImplicit false

theorem CommRing.infinite_setOf_prime_nonempty_ringHom_zmod_of_moduleFinite_int
    (R : Type) [CommRing R] [IsDomain R] [CharZero R] [Module.Finite ℤ R] :
    {ℓ : ℕ | ℓ.Prime ∧ Nonempty (R →+* ZMod ℓ)}.Infinite := by p2m_exact_reverting @_root_.P2MW.S_CommRing_infinite_setOf_prime_nonempty_ringHom_zmod_of_moduleFinite_int.solution

end
