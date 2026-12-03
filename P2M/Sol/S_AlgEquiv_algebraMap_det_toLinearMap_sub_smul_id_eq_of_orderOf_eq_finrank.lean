import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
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
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgEquiv_algebraMap_det_toLinearMap_sub_smul_id_eq_of_orderOf_eq_finrank

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial Module

namespace P2mDetSigma

variable {F E : Type} [Field F] [Field E] [Algebra F E] [FiniteDimensional F E] (σ : E ≃ₐ[F] E)

noncomputable def T (c : E) : Module.End F E :=
  (σ.symm : E →ₐ[F] E).toLinearMap ∘ₗ LinearMap.mulLeft F c

theorem T_apply (c y : E) : T σ c y = σ.symm (c * y) := rfl

noncomputable def cf (c : E) (i : ℕ) : E := ∏ j ∈ Finset.range i, (σ.symm ^ (j + 1)) c

theorem cf_zero (c : E) : cf σ c 0 = 1 := by simp [cf]

theorem cf_succ (c : E) (i : ℕ) : cf σ c (i + 1) = σ.symm c * σ.symm (cf σ c i) := by
  unfold cf
  rw [Finset.prod_range_succ', zero_add, pow_one, map_prod, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [← AlgEquiv.mul_apply, ← pow_succ']

theorem cf_ne_zero {c : E} (hc : c ≠ 0) (i : ℕ) : cf σ c i ≠ 0 := by
  unfold cf
  exact Finset.prod_ne_zero_iff.2 fun j _ => (map_ne_zero_iff _ (σ.symm ^ (j + 1)).injective).2 hc

theorem T_pow_apply (c : E) (i : ℕ) (y : E) : (T σ c ^ i) y = cf σ c i * (σ.symm ^ i) y := by
  induction i generalizing y with
  | zero => simp [cf_zero]
  | succ i ih =>
      rw [pow_succ', Module.End.mul_apply, ih, T_apply, map_mul, map_mul, cf_succ, pow_succ',
        AlgEquiv.mul_apply]
      ring

theorem sub_smul_eq_comp (c : E) :
    (σ : E →ₐ[F] E).toLinearMap - c • (LinearMap.id : E →ₗ[F] E) =
      (σ : E →ₐ[F] E).toLinearMap ∘ₗ (1 - T σ c) := by
  ext y
  simp [T_apply, map_mul]

variable (hσ : orderOf σ = finrank F E)
include hσ

theorem symm_pow_finrank : σ.symm ^ finrank F E = 1 := by
  have h : σ.symm = σ⁻¹ := rfl
  rw [h, inv_pow, ← hσ, pow_orderOf_eq_one, inv_one]

theorem orderOf_symm : orderOf σ.symm = finrank F E := by
  have h : σ.symm = σ⁻¹ := rfl
  rw [h, orderOf_inv, hσ]

theorem isGalois : IsGalois F E := by
  classical
  apply IsGalois.of_card_aut_eq_finrank
  rw [Nat.card_eq_fintype_card]
  refine le_antisymm AlgEquiv.card_le ?_
  rw [← hσ]
  exact orderOf_le_card_univ

theorem image_pow_range_eq_univ [DecidableEq (E ≃ₐ[F] E)] :
    (Finset.range (finrank F E)).image (fun i => σ ^ i) = Finset.univ := by
  classical
  apply Finset.eq_univ_of_card
  rw [Finset.card_image_of_injOn, Finset.card_range]
  · haveI := isGalois σ hσ
    rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]
  · intro i hi j hj hij
    exact pow_injOn_Iio_orderOf (by simpa [hσ] using hi) (by simpa [hσ] using hj) hij

theorem prod_pow_eq_norm (c : E) :
    ∏ i ∈ Finset.range (finrank F E), (σ ^ i) c = algebraMap F E (Algebra.norm F c) := by
  classical
  haveI := isGalois σ hσ
  rw [Algebra.norm_eq_prod_automorphisms, ← image_pow_range_eq_univ σ hσ, Finset.prod_image]
  intro i hi j hj hij
  exact pow_injOn_Iio_orderOf (by simpa [hσ] using hi) (by simpa [hσ] using hj) hij

theorem cf_finrank (c : E) : cf σ c (finrank F E) = ∏ i ∈ Finset.range (finrank F E), (σ ^ i) c := by
  unfold cf
  rw [← Finset.prod_range_reflect (fun i => (σ ^ i) c) (finrank F E)]
  refine Finset.prod_congr rfl fun j hj => ?_
  rw [Finset.mem_range] at hj
  congr 1
  have h : σ.symm = σ⁻¹ := rfl
  rw [h, inv_pow, inv_eq_iff_mul_eq_one, ← pow_add,
    show j + 1 + (finrank F E - 1 - j) = finrank F E by omega, ← hσ, pow_orderOf_eq_one]

theorem T_pow_finrank (c : E) :
    T σ c ^ finrank F E = algebraMap F (Module.End F E) (Algebra.norm F c) := by
  ext y
  rw [T_pow_apply, symm_pow_finrank σ hσ, AlgEquiv.one_apply, cf_finrank σ hσ, prod_pow_eq_norm σ hσ,
    Module.algebraMap_end_apply, Algebra.smul_def]

theorem eq_zero_of_aeval_eq_zero {c : E} (hc : c ≠ 0) (p : F[X]) (hp : p.natDegree < finrank F E)
    (hp0 : aeval (T σ c) p = 0) : p = 0 := by
  classical
  set n := finrank F E with hn

  let g : Fin n → (E →* E) := fun i => ((σ.symm ^ (i : ℕ) : E ≃ₐ[F] E) : E →* E)
  have hg : Function.Injective g := by
    intro i j hij
    have h2 : σ.symm ^ (i : ℕ) = σ.symm ^ (j : ℕ) := AlgEquiv.ext fun y => DFunLike.congr_fun hij y
    have h3 := pow_injOn_Iio_orderOf (x := σ.symm)
      (by rw [Set.mem_Iio, orderOf_symm σ hσ]; exact i.2) (by rw [Set.mem_Iio, orderOf_symm σ hσ]; exact j.2) h2
    exact Fin.ext h3
  have hli : LinearIndependent E (fun i : Fin n => (g i : E → E)) :=
    (linearIndependent_monoidHom E E).comp g hg

  have hsum : ∑ i : Fin n, (algebraMap F E (p.coeff i) * cf σ c i) • (g i : E → E) = 0 := by
    funext y
    have h := congrArg (fun f : Module.End F E => f y) hp0
    simp only [LinearMap.zero_apply] at h
    rw [aeval_eq_sum_range' hp, LinearMap.coe_sum, Finset.sum_apply] at h
    rw [Finset.sum_apply, Pi.zero_apply, ← h, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [LinearMap.smul_apply, T_pow_apply, Pi.smul_apply, smul_eq_mul, Algebra.smul_def, mul_assoc]
    rfl
  have hcoef := Fintype.linearIndependent_iff.1 hli _ hsum
  ext i
  rw [coeff_zero]
  by_cases hi : i < n
  · have h := hcoef ⟨i, hi⟩
    rcases mul_eq_zero.1 h with h | h
    · exact (map_eq_zero_iff _ (algebraMap F E).injective).1 h
    · exact absurd h (cf_ne_zero σ hc i)
  · exact coeff_eq_zero_of_natDegree_lt (lt_of_lt_of_le hp (not_lt.1 hi))

theorem charpoly_T (c : E) : (T σ c).charpoly = X ^ finrank F E - C (Algebra.norm F c) := by
  set n := finrank F E with hn
  have hn0 : 0 < n := finrank_pos
  have hPmonic : (X ^ n - C (Algebra.norm F c) : F[X]).Monic := monic_X_pow_sub_C _ hn0.ne'
  have hPdeg : (X ^ n - C (Algebra.norm F c) : F[X]).natDegree = n := natDegree_X_pow_sub_C
  by_cases hc : c = 0
  · subst hc
    have hT : T σ (0 : E) = 0 := by ext y; simp [T_apply]
    rw [hT, LinearMap.charpoly_zero, Algebra.norm_zero, map_zero, sub_zero]

  have haeval : aeval (T σ c) (X ^ n - C (Algebra.norm F c) : F[X]) = 0 := by
    rw [map_sub, aeval_X_pow, aeval_C, T_pow_finrank σ hσ, sub_self]

  have hmin_dvd : minpoly F (T σ c) ∣ X ^ n - C (Algebra.norm F c) := minpoly.dvd F _ haeval
  have hint : IsIntegral F (T σ c) := LinearMap.isIntegral _
  have hmin_deg : n ≤ (minpoly F (T σ c)).natDegree := by
    by_contra h
    have h' : (minpoly F (T σ c)).natDegree < n := not_le.1 h
    exact minpoly.ne_zero hint (eq_zero_of_aeval_eq_zero σ hσ hc _ h' (minpoly.aeval F _))
  have hmin_eq : minpoly F (T σ c) = X ^ n - C (Algebra.norm F c) := by
    refine (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) hPmonic hmin_dvd ?_).symm
    rw [hPdeg]; exact hmin_deg

  have hchar_dvd : minpoly F (T σ c) ∣ (T σ c).charpoly := LinearMap.minpoly_dvd_charpoly _
  refine eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) (LinearMap.charpoly_monic _) hchar_dvd ?_
    |>.trans hmin_eq
  rw [LinearMap.charpoly_natDegree, hmin_eq, hPdeg]

theorem det_one_sub_T (c : E) : LinearMap.det (1 - T σ c) = 1 - Algebra.norm F c := by
  have h := LinearMap.eval_charpoly (T σ c) 1
  rw [charpoly_T σ hσ, map_one] at h
  rw [← h]
  simp

theorem det_sigma : LinearMap.det ((σ : E →ₐ[F] E).toLinearMap) = (-1) ^ (finrank F E + 1) := by

  have hT1 : T σ (1 : E) = (σ.symm : E →ₐ[F] E).toLinearMap := by ext y; simp [T_apply]
  have hdet_symm : LinearMap.det ((σ.symm : E →ₐ[F] E).toLinearMap) = (-1) ^ (finrank F E + 1) := by
    rw [← hT1, LinearMap.det_eq_sign_charpoly_coeff, charpoly_T σ hσ, map_one]
    have hn0 : 0 < finrank F E := finrank_pos
    rw [coeff_sub, coeff_X_pow, coeff_C_zero, if_neg hn0.ne, zero_sub, pow_succ, mul_neg_one]
  have hprod : LinearMap.det ((σ : E →ₐ[F] E).toLinearMap) *
      LinearMap.det ((σ.symm : E →ₐ[F] E).toLinearMap) = 1 := by
    rw [← LinearMap.det_comp]
    have : (σ : E →ₐ[F] E).toLinearMap ∘ₗ (σ.symm : E →ₐ[F] E).toLinearMap = LinearMap.id := by
      ext y; simp
    rw [this, LinearMap.det_id]
  rw [hdet_symm] at hprod
  have hu : ((-1 : F) ^ (finrank F E + 1)) * (-1) ^ (finrank F E + 1) = 1 := by
    rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  calc LinearMap.det ((σ : E →ₐ[F] E).toLinearMap)
      = LinearMap.det ((σ : E →ₐ[F] E).toLinearMap) * ((-1) ^ (finrank F E + 1) * (-1) ^ (finrank F E + 1)) := by
        rw [hu, mul_one]
    _ = (-1) ^ (finrank F E + 1) := by rw [← mul_assoc, hprod, one_mul]

theorem main (c : E) :
    algebraMap F E (LinearMap.det ((σ : E →ₐ[F] E).toLinearMap - c • (LinearMap.id : E →ₗ[F] E))) =
      (-1) ^ (finrank F E - 1) * (1 - ∏ i ∈ Finset.range (finrank F E), (σ ^ i) c) := by
  rw [sub_smul_eq_comp, LinearMap.det_comp, det_sigma σ hσ, det_one_sub_T σ hσ, prod_pow_eq_norm σ hσ,
    map_mul, map_pow, map_neg, map_one, map_sub, map_one]
  have hn0 : 0 < finrank F E := finrank_pos
  congr 1
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hn0
  rw [hk, zero_add, Nat.add_sub_cancel, pow_succ, pow_succ, mul_assoc, neg_one_mul, neg_neg, mul_one]

end P2mDetSigma

theorem solution
    (F E : Type) [Field F] [Field E] [Algebra F E] [FiniteDimensional F E]
    (σ : E ≃ₐ[F] E) (hσ : orderOf σ = Module.finrank F E) (c : E) :
    algebraMap F E (LinearMap.det ((σ : E →ₐ[F] E).toLinearMap - c • (LinearMap.id : E →ₗ[F] E))) =
      (-1) ^ (Module.finrank F E - 1) *
        (1 - ∏ i ∈ Finset.range (Module.finrank F E), (σ ^ i) c) :=
  P2mDetSigma.main σ hσ c

end S_AlgEquiv_algebraMap_det_toLinearMap_sub_smul_id_eq_of_orderOf_eq_finrank
end P2MW

-- merged from Theorems/Thm_AlgEquiv_algebraMap_det_toLinearMap_sub_smul_id_eq_of_orderOf_eq_finrank.lean
section
set_option autoImplicit false

theorem AlgEquiv.algebraMap_det_toLinearMap_sub_smul_id_eq_of_orderOf_eq_finrank
    (F E : Type) [Field F] [Field E] [Algebra F E] [FiniteDimensional F E]
    (σ : E ≃ₐ[F] E) (hσ : orderOf σ = Module.finrank F E) (c : E) :
    algebraMap F E (LinearMap.det ((σ : E →ₐ[F] E).toLinearMap - c • (LinearMap.id : E →ₗ[F] E))) =
      (-1) ^ (Module.finrank F E - 1) *
        (1 - ∏ i ∈ Finset.range (Module.finrank F E), (σ ^ i) c) := by p2m_exact_reverting @_root_.P2MW.S_AlgEquiv_algebraMap_det_toLinearMap_sub_smul_id_eq_of_orderOf_eq_finrank.solution

end
