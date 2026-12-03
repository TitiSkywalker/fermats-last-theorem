import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.AsTensorProduct
import Mathlib.RingTheory.AdicCompletion.LocalRing
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.Eisenstein.IsIntegral
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_IsDiscreteValuationRing_exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsLocalRing Polynomial

namespace CycloDVR

section AdicTransfer

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

theorem smul_top_pow_mul_le {I J : Ideal R} {c : ℕ} (hJI : J ^ c ≤ I) (n : ℕ) :
    (J ^ (c * n) • ⊤ : Submodule R M) ≤ I ^ n • ⊤ :=
  Submodule.smul_mono_left (by rw [pow_mul]; exact Ideal.pow_right_mono hJI n)

theorem isHausdorff_of_pow_le {I J : Ideal R} {c : ℕ} (hJI : J ^ c ≤ I) [h : IsHausdorff I M] :
    IsHausdorff J M := by
  refine ⟨fun x hx => IsHausdorff.haus h x fun n => ?_⟩
  exact (hx (c * n)).mono (smul_top_pow_mul_le hJI n)

theorem isPrecomplete_of_pow_le_of_le {I J : Ideal R} {c : ℕ} (hJI : J ^ c ≤ I) (hIJ : I ≤ J)
    [h : IsPrecomplete I M] : IsPrecomplete J M := by
  refine ⟨fun f hf => ?_⟩
  have hIJ' : ∀ n, (I ^ n • ⊤ : Submodule R M) ≤ J ^ n • ⊤ := fun n =>
    Submodule.smul_mono_left (Ideal.pow_right_mono hIJ n)
  obtain ⟨L, hL⟩ := IsPrecomplete.prec h (f := fun k => f (c * k + k)) fun {m n} hmn => by
    have h1 : f (c * m + m) ≡ f (c * n + n) [SMOD (J ^ (c * m + m) • ⊤ : Submodule R M)] :=
      hf (Nat.add_le_add (Nat.mul_le_mul_left c hmn) hmn)
    exact (h1.mono (Submodule.smul_mono_left (Ideal.pow_le_pow_right (Nat.le_add_right _ _)))).mono
      (smul_top_pow_mul_le hJI m)
  refine ⟨L, fun n => ?_⟩
  have h1 : f n ≡ f (c * n + n) [SMOD (J ^ n • ⊤ : Submodule R M)] := hf (Nat.le_add_left _ _)
  exact h1.trans ((hL n).mono (hIJ' n))

theorem isAdicComplete_of_pow_le_of_le {I J : Ideal R} {c : ℕ} (hJI : J ^ c ≤ I) (hIJ : I ≤ J)
    [IsAdicComplete I M] : IsAdicComplete J M :=
  { toIsHausdorff := isHausdorff_of_pow_le hJI
    toIsPrecomplete := isPrecomplete_of_pow_le_of_le hJI hIJ }

end AdicTransfer

section FiniteModule

open TensorProduct

universe u in
theorem isAdicComplete_of_finite {R : Type u} [CommRing R] [IsNoetherianRing R] (I : Ideal R)
    [IsAdicComplete I R] (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M] :
    IsAdicComplete I M := by
  rw [← AdicCompletion.of_bijective_iff]
  let e₁ : R ⊗[R] M ≃ₗ[R] AdicCompletion I R ⊗[R] M :=
    LinearEquiv.rTensor M (LinearEquiv.ofBijective (AdicCompletion.of I R)
      (AdicCompletion.of_bijective I R))
  let e₀ : M ≃ₗ[R] R ⊗[R] M := (TensorProduct.lid R M).symm
  have hcomp : (AdicCompletion.of I M : M → AdicCompletion I M) =
      (AdicCompletion.ofTensorProduct I M) ∘ e₁ ∘ e₀ := by
    funext x
    simp only [Function.comp_apply, e₀, e₁, TensorProduct.lid_symm_apply, LinearEquiv.rTensor_tmul,
      LinearEquiv.ofBijective_apply, AdicCompletion.ofTensorProduct_tmul]
    have : (AdicCompletion.of I R) 1 = (1 : AdicCompletion I R) := by
      change algebraMap R (AdicCompletion I R) 1 = 1
      exact map_one _
    rw [this, one_smul]
  rw [hcomp]
  exact (AdicCompletion.ofTensorProduct_bijective_of_finite_of_isNoetherian I M).comp
    (e₁.bijective.comp e₀.bijective)

end FiniteModule

section Eisenstein

variable (q : ℕ) [hq : Fact q.Prime] (W₀ : Type*) [CommRing W₀] [IsDomain W₀]
  [IsDiscreteValuationRing W₀]

theorem natCast_ne_zero (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) : (q : W₀) ≠ 0 := by
  intro h
  apply IsDiscreteValuationRing.not_a_field W₀
  rw [hW₀, h, Ideal.span_singleton_eq_bot]

theorem natCast_mem_maximalIdeal (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    (q : W₀) ∈ maximalIdeal W₀ :=
  hW₀ ▸ Ideal.mem_span_singleton_self _

theorem natCast_not_mem_sq (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    (q : W₀) ∉ (maximalIdeal W₀) ^ 2 := by
  have hq0 := natCast_ne_zero q W₀ hW₀
  have hqmem := natCast_mem_maximalIdeal q W₀ hW₀
  rw [hW₀, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
  rintro ⟨c, hc⟩
  have h1 : (q : W₀) * (1 - q * c) = 0 := by
    rw [mul_sub, mul_one, ← mul_assoc, ← sq, ← hc, sub_self]
  rcases mul_eq_zero.mp h1 with h | h
  · exact hq0 h
  · have hu : IsUnit (q : W₀) := IsUnit.of_mul_eq_one c (by rwa [sub_eq_zero, eq_comm] at h)
    exact (IsLocalRing.mem_maximalIdeal _).mp hqmem hu

theorem cyclotomic_comp_X_add_one_eq_map :
    (cyclotomic q W₀).comp (X + 1) = ((cyclotomic q ℤ).comp (X + 1)).map (Int.castRingHom W₀) := by
  rw [Polynomial.map_comp, map_cyclotomic_int]
  simp

theorem monic_cyclotomic_comp_X_add_one_int : ((cyclotomic q ℤ).comp (X + 1)).Monic := by
  rw [show (X + 1 : ℤ[X]) = X + C 1 by simp]
  exact (cyclotomic.monic q ℤ).comp (monic_X_add_C 1) (by rw [natDegree_X_add_C]; exact one_ne_zero)

theorem monic_cyclotomic_comp_X_add_one : ((cyclotomic q W₀).comp (X + 1)).Monic := by
  rw [cyclotomic_comp_X_add_one_eq_map]
  exact (monic_cyclotomic_comp_X_add_one_int q).map _

theorem natDegree_cyclotomic_comp_X_add_one :
    ((cyclotomic q W₀).comp (X + 1)).natDegree = ((cyclotomic q ℤ).comp (X + 1)).natDegree := by
  rw [cyclotomic_comp_X_add_one_eq_map, (monic_cyclotomic_comp_X_add_one_int q).natDegree_map]

theorem natDegree_cyclotomic_comp_X_add_one_int :
    ((cyclotomic q ℤ).comp (X + 1)).natDegree = q - 1 := by
  rw [natDegree_comp, natDegree_cyclotomic, Nat.totient_prime hq.out,
    show (X + 1 : ℤ[X]) = X + C 1 by simp, natDegree_X_add_C, mul_one]

theorem isEisensteinAt_cyclotomic_comp_X_add_one (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    ((cyclotomic q W₀).comp (X + 1)).IsEisensteinAt (maximalIdeal W₀) := by
  have hEz := cyclotomic_comp_X_add_one_isEisensteinAt q
  refine (monic_cyclotomic_comp_X_add_one q W₀).isEisensteinAt_of_mem_of_notMem
    (IsLocalRing.maximalIdeal.isMaximal W₀).ne_top ?_ ?_
  · intro n hn
    rw [natDegree_cyclotomic_comp_X_add_one] at hn
    have hmem : ((cyclotomic q ℤ).comp (X + 1)).coeff n ∈ Ideal.span {(q : ℤ)} := hEz.mem hn
    have hd : (q : ℤ) ∣ ((cyclotomic q ℤ).comp (X + 1)).coeff n := Ideal.mem_span_singleton.mp hmem
    rw [cyclotomic_comp_X_add_one_eq_map, coeff_map, hW₀, Ideal.mem_span_singleton]
    simpa using map_dvd (Int.castRingHom W₀) hd
  · have h0 : ((cyclotomic q W₀).comp (X + 1)).coeff 0 = (q : W₀) := by
      rw [coeff_zero_eq_eval_zero, eval_comp]
      simp [eval_one_cyclotomic_prime]
    rw [h0]
    exact natCast_not_mem_sq q W₀ hW₀

theorem irreducible_cyclotomic (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    Irreducible (cyclotomic q W₀) := by
  have hirr : Irreducible ((cyclotomic q W₀).comp (X + 1)) :=
    (isEisensteinAt_cyclotomic_comp_X_add_one q W₀ hW₀).irreducible
      (IsLocalRing.maximalIdeal.isMaximal W₀).isPrime
      (monic_cyclotomic_comp_X_add_one q W₀).isPrimitive
      (by
        rw [natDegree_cyclotomic_comp_X_add_one, natDegree_cyclotomic_comp_X_add_one_int]
        have := hq.out.two_le
        omega)
  have hcomp : (algEquivAevalXAddC (1 : W₀)) (cyclotomic q W₀) = (cyclotomic q W₀).comp (X + 1) := by
    rw [algEquivAevalXAddC_apply, comp_eq_aeval, map_one]
  rw [← MulEquiv.irreducible_iff (algEquivAevalXAddC (1 : W₀)).toMulEquiv]
  exact hcomp ▸ hirr

theorem prime_cyclotomic (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    Prime (cyclotomic q W₀) :=
  UniqueFactorizationMonoid.irreducible_iff_prime.mp (irreducible_cyclotomic q W₀ hW₀)

end Eisenstein

section Main

variable (q : ℕ) [hq : Fact q.Prime] (W₀ : Type) [CommRing W₀] [IsDomain W₀]
  [IsDiscreteValuationRing W₀]

abbrev O : Type := AdjoinRoot (cyclotomic q W₀)

noncomputable abbrev zeta : O q W₀ := AdjoinRoot.root (cyclotomic q W₀)

theorem aeval_cyclotomic_prime_eq_sum {S : Type*} [CommRing S] [Algebra W₀ S] (z : S) :
    aeval z (cyclotomic q W₀) = ∑ i ∈ Finset.range q, z ^ i := by
  rw [cyclotomic_prime, map_sum]
  simp

theorem sum_zeta_pow : (∑ i ∈ Finset.range q, (zeta q W₀) ^ i) = 0 := by
  rw [← aeval_cyclotomic_prime_eq_sum q W₀ (zeta q W₀), AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]

theorem zeta_sub_one_dvd_natCast : (zeta q W₀ - 1) ∣ (q : O q W₀) := by
  have h : (q : O q W₀) = -∑ i ∈ Finset.range q, ((zeta q W₀) ^ i - 1) := by
    rw [Finset.sum_sub_distrib, sum_zeta_pow]
    simp
  rw [h]
  refine (Finset.dvd_sum fun i _ => ?_).neg_right
  simpa using sub_dvd_pow_sub_pow (zeta q W₀) 1 i

theorem natCast_mem_span : (q : O q W₀) ∈ Ideal.span {zeta q W₀ - 1} :=
  Ideal.mem_span_singleton.mpr (zeta_sub_one_dvd_natCast q W₀)

theorem natCast_O_ne_zero (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) : (q : O q W₀) ≠ 0 := by
  intro h
  have hdeg : (cyclotomic q W₀).degree ≠ 0 := by
    rw [degree_cyclotomic, Nat.totient_prime hq.out]
    have := hq.out.two_le
    exact_mod_cast (show q - 1 ≠ 0 by omega)
  have hinj := AdjoinRoot.of.injective_of_degree_ne_zero hdeg
  apply natCast_ne_zero q W₀ hW₀
  apply hinj
  rw [map_natCast, map_zero]
  exact h

theorem isDomain (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) : IsDomain (O q W₀) :=
  AdjoinRoot.isDomain_of_prime (prime_cyclotomic q W₀ hW₀)

section Residue

variable (k : Type) [Field k] [CharP k q] (res₀ : W₀ →+* k)

theorem eval₂_one_cyclotomic : (cyclotomic q W₀).eval₂ res₀ 1 = 0 := by
  rw [eval₂_at_one, eval_one_cyclotomic_prime, map_natCast, CharP.cast_eq_zero]

noncomputable def res : O q W₀ →+* k :=
  AdjoinRoot.lift res₀ 1 (eval₂_one_cyclotomic q W₀ k res₀)

theorem res_of (w : W₀) : res q W₀ k res₀ (algebraMap W₀ (O q W₀) w) = res₀ w := by
  rw [AdjoinRoot.algebraMap_eq]
  exact AdjoinRoot.lift_of _

theorem res_zeta : res q W₀ k res₀ (zeta q W₀) = 1 :=
  AdjoinRoot.lift_root _

theorem res_surjective (hres₀ : Function.Surjective res₀) :
    Function.Surjective (res q W₀ k res₀) := fun y => by
  obtain ⟨w, rfl⟩ := hres₀ y
  exact ⟨algebraMap W₀ (O q W₀) w, res_of q W₀ k res₀ w⟩

theorem ker_res (hker₀ : RingHom.ker res₀ = maximalIdeal W₀)
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    RingHom.ker (res q W₀ k res₀) = Ideal.span {zeta q W₀ - 1} := by
  apply le_antisymm
  · intro x hx
    rw [RingHom.mem_ker] at hx
    rw [Ideal.mem_span_singleton]
    induction x using AdjoinRoot.induction_on with
    | ih p =>
      have hp : res q W₀ k res₀ (AdjoinRoot.mk _ p) = res₀ (p.eval 1) := by
        rw [res, AdjoinRoot.lift_mk, eval₂_at_one]
      rw [hp] at hx
      have h1 : p.eval 1 ∈ Ideal.span {(q : W₀)} := by
        rw [← hW₀, ← hker₀, RingHom.mem_ker]; exact hx
      obtain ⟨a, ha⟩ := Ideal.mem_span_singleton'.mp h1
      have hsplit : AdjoinRoot.mk (cyclotomic q W₀) p =
          AdjoinRoot.mk (cyclotomic q W₀) (p - C (p.eval 1)) +
            algebraMap W₀ (O q W₀) a * (q : O q W₀) := by
        rw [map_sub, AdjoinRoot.mk_C, ← ha, map_mul, map_natCast, ← AdjoinRoot.algebraMap_eq]
        ring
      rw [hsplit]
      refine dvd_add ?_ (dvd_mul_of_dvd_right (zeta_sub_one_dvd_natCast q W₀) _)
      have hd : (X - C (1 : W₀)) ∣ p - C (p.eval 1) := X_sub_C_dvd_sub_C_eval
      have := map_dvd (AdjoinRoot.mk (cyclotomic q W₀)) hd
      simpa [AdjoinRoot.mk_X, AdjoinRoot.mk_C] using this
  · rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, RingHom.mem_ker, map_sub,
      res_zeta, map_one, sub_self]

theorem isMaximal_span (hres₀ : Function.Surjective res₀) (hker₀ : RingHom.ker res₀ = maximalIdeal W₀)
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    (Ideal.span {zeta q W₀ - 1}).IsMaximal := by
  rw [← ker_res q W₀ k res₀ hker₀ hW₀]
  exact RingHom.ker_isMaximal_of_surjective _ (res_surjective q W₀ k res₀ hres₀)

end Residue

scoped instance : Module.Finite W₀ (O q W₀) := (cyclotomic.monic q W₀).finite_adjoinRoot

theorem zeta_sub_one_pow_mem (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    (zeta q W₀ - 1) ^ (q - 1) ∈ Ideal.span {(q : O q W₀)} := by
  haveI := isDomain q W₀ hW₀
  have hEis := isEisensteinAt_cyclotomic_comp_X_add_one q W₀ hW₀
  have hmo := monic_cyclotomic_comp_X_add_one q W₀
  have hroot : aeval (zeta q W₀ - 1) ((cyclotomic q W₀).comp (X + 1)) = 0 := by
    rw [aeval_comp]
    simp only [map_add, aeval_X, map_one, sub_add_cancel]
    rw [AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  have h := hEis.isWeaklyEisensteinAt.pow_natDegree_le_of_aeval_zero_of_monic_mem_map hroot hmo (q - 1)
    (by rw [hmo.natDegree_map, natDegree_cyclotomic_comp_X_add_one,
      natDegree_cyclotomic_comp_X_add_one_int])
  rw [hW₀, Ideal.map_span, Set.image_singleton, map_natCast] at h
  exact h

theorem span_pow_le (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    Ideal.span {zeta q W₀ - 1} ^ (q - 1) ≤ Ideal.span {(q : O q W₀)} := by
  rw [Ideal.span_singleton_pow, Ideal.span_singleton_le_iff_mem]
  exact zeta_sub_one_pow_mem q W₀ hW₀

theorem span_natCast_le : Ideal.span {(q : O q W₀)} ≤ Ideal.span {zeta q W₀ - 1} := by
  rw [Ideal.span_singleton_le_iff_mem]
  exact natCast_mem_span q W₀

theorem map_maximalIdeal (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    (maximalIdeal W₀).map (algebraMap W₀ (O q W₀)) = Ideal.span {(q : O q W₀)} := by
  rw [hW₀, Ideal.map_span, Set.image_singleton, map_natCast]

theorem isAdicComplete_span_natCast [IsAdicComplete (maximalIdeal W₀) W₀]
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    IsAdicComplete (Ideal.span {(q : O q W₀)}) (O q W₀) := by
  have hmod : IsAdicComplete (maximalIdeal W₀) (O q W₀) :=
    isAdicComplete_of_finite (maximalIdeal W₀) (O q W₀)
  rw [← map_maximalIdeal q W₀ hW₀]
  exact
    { toIsHausdorff := (IsHausdorff.map_algebraMap_iff (S := O q W₀)).mpr hmod.toIsHausdorff
      toIsPrecomplete := (IsPrecomplete.map_algebraMap_iff (S := O q W₀)).mpr hmod.toIsPrecomplete }

theorem isAdicComplete_span [IsAdicComplete (maximalIdeal W₀) W₀]
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)}) :
    IsAdicComplete (Ideal.span {zeta q W₀ - 1}) (O q W₀) :=
  haveI := isAdicComplete_span_natCast q W₀ hW₀
  isAdicComplete_of_pow_le_of_le (span_pow_le q W₀ hW₀) (span_natCast_le q W₀)

theorem isLocalRing [IsAdicComplete (maximalIdeal W₀) W₀]
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)})
    (k : Type) [Field k] [CharP k q] (res₀ : W₀ →+* k) (hres₀ : Function.Surjective res₀)
    (hker₀ : RingHom.ker res₀ = maximalIdeal W₀) : IsLocalRing (O q W₀) :=
  haveI := isMaximal_span q W₀ k res₀ hres₀ hker₀ hW₀
  haveI := isAdicComplete_span q W₀ hW₀
  isLocalRing_of_isAdicComplete_maximal (Ideal.span {zeta q W₀ - 1})

theorem maximalIdeal_eq [IsAdicComplete (maximalIdeal W₀) W₀]
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)})
    (k : Type) [Field k] [CharP k q] (res₀ : W₀ →+* k) (hres₀ : Function.Surjective res₀)
    (hker₀ : RingHom.ker res₀ = maximalIdeal W₀) :
    @maximalIdeal (O q W₀) _ (isLocalRing q W₀ hW₀ k res₀ hres₀ hker₀) = Ideal.span {zeta q W₀ - 1} :=
  letI := isLocalRing q W₀ hW₀ k res₀ hres₀ hker₀
  (IsLocalRing.eq_maximalIdeal (isMaximal_span q W₀ k res₀ hres₀ hker₀ hW₀)).symm

theorem isDiscreteValuationRing [IsAdicComplete (maximalIdeal W₀) W₀]
    (hW₀ : maximalIdeal W₀ = Ideal.span {(q : W₀)})
    (k : Type) [Field k] [CharP k q] (res₀ : W₀ →+* k) (hres₀ : Function.Surjective res₀)
    (hker₀ : RingHom.ker res₀ = maximalIdeal W₀) :
    @IsDiscreteValuationRing (O q W₀) _ (isDomain q W₀ hW₀) := by
  letI := isDomain q W₀ hW₀
  letI := isLocalRing q W₀ hW₀ k res₀ hres₀ hker₀
  have hmax := maximalIdeal_eq q W₀ hW₀ k res₀ hres₀ hker₀
  have hnf : ¬IsField (O q W₀) := by
    rw [IsLocalRing.isField_iff_maximalIdeal_eq, hmax]
    intro h
    apply natCast_O_ne_zero q W₀ hW₀
    have := natCast_mem_span q W₀
    rw [h] at this
    exact (Submodule.mem_bot _).mp this
  have hprinc : (maximalIdeal (O q W₀)).IsPrincipal := ⟨⟨zeta q W₀ - 1, hmax⟩⟩
  exact ((IsDiscreteValuationRing.TFAE (O q W₀) hnf).out 0 4).mpr hprinc

theorem existsUnique_algHom (S : Type) [CommRing S] [Algebra W₀ S] (z : S)
    (hz : (∑ i ∈ Finset.range q, z ^ i) = 0) :
    ∃! f : O q W₀ →ₐ[W₀] S, f (zeta q W₀) = z := by
  have hz' : (cyclotomic q W₀).eval₂ (Algebra.ofId W₀ S) z = 0 := by
    have := aeval_cyclotomic_prime_eq_sum q W₀ z
    rw [hz, aeval_def] at this
    exact this
  refine ⟨AdjoinRoot.liftAlgHom (cyclotomic q W₀) (Algebra.ofId W₀ S) z hz',
    AdjoinRoot.liftAlgHom_root _ _ _ _, fun g hg => ?_⟩
  apply AdjoinRoot.algHom_ext
  rw [hg, AdjoinRoot.liftAlgHom_root]

end Main

end CycloDVR
p2m_reactivate "P2MW.S_IsDiscreteValuationRing_exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime.CycloDVR"

open CycloDVR in
theorem solution
    (q : ℕ) [Fact q.Prime]
    (W₀ : Type) [CommRing W₀] [IsDomain W₀] [IsDiscreteValuationRing W₀]
    [IsAdicComplete (IsLocalRing.maximalIdeal W₀) W₀] (hW₀ : IsLocalRing.maximalIdeal W₀ = Ideal.span {(q : W₀)})
    (k : Type) [Field k] [CharP k q]
    (res₀ : W₀ →+* k) (hres₀ : Function.Surjective res₀) (hker₀ : RingHom.ker res₀ = IsLocalRing.maximalIdeal W₀) :
    ∃ (𝒪 : Type) (_ : CommRing 𝒪) (_ : IsDomain 𝒪) (_ : IsDiscreteValuationRing 𝒪) (_ : Algebra W₀ 𝒪)
      (_ : IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪) (ζ : 𝒪) (res : 𝒪 →+* k),
      (∑ i ∈ Finset.range q, ζ ^ i) = 0 ∧
      IsLocalRing.maximalIdeal 𝒪 = Ideal.span {ζ - 1} ∧
      Function.Surjective res ∧ RingHom.ker res = IsLocalRing.maximalIdeal 𝒪 ∧
      (∀ w : W₀, res (algebraMap W₀ 𝒪 w) = res₀ w) ∧
      (∀ (S : Type) [CommRing S] [Algebra W₀ S] (z : S), (∑ i ∈ Finset.range q, z ^ i) = 0 →
        ∃! f : 𝒪 →ₐ[W₀] S, f ζ = z) := by
  letI hdom := isDomain q W₀ hW₀
  letI hdvr := isDiscreteValuationRing q W₀ hW₀ k res₀ hres₀ hker₀
  have hmax : IsLocalRing.maximalIdeal (O q W₀) = Ideal.span {zeta q W₀ - 1} :=
    (IsLocalRing.eq_maximalIdeal (isMaximal_span q W₀ k res₀ hres₀ hker₀ hW₀)).symm
  have hcomp : IsAdicComplete (IsLocalRing.maximalIdeal (O q W₀)) (O q W₀) := by
    rw [hmax]; exact isAdicComplete_span q W₀ hW₀
  refine ⟨O q W₀, inferInstance, hdom, hdvr, inferInstance, hcomp, zeta q W₀, res q W₀ k res₀,
    sum_zeta_pow q W₀, hmax, res_surjective q W₀ k res₀ hres₀, ?_, res_of q W₀ k res₀,
    fun S _ _ z hz => existsUnique_algHom q W₀ S z hz⟩
  rw [hmax, ker_res q W₀ k res₀ hker₀ hW₀]

end S_IsDiscreteValuationRing_exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

theorem IsDiscreteValuationRing.exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime
    (q : ℕ) [Fact q.Prime]
    (W₀ : Type) [CommRing W₀] [IsDomain W₀] [IsDiscreteValuationRing W₀]
    [IsAdicComplete (IsLocalRing.maximalIdeal W₀) W₀] (hW₀ : IsLocalRing.maximalIdeal W₀ = Ideal.span {(q : W₀)})
    (k : Type) [Field k] [CharP k q]
    (res₀ : W₀ →+* k) (hres₀ : Function.Surjective res₀) (hker₀ : RingHom.ker res₀ = IsLocalRing.maximalIdeal W₀) :
    ∃ (𝒪 : Type) (_ : CommRing 𝒪) (_ : IsDomain 𝒪) (_ : IsDiscreteValuationRing 𝒪) (_ : Algebra W₀ 𝒪)
      (_ : IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪) (ζ : 𝒪) (res : 𝒪 →+* k),
      (∑ i ∈ Finset.range q, ζ ^ i) = 0 ∧
      IsLocalRing.maximalIdeal 𝒪 = Ideal.span {ζ - 1} ∧
      Function.Surjective res ∧ RingHom.ker res = IsLocalRing.maximalIdeal 𝒪 ∧
      (∀ w : W₀, res (algebraMap W₀ 𝒪 w) = res₀ w) ∧
      (∀ (S : Type) [CommRing S] [Algebra W₀ S] (z : S), (∑ i ∈ Finset.range q, z ^ i) = 0 →
        ∃! f : 𝒪 →ₐ[W₀] S, f ζ = z) := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_cyclotomic_dvr_of_maximalIdeal_eq_span_prime.solution

end
