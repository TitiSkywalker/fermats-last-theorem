import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Lp.SmoothApprox
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_contDiff_hasCompactSupport_integral_normSq_sub_integral_mul_cexp_lt_of_memLp_two

set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate ContDiff

open scoped FourierTransform

namespace FourierDensityAux

noncomputable def dil : ℝ := -(2 * Real.pi)⁻¹

theorem dil_ne_zero : dil ≠ 0 := by
  unfold dil
  exact neg_ne_zero.2 (inv_ne_zero (by positivity))

theorem abs_dil_inv : |dil⁻¹| = 2 * Real.pi := by
  unfold dil
  rw [inv_neg, inv_inv, abs_neg, abs_of_pos (by positivity)]

theorem fourier_apply_dil_mul (h : ℝ → ℂ) (t : ℝ) :
    𝓕 h (dil * t) = ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ)) := by
  rw [Real.fourier_real_eq]
  congr 1
  funext v
  rw [Circle.smul_def, Real.fourierChar_apply, smul_eq_mul, mul_comm]
  congr 2
  unfold dil
  have hπ : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  push_cast
  field_simp

theorem memLp_comp_mul {G : ℝ → ℂ} (hG : MemLp G 2 volume) {b : ℝ} (hb : b ≠ 0) :
    MemLp (fun y : ℝ => G (b * y)) 2 volume := by
  have h1 : MemLp G 2 (Measure.map (fun y : ℝ => b * y) volume) := by
    rw [Real.map_volume_mul_left hb]
    exact hG.smul_measure ENNReal.ofReal_ne_top
  exact h1.comp_of_map (measurable_id.const_mul b).aemeasurable

theorem toReal_eLpNorm_eq_sqrt {f : ℝ → ℂ} (hf : MemLp f 2 volume) :
    (eLpNorm f 2 volume).toReal = Real.sqrt (∫ x, ‖f x‖ ^ 2) := by
  rw [hf.eLpNorm_eq_integral_rpow_norm two_ne_zero ENNReal.ofNat_ne_top,
    ENNReal.toReal_ofReal (Real.rpow_nonneg (integral_nonneg fun a => Real.rpow_nonneg (norm_nonneg _) _) _),
    Real.sqrt_eq_rpow]
  simp only [ENNReal.toReal_ofNat, Real.rpow_two, one_div]

theorem integral_norm_sq_eq_sq {f : ℝ → ℂ} (hf : MemLp f 2 volume) :
    (∫ x, ‖f x‖ ^ 2) = (eLpNorm f 2 volume).toReal ^ 2 := by
  rw [toReal_eLpNorm_eq_sqrt hf, Real.sq_sqrt (integral_nonneg fun x => by positivity)]

theorem norm_sub_eq_toReal {u v : Lp ℂ 2 (volume : Measure ℝ)} {f g : ℝ → ℂ}
    (hu : (u : ℝ → ℂ) =ᵐ[volume] f) (hv : (v : ℝ → ℂ) =ᵐ[volume] g) :
    ‖u - v‖ = (eLpNorm (f - g) 2 volume).toReal := by
  rw [Lp.norm_def]
  congr 1
  refine eLpNorm_congr_ae ?_
  filter_upwards [Lp.coeFn_sub u v, hu, hv] with x h1 h2 h3
  rw [h1, Pi.sub_apply, Pi.sub_apply, h2, h3]

end FourierDensityAux

open FourierDensityAux in

theorem solution
    (G : ℝ → ℂ) (_hG : MemLp G 2) (ε : ℝ) (_hε : 0 < ε) :
    ∃ h : ℝ → ℂ, ContDiff ℝ ∞ h ∧ HasCompactSupport h ∧
      MemLp (fun t : ℝ => ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))) 2 ∧
      ∫ t : ℝ, ‖G t - ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))‖ ^ 2 < ε := by

  have hdi : dil⁻¹ ≠ 0 := inv_ne_zero dil_ne_zero
  have hGt : MemLp (fun y : ℝ => G (dil⁻¹ * y)) 2 volume := memLp_comp_mul _hG hdi
  obtain ⟨g, hg⟩ : ∃ g : Lp ℂ 2 (volume : Measure ℝ), g = hGt.toLp (fun y : ℝ => G (dil⁻¹ * y)) :=
    ⟨_, rfl⟩
  have hgcoe : (g : ℝ → ℂ) =ᵐ[volume] (fun y : ℝ => G (dil⁻¹ * y)) := by
    rw [hg]
    exact MemLp.coeFn_toLp hGt

  obtain ⟨f, hf⟩ : ∃ f : Lp ℂ 2 (volume : Measure ℝ), f = 𝓕⁻ g := ⟨_, rfl⟩
  have hF : MemLp (f : ℝ → ℂ) 2 volume := Lp.memLp f
  obtain ⟨δ, hδpos, hδε⟩ : ∃ δ : ℝ, 0 < δ ∧ 2 * Real.pi * δ ^ 2 < ε := by
    refine ⟨Real.sqrt (ε / (4 * Real.pi)), Real.sqrt_pos.2 (by positivity), ?_⟩
    rw [Real.sq_sqrt (by positivity)]
    have : 2 * Real.pi * (ε / (4 * Real.pi)) = ε / 2 := by
      field_simp
      ring
    rw [this]
    linarith
  obtain ⟨h, hc, hh, happrox⟩ := hF.exist_eLpNorm_sub_le ENNReal.ofNat_ne_top one_le_two hδpos
  obtain ⟨S, hSh⟩ : ∃ S : SchwartzMap ℝ ℂ, (S : ℝ → ℂ) = h := ⟨hc.toSchwartzMap hh, rfl⟩
  obtain ⟨T, hT⟩ : ∃ T : SchwartzMap ℝ ℂ, T = 𝓕 S := ⟨_, rfl⟩
  have hTcoe : (T : ℝ → ℂ) = 𝓕 h := by rw [hT, SchwartzMap.fourier_coe, hSh]

  have hFI : (fun t : ℝ => ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ)))
      = fun t : ℝ => T (dil * t) := by
    funext t
    rw [hTcoe, fourier_apply_dil_mul]
  refine ⟨h, hh, hc, ?_, ?_⟩
  · rw [hFI]
    exact memLp_comp_mul (T.memLp 2 volume) dil_ne_zero

  have h1 : ‖S.toLp 2 volume - f‖ ≤ δ := by
    rw [norm_sub_eq_toReal ((S.coeFn_toLp 2 volume).trans (Filter.EventuallyEq.of_eq hSh))
      (Filter.EventuallyEq.rfl (f := (f : ℝ → ℂ))), eLpNorm_sub_comm]
    exact ENNReal.toReal_le_of_le_ofReal hδpos.le happrox

  have h2 : ‖T.toLp 2 volume - g‖ ≤ δ := by
    have e1 : T.toLp 2 volume = 𝓕 (S.toLp 2 volume) := by
      rw [hT]
      exact (SchwartzMap.toLp_fourier_eq S).symm
    have e2 : g = 𝓕 f := by rw [hf, FourierInvPair.fourier_fourierInv_eq]
    have e3 : 𝓕 (S.toLp 2 volume) - 𝓕 f = 𝓕 (S.toLp 2 volume - f) :=
      ((MeasureTheory.Lp.fourierTransformₗᵢ ℝ ℂ).map_sub (S.toLp 2 volume) f).symm
    rw [e1, e2, e3, Lp.norm_fourier_eq]
    exact h1

  have hD : MemLp ((fun y : ℝ => G (dil⁻¹ * y)) - (T : ℝ → ℂ)) 2 volume := hGt.sub (T.memLp 2 volume)
  have h3 : (∫ y : ℝ, ‖((fun y : ℝ => G (dil⁻¹ * y)) - (T : ℝ → ℂ)) y‖ ^ 2) ≤ δ ^ 2 := by
    rw [integral_norm_sq_eq_sq hD, ← norm_sub_eq_toReal hgcoe (T.coeFn_toLp 2 volume), norm_sub_rev]
    exact pow_le_pow_left₀ (norm_nonneg _) h2 2

  have h4 : (∫ t : ℝ, ‖G t - ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))‖ ^ 2)
      = |dil⁻¹| * ∫ y : ℝ, ‖((fun y : ℝ => G (dil⁻¹ * y)) - (T : ℝ → ℂ)) y‖ ^ 2 := by
    have e5 : ∀ t : ℝ, ‖G t - ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))‖ ^ 2
        = (fun y : ℝ => ‖((fun y : ℝ => G (dil⁻¹ * y)) - (T : ℝ → ℂ)) y‖ ^ 2) (dil * t) := by
      intro t
      simp only [Pi.sub_apply]
      rw [← mul_assoc, inv_mul_cancel₀ dil_ne_zero, one_mul, ← fourier_apply_dil_mul h t, hTcoe]
    simp_rw [e5]
    rw [Measure.integral_comp_mul_left (fun y : ℝ => ‖((fun y : ℝ => G (dil⁻¹ * y)) - (T : ℝ → ℂ)) y‖ ^ 2) dil,
      smul_eq_mul]
  rw [h4, abs_dil_inv]
  exact (mul_le_mul_of_nonneg_left h3 (by positivity)).trans_lt hδε

end S_MeasureTheory_exists_contDiff_hasCompactSupport_integral_normSq_sub_integral_mul_cexp_lt_of_memLp_two
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_contDiff_hasCompactSupport_integral_normSq_sub_integral_mul_cexp_lt_of_memLp_two.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate ContDiff

theorem MeasureTheory.exists_contDiff_hasCompactSupport_integral_normSq_sub_integral_mul_cexp_lt_of_memLp_two
    (G : ℝ → ℂ) (_hG : MemLp G 2) (ε : ℝ) (_hε : 0 < ε) :
    ∃ h : ℝ → ℂ, ContDiff ℝ ∞ h ∧ HasCompactSupport h ∧
      MemLp (fun t : ℝ => ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))) 2 ∧
      ∫ t : ℝ, ‖G t - ∫ x : ℝ, h x * Complex.exp ((t : ℂ) * Complex.I * (x : ℂ))‖ ^ 2 < ε := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_contDiff_hasCompactSupport_integral_normSq_sub_integral_mul_cexp_lt_of_memLp_two.solution

end
