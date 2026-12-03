import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Evaluation
import Mathlib.RingTheory.PowerSeries.WeierstrassPreparation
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPowerSeries.Evaluation
import Mathlib.RingTheory.Polynomial.Eisenstein.Distinguished
import Mathlib.RingTheory.PowerSeries.CoeffMulMem
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.PiTopology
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

namespace P2MW.S_PowerSeries_exists_ringHom_valuationSubring_map_eq_zero_of_constantCoeff_mem_maximalIdeal

namespace PowerSeries
p2m_export "PowerSeries" "IsWeierstrassFactorizationAt.algEquivQuotient_apply IsWeierstrassFactorizationAt isUnit_constantCoeff mk exists_isWeierstrassFactorization aeval eq_X_mul_shift_add_const C_eq_algebraMap IsWeierstrassFactorizationAt.algEquivQuotient constantCoeff IsWeierstrassFactorization coe_one coe_X weierstrassUnit ext map C coeff X weierstrassDistinguished isWeierstrassFactorization_weierstrassDistinguished_weierstrassUnit"
namespace WeierstrassZero
p2m_open "PowerSeries"

open Polynomial IsLocalRing

variable {A : Type*} [CommRing A]

theorem valuation_root_lt_one {Ω : Type*} [Field Ω] [Algebra A Ω] (V : ValuationSubring Ω)
    {I : Ideal A} (hdom : ∀ a ∈ I, algebraMap A Ω a ∈ V.nonunits)
    {P : A[X]} (hP : P.IsDistinguishedAt I)
    {t : Ω} (ht : Polynomial.aeval t P = 0) : V.valuation t < 1 := by
  by_contra hlt
  rw [not_lt] at hlt
  set v := V.valuation with hv
  have ht0 : t ≠ 0 := by
    rintro rfl
    simp at hlt
  have hvt0 : v t ≠ 0 := by simpa using ht0

  have hsum : Polynomial.aeval t P =
      ∑ i ∈ Finset.range (P.natDegree + 1), algebraMap A Ω (P.coeff i) * t ^ i := by
    rw [Polynomial.aeval_eq_sum_range]
    simp [Algebra.smul_def]
  rw [Finset.sum_range_succ, hP.monic.coeff_natDegree, map_one, one_mul] at hsum
  set n := P.natDegree with hn
  have hpow : t ^ n = -∑ i ∈ Finset.range n, algebraMap A Ω (P.coeff i) * t ^ i := by
    have := ht
    rw [hsum] at this
    linear_combination this

  have hterm : ∀ i ∈ Finset.range n, v (algebraMap A Ω (P.coeff i) * t ^ i) < v t ^ n := by
    intro i hi
    have hi' : i < n := Finset.mem_range.mp hi
    have hcoeff : v (algebraMap A Ω (P.coeff i)) < 1 :=
      (ValuationSubring.mem_nonunits_iff (A := V)).mp (hdom _ (hP.mem hi'))
    have hle : v t ^ i ≤ v t ^ n := pow_le_pow_right₀ hlt hi'.le
    have hne : v t ^ n ≠ 0 := pow_ne_zero _ hvt0
    calc v (algebraMap A Ω (P.coeff i) * t ^ i)
        = v (algebraMap A Ω (P.coeff i)) * v t ^ i := by rw [map_mul, map_pow]
      _ ≤ v (algebraMap A Ω (P.coeff i)) * v t ^ n := by gcongr
      _ < 1 * v t ^ n := by
          exact mul_lt_mul_of_pos_right hcoeff (pos_iff_ne_zero.mpr hne)
      _ = v t ^ n := one_mul _
  have hlt' : v (∑ i ∈ Finset.range n, algebraMap A Ω (P.coeff i) * t ^ i) < v t ^ n :=
    Valuation.map_sum_lt v (pow_ne_zero _ hvt0) hterm
  have : v (t ^ n) < v t ^ n := by
    rw [hpow, Valuation.map_neg]
    exact hlt'
  rw [map_pow] at this
  exact lt_irrefl _ this

variable [IsLocalRing A]

theorem natDegree_pos_of_isWeierstrassFactorization {F : A⟦X⟧} {P : A[X]} {u : A⟦X⟧}
    (H : F.IsWeierstrassFactorization P u) (hF₀ : PowerSeries.constantCoeff F ∈ maximalIdeal A) :
    0 < P.natDegree := by
  rw [Nat.pos_iff_ne_zero]
  intro h0
  have hP1 : P = 1 := by
    exact Polynomial.eq_one_of_monic_natDegree_zero H.isDistinguishedAt.monic h0
  have hunit : IsUnit F := by
    rw [H.eq_mul, hP1, Polynomial.coe_one, one_mul]
    exact H.isUnit
  have : IsUnit (PowerSeries.constantCoeff F) := PowerSeries.isUnit_constantCoeff F hunit
  exact (IsLocalRing.mem_maximalIdeal _ |>.mp hF₀) this

end PowerSeries.WeierstrassZero

open PowerSeries.WeierstrassZero Polynomial IsLocalRing in
theorem solution
    {A : Type*} [CommRing A] [IsLocalRing A] [IsAdicComplete (IsLocalRing.maximalIdeal A) A]
    (F : PowerSeries A) (hF₀ : PowerSeries.constantCoeff F ∈ IsLocalRing.maximalIdeal A)
    (hF : PowerSeries.map (IsLocalRing.residue A) F ≠ 0)
    {Ω : Type*} [Field Ω] [IsAlgClosed Ω] [Algebra A Ω] (V : ValuationSubring Ω)
    (hAV : ∀ a : A, algebraMap A Ω a ∈ V)
    (hdom : ∀ a ∈ IsLocalRing.maximalIdeal A, algebraMap A Ω a ∈ V.nonunits) :
    ∃ φ : PowerSeries A →+* V,
      (∀ a : A, (φ (PowerSeries.C a) : Ω) = algebraMap A Ω a) ∧
      φ PowerSeries.X ∈ IsLocalRing.maximalIdeal V ∧
      (∀ G : PowerSeries A, PowerSeries.constantCoeff G ∈ IsLocalRing.maximalIdeal A →
        φ G ∈ IsLocalRing.maximalIdeal V) ∧
      (∀ G : PowerSeries A, IsLocalRing.residue V (φ G) =
        IsLocalRing.residue V (φ (PowerSeries.C (PowerSeries.constantCoeff G)))) ∧
      IsIntegral A (φ PowerSeries.X : Ω) ∧
      (∀ G : PowerSeries A, (φ G : Ω) ∈ Algebra.adjoin A {(φ PowerSeries.X : Ω)}) ∧
      φ F = 0 := by
  classical

  have H := F.isWeierstrassFactorization_weierstrassDistinguished_weierstrassUnit hF
  set P : A[X] := F.weierstrassDistinguished hF with hPdef
  set u : PowerSeries A := F.weierstrassUnit hF with hudef
  have hPdist : P.IsDistinguishedAt (maximalIdeal A) := H.isDistinguishedAt
  have hPmonic : P.Monic := hPdist.monic
  have hdeg : 0 < P.natDegree := natDegree_pos_of_isWeierstrassFactorization H hF₀

  obtain ⟨t₀, ht₀⟩ : ∃ t : Ω, Polynomial.aeval t P = 0 := by
    have hd : (P.map (algebraMap A Ω)).degree ≠ 0 := by
      rw [Polynomial.Monic.degree_map hPmonic]
      exact fun h => (Nat.pos_iff_ne_zero.mp hdeg)
        (Polynomial.natDegree_eq_zero_iff_degree_le_zero.mpr h.le)
    obtain ⟨t, ht⟩ := IsAlgClosed.exists_root _ hd
    exact ⟨t, by rwa [Polynomial.aeval_def, ← Polynomial.eval_map]⟩
  have hvt₀ : V.valuation t₀ < 1 := valuation_root_lt_one V hdom hPdist ht₀
  have ht₀V : t₀ ∈ V := V.mem_of_valuation_le_one _ hvt₀.le
  have ht₀nu : t₀ ∈ V.nonunits := (ValuationSubring.mem_nonunits_iff (A := V)).mpr hvt₀

  set e := H.algEquivQuotient with hedef
  have hker : ∀ a ∈ Ideal.span ({P} : Set A[X]), Polynomial.aeval t₀ a = 0 := by
    intro a ha
    obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    simp [ht₀]
  set ψ₀ : (A[X] ⧸ Ideal.span ({P} : Set A[X])) →ₐ[A] Ω :=
    Ideal.Quotient.liftₐ (Ideal.span ({P} : Set A[X])) (Polynomial.aeval t₀) hker with hψ₀def
  have hψ₀mk : ∀ r : A[X], ψ₀ (Ideal.Quotient.mk _ r) = Polynomial.aeval t₀ r := fun r => rfl
  set ψ : PowerSeries A →ₐ[A] Ω :=
    (ψ₀.comp (e.symm : (PowerSeries A ⧸ Ideal.span ({F} : Set (PowerSeries A))) →ₐ[A]
      (A[X] ⧸ Ideal.span ({P} : Set A[X])))).comp
      (Ideal.Quotient.mkₐ A (Ideal.span ({F} : Set (PowerSeries A)))) with hψdef
  have hψapply : ∀ G : PowerSeries A, ψ G = ψ₀ (e.symm (Ideal.Quotient.mk _ G)) := fun G => rfl

  have he_mk : ∀ r : A[X], e (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ (r : PowerSeries A) := by
    intro r
    rw [hedef, PowerSeries.IsWeierstrassFactorizationAt.algEquivQuotient_apply,
      Ideal.quotientMapₐ]
    simp [Ideal.quotientMap_mk, Ideal.quotientEquivAlgOfEq_mk]
  have hψcoe : ∀ r : A[X], ψ (r : PowerSeries A) = Polynomial.aeval t₀ r := by
    intro r
    rw [hψapply, ← he_mk, AlgEquiv.symm_apply_apply, hψ₀mk]
  have hψX : ψ PowerSeries.X = t₀ := by
    have := hψcoe Polynomial.X
    rwa [Polynomial.coe_X, Polynomial.aeval_X] at this
  have hψC : ∀ a : A, ψ (PowerSeries.C a) = algebraMap A Ω a := by
    intro a
    rw [PowerSeries.C_eq_algebraMap, AlgHom.commutes]

  have hψpoly : ∀ G : PowerSeries A, ∃ r : A[X], ψ G = Polynomial.aeval t₀ r := by
    intro G
    obtain ⟨r, hr⟩ := Ideal.Quotient.mk_surjective (e.symm (Ideal.Quotient.mk _ G))
    refine ⟨r, ?_⟩
    rw [hψapply, ← hr, hψ₀mk]
  have hψmem : ∀ G : PowerSeries A, ψ G ∈ V := by
    intro G
    obtain ⟨r, hr⟩ := hψpoly G
    rw [hr]
    have hrange : Polynomial.aeval t₀ r ∈ Algebra.adjoin A {t₀} := by
      rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨r, rfl⟩

    have hadj : (Algebra.adjoin A {t₀} : Subalgebra A Ω) ≤
        { carrier := V, mul_mem' := V.mul_mem _ _, one_mem' := V.one_mem,
          add_mem' := V.add_mem _ _, zero_mem' := V.zero_mem,
          algebraMap_mem' := hAV } := by
      rw [Algebra.adjoin_le_iff]
      rintro _ rfl
      exact ht₀V
    exact hadj hrange
  have hψF : ψ F = 0 := by
    rw [hψapply]
    have : (Ideal.Quotient.mk (Ideal.span ({F} : Set (PowerSeries A))) F) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self F)
    rw [this, map_zero, map_zero]

  let φ : PowerSeries A →+* V := (ψ : PowerSeries A →+* Ω).codRestrict V hψmem
  have hφ : ∀ G, (φ G : Ω) = ψ G := fun G => rfl
  have hφX : φ PowerSeries.X ∈ maximalIdeal V := by
    rw [← ValuationSubring.coe_mem_nonunits_iff, hφ, hψX]
    exact ht₀nu
  have hmax : ∀ G : PowerSeries A, PowerSeries.constantCoeff G ∈ maximalIdeal A →
      φ G ∈ maximalIdeal V := by
    intro G hG

    rw [PowerSeries.eq_X_mul_shift_add_const G, map_add, map_mul]
    refine Ideal.add_mem _ (Ideal.mul_mem_right _ _ hφX) ?_
    rw [← ValuationSubring.coe_mem_nonunits_iff, hφ, hψC]
    exact hdom _ hG
  refine ⟨φ, ?_, hφX, hmax, ?_, ?_, ?_, ?_⟩
  · intro a
    rw [hφ, hψC]
  · intro G
    rw [← sub_eq_zero, ← map_sub, ← map_sub, IsLocalRing.residue_eq_zero_iff]
    exact hmax _ (by simp)
  · refine ⟨P, hPmonic, ?_⟩
    rw [hφ, hψX, ← Polynomial.aeval_def, ht₀]
  · intro G
    obtain ⟨r, hr⟩ := hψpoly G
    rw [hφ, hφ, hψX, hr, Algebra.adjoin_singleton_eq_range_aeval]
    exact ⟨r, rfl⟩
  · exact Subtype.ext (by rw [hφ, hψF]; rfl)

end S_PowerSeries_exists_ringHom_valuationSubring_map_eq_zero_of_constantCoeff_mem_maximalIdeal
end P2MW

-- merged from Theorems/Thm_PowerSeries_exists_ringHom_valuationSubring_map_eq_zero_of_constantCoeff_mem_maximalIdeal.lean
section
theorem PowerSeries.exists_ringHom_valuationSubring_map_eq_zero_of_constantCoeff_mem_maximalIdeal
    {A : Type*} [CommRing A] [IsLocalRing A] [IsAdicComplete (IsLocalRing.maximalIdeal A) A]
    (F : PowerSeries A) (hF₀ : PowerSeries.constantCoeff F ∈ IsLocalRing.maximalIdeal A)
    (hF : PowerSeries.map (IsLocalRing.residue A) F ≠ 0)
    {Ω : Type*} [Field Ω] [IsAlgClosed Ω] [Algebra A Ω] (V : ValuationSubring Ω)
    (hAV : ∀ a : A, algebraMap A Ω a ∈ V)
    (hdom : ∀ a ∈ IsLocalRing.maximalIdeal A, algebraMap A Ω a ∈ V.nonunits) :
    ∃ φ : PowerSeries A →+* V,
      (∀ a : A, (φ (PowerSeries.C a) : Ω) = algebraMap A Ω a) ∧
      φ PowerSeries.X ∈ IsLocalRing.maximalIdeal V ∧
      (∀ G : PowerSeries A, PowerSeries.constantCoeff G ∈ IsLocalRing.maximalIdeal A →
        φ G ∈ IsLocalRing.maximalIdeal V) ∧
      (∀ G : PowerSeries A, IsLocalRing.residue V (φ G) =
        IsLocalRing.residue V (φ (PowerSeries.C (PowerSeries.constantCoeff G)))) ∧
      IsIntegral A (φ PowerSeries.X : Ω) ∧
      (∀ G : PowerSeries A, (φ G : Ω) ∈ Algebra.adjoin A {(φ PowerSeries.X : Ω)}) ∧
      φ F = 0 := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_exists_ringHom_valuationSubring_map_eq_zero_of_constantCoeff_mem_maximalIdeal.solution

end
