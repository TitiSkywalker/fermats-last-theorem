import Mathlib.NumberTheory.NumberField.Ideal.Asymptotics
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Order
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LSeries.Basic
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.IsLocalHomeomorph
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top

set_option Elab.async false

noncomputable section

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum Filter Asymptotics
open scoped Classical ENNReal Topology nonZeroDivisors

namespace AutomorphicForm
namespace WeylIntegrable

section Fin

variable (F : Type) [Field F] [NumberField F]

local notation "HOS" => HeightOneSpectrum (𝓞 F)

def normProd (k : HOS →₀ ℕ) : ℕ := k.prod fun v n => Ideal.absNorm v.asIdeal ^ n

theorem countable_ideal : Countable (Ideal (𝓞 F)) := by
  have h : (Set.univ : Set (Ideal (𝓞 F))) = ⋃ n : ℕ, {I : Ideal (𝓞 F) | Ideal.absNorm I = n} := by
    ext I; simp
  rw [← Set.countable_univ_iff, h]
  exact Set.countable_iUnion fun n => (Ideal.finite_setOf_absNorm_eq n).countable

scoped instance countable_heightOneSpectrum : Countable HOS := by
  haveI := countable_ideal F
  exact Function.Injective.countable (f := fun v : HOS => v.asIdeal) fun v w h => HeightOneSpectrum.ext h

scoped instance countable_finsupp : Countable (HOS →₀ ℕ) := inferInstance

def idealOf (k : HOS →₀ ℕ) : Ideal (𝓞 F) := k.prod fun v n => v.asIdeal ^ n

omit [NumberField F] in
theorem idealOf_ne_bot (k : HOS →₀ ℕ) : idealOf F k ≠ ⊥ := by
  rw [idealOf, Finsupp.prod]
  exact Finset.prod_ne_zero_iff.mpr fun v _ => pow_ne_zero _ v.ne_bot

theorem absNorm_idealOf (k : HOS →₀ ℕ) : Ideal.absNorm (idealOf F k) = normProd F k := by
  rw [idealOf, normProd, Finsupp.prod, Finsupp.prod, map_prod]
  exact Finset.prod_congr rfl fun v _ => map_pow _ _ _

theorem coe_idealOf (k : HOS →₀ ℕ) :
    (idealOf F k : FractionalIdeal (𝓞 F)⁰ F) =
      (k.mapRange (Nat.cast : ℕ → ℤ) Nat.cast_zero).prod fun v (n : ℤ) => ((v.asIdeal : Ideal (𝓞 F)) : FractionalIdeal (𝓞 F)⁰ F) ^ n := by
  rw [Finsupp.prod_mapRange_index (fun _ => zpow_zero _), idealOf, Finsupp.prod, Finsupp.prod,
    ← FractionalIdeal.coeIdealHom_apply, map_prod]
  refine Finset.prod_congr rfl fun v _ => ?_
  rw [FractionalIdeal.coeIdealHom_apply, FractionalIdeal.coeIdeal_pow, zpow_natCast]

theorem idealOf_injective : Function.Injective (idealOf F) := by
  intro k k' h
  ext v
  have hc : FractionalIdeal.count F v (idealOf F k : FractionalIdeal (𝓞 F)⁰ F) = FractionalIdeal.count F v (idealOf F k' : FractionalIdeal (𝓞 F)⁰ F) := by
    rw [h]
  rw [coe_idealOf, coe_idealOf, FractionalIdeal.count_finsuppProd, FractionalIdeal.count_finsuppProd, Finsupp.mapRange_apply,
    Finsupp.mapRange_apply] at hc
  exact_mod_cast hc

def idealCount (n : ℕ) : ℝ := Nat.card {I : Ideal (𝓞 F) // Ideal.absNorm I = n}

theorem idealCount_nonneg (n : ℕ) : 0 ≤ idealCount F n := Nat.cast_nonneg _

theorem tendsto_sum_idealCount_div :
    ∃ C : ℝ, Tendsto (fun n : ℕ => (∑ k ∈ Finset.Icc 1 n, idealCount F k) / n) atTop (𝓝 C) := by
  refine ⟨_, ((Ideal.tendsto_norm_le_div_atTop₀ F).comp tendsto_natCast_atTop_atTop).congr fun n => ?_⟩
  simp only [Function.comp_apply, Nat.cast_le, idealCount, ← Nat.cast_sum]
  congr
  rw [← add_left_inj 1, ← Ideal.card_norm_le_eq_card_norm_le_add_one,
    show Finset.Icc 1 n = Finset.Ioc 0 n from Finset.Icc_succ_left_eq_Ioc _ _,
    show 1 = Nat.card {I : Ideal (𝓞 F) // Ideal.absNorm I = 0} by simp [Ideal.absNorm_eq_zero_iff],
    Finset.sum_Ioc_add_eq_sum_Icc (n.zero_le),
    ← Finset.card_preimage_eq_sum_card_image_eq (fun k _ => Ideal.finite_setOf_absNorm_eq k)]
  simp [Set.coe_eq_subtype]

def zetaTerm (t : ℝ) (n : ℕ) : ℝ := if n = 0 then 0 else idealCount F n / (n : ℝ) ^ t

theorem zetaTerm_nonneg (t : ℝ) (n : ℕ) : 0 ≤ zetaTerm F t n := by
  unfold zetaTerm; split_ifs
  · exact le_rfl
  · exact div_nonneg (idealCount_nonneg F n) (Real.rpow_nonneg (Nat.cast_nonneg _) _)

theorem summable_zetaTerm {t : ℝ} (ht : 1 < t) : Summable (zetaTerm F t) := by
  obtain ⟨C, hC⟩ := tendsto_sum_idealCount_div F
  have hO : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, idealCount F k) =O[atTop] fun n => (n : ℝ) ^ (1 : ℝ) := by
    refine isBigO_of_div_tendsto_nhds ?_ C ?_
    · refine Filter.eventually_atTop.mpr ⟨1, fun n hn h => ?_⟩
      exfalso
      rw [Real.rpow_one] at h
      exact (Nat.cast_ne_zero.mpr (by omega) : (n : ℝ) ≠ 0) h
    · refine hC.congr fun n => ?_
      simp only [Pi.div_apply, Real.rpow_one]
  have hL := LSeriesSummable_of_sum_norm_bigO_and_nonneg (s := (t : ℂ)) hO (idealCount_nonneg F) zero_le_one
    (by simpa using ht)
  have hn := hL.norm
  refine hn.congr fun n => ?_
  rw [LSeries.norm_term_eq]
  unfold zetaTerm
  split_ifs with h
  · rfl
  · rw [Complex.norm_of_nonneg (idealCount_nonneg F n), Complex.ofReal_re]

theorem tsum_fibre_card_mul (ψ : ℕ → ℝ≥0∞) :
    ∑' I : {I : Ideal (𝓞 F) // I ≠ ⊥}, ψ (Ideal.absNorm I.1) =
      ∑' n : ℕ, (Nat.card {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n} : ℝ≥0∞) * ψ n := by
  rw [← Equiv.tsum_eq (Equiv.sigmaFiberEquiv fun I : {I : Ideal (𝓞 F) // I ≠ ⊥} => Ideal.absNorm I.1), ENNReal.tsum_sigma']
  refine tsum_congr fun n => ?_
  haveI : Finite {I : Ideal (𝓞 F) // Ideal.absNorm I = n} := (Ideal.finite_setOf_absNorm_eq n).to_subtype
  haveI : Finite {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n} :=
    Finite.of_injective (fun I => (⟨I.1.1, I.2⟩ : {I : Ideal (𝓞 F) // Ideal.absNorm I = n}))
      (fun I J h => Subtype.ext (Subtype.ext (congrArg (fun x : {I : Ideal (𝓞 F) // Ideal.absNorm I = n} => x.1) h)))
  haveI := Fintype.ofFinite {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n}
  have hconst : ∀ I : {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n},
      ψ (Ideal.absNorm ((Equiv.sigmaFiberEquiv fun I : {I : Ideal (𝓞 F) // I ≠ ⊥} => Ideal.absNorm I.1) ⟨n, I⟩).1) = ψ n :=
    fun I => by rw [Equiv.sigmaFiberEquiv_apply, I.2]
  rw [tsum_congr hconst, tsum_fintype, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card, nsmul_eq_mul]

theorem card_fibre_le (n : ℕ) :
    (Nat.card {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n} : ℝ≥0∞) ≤ ENNReal.ofReal (idealCount F n) := by
  rw [idealCount, ENNReal.ofReal_natCast]
  haveI : Finite {I : Ideal (𝓞 F) // Ideal.absNorm I = n} := (Ideal.finite_setOf_absNorm_eq n).to_subtype
  exact_mod_cast Nat.card_le_card_of_injective
    (fun I : {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = n} => (⟨I.1.1, I.2⟩ : {I : Ideal (𝓞 F) // Ideal.absNorm I = n}))
    (fun I J h => Subtype.ext (Subtype.ext (congrArg (fun x : {I : Ideal (𝓞 F) // Ideal.absNorm I = n} => x.1) h)))

theorem tsum_normProd_rpow_neg_lt_top {t : ℝ} (ht : 1 < t) : ∑' k : HOS →₀ ℕ, ((normProd F k : ℝ≥0∞) ^ (-t)) < ∞ := by
  have ht0 : 0 < t := zero_lt_one.trans ht

  let ι : (HOS →₀ ℕ) → {I : Ideal (𝓞 F) // I ≠ ⊥} := fun k => ⟨idealOf F k, idealOf_ne_bot F k⟩
  have hι : Function.Injective ι := fun k k' h => idealOf_injective F (congrArg Subtype.val h)
  let ψ : ℕ → ℝ≥0∞ := fun n => (n : ℝ≥0∞) ^ (-t)
  have h1 : ∑' k : HOS →₀ ℕ, ((normProd F k : ℝ≥0∞) ^ (-t)) = ∑' k, ψ (Ideal.absNorm (ι k).1) := by
    refine tsum_congr fun k => ?_; simp only [ψ, ι, absNorm_idealOf]
  have h2 : ∑' k, ψ (Ideal.absNorm (ι k).1) ≤ ∑' I : {I : Ideal (𝓞 F) // I ≠ ⊥}, ψ (Ideal.absNorm I.1) :=
    ENNReal.tsum_comp_le_tsum_of_injective hι (fun I : {I : Ideal (𝓞 F) // I ≠ ⊥} => ψ (Ideal.absNorm I.1))

  have h3 : ∑' I : {I : Ideal (𝓞 F) // I ≠ ⊥}, ψ (Ideal.absNorm I.1) ≤ ∑' n, ENNReal.ofReal (zetaTerm F t n) := by
    rw [tsum_fibre_card_mul]
    refine ENNReal.tsum_le_tsum fun n => ?_
    rcases Nat.eq_zero_or_pos n with rfl | hn
    ·
      have : Nat.card {I : {I : Ideal (𝓞 F) // I ≠ ⊥} // Ideal.absNorm I.1 = 0} = 0 := by
        rw [Nat.card_eq_zero]; left
        exact ⟨fun I => I.1.2 (Ideal.absNorm_eq_zero_iff.mp I.2)⟩
      rw [this, Nat.cast_zero, zero_mul]; exact bot_le
    · have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
      have hψ : ψ n = ENNReal.ofReal ((n : ℝ) ^ t)⁻¹ := by
        simp only [ψ]
        rw [← ENNReal.ofReal_natCast, ENNReal.ofReal_rpow_of_pos hnpos, Real.rpow_neg hnpos.le, ]
      rw [hψ, zetaTerm, if_neg (by omega), div_eq_mul_inv,
        ENNReal.ofReal_mul (idealCount_nonneg F n)]
      exact mul_le_mul' (card_fibre_le F n) le_rfl
  have h4 : ∑' n, ENNReal.ofReal (zetaTerm F t n) = ENNReal.ofReal (∑' n, zetaTerm F t n) :=
    (ENNReal.ofReal_tsum_of_nonneg (zetaTerm_nonneg F t) (summable_zetaTerm F ht)).symm
  calc ∑' k : HOS →₀ ℕ, ((normProd F k : ℝ≥0∞) ^ (-t)) ≤ ∑' n, ENNReal.ofReal (zetaTerm F t n) := h1.le.trans (h2.trans h3)
    _ < ∞ := by rw [h4]; exact ENNReal.ofReal_lt_top

end Fin

end AutomorphicForm.WeylIntegrable
p2m_reactivate "P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.AutomorphicForm P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.AutomorphicForm.WeylIntegrable"
p2m_reactivate "P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.AutomorphicForm"

end
p2m_reactivate "P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.AutomorphicForm P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.AutomorphicForm.WeylIntegrable"

open NumberField IsDedekindDomain
open scoped ENNReal

theorem solution (F : Type) [Field F] [NumberField F] {t : ℝ} (ht : 1 < t) :
    ∑' k : HeightOneSpectrum (𝓞 F) →₀ ℕ,
        (((k.prod fun v n => Ideal.absNorm v.asIdeal ^ n : ℕ) : ℝ≥0∞) ^ (-t)) < ⊤ :=
  AutomorphicForm.WeylIntegrable.tsum_normProd_rpow_neg_lt_top F ht

end S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top
end P2MW

-- merged from Theorems/Thm_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.lean
section
open NumberField IsDedekindDomain
open scoped ENNReal

theorem NumberField.tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top
    (F : Type) [Field F] [NumberField F] {t : ℝ} (ht : 1 < t) :
    ∑' k : HeightOneSpectrum (𝓞 F) →₀ ℕ,
        (((k.prod fun v n => Ideal.absNorm v.asIdeal ^ n : ℕ) : ℝ≥0∞) ^ (-t)) < ⊤ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_tsum_prod_absNorm_heightOneSpectrum_pow_rpow_neg_lt_top.solution

end
