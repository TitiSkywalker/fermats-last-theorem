import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.CompletelyRegular
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_integrable_mul_comp_neg_div_div_of_integrable_prod_Iio_prod_Ioi

set_option autoImplicit false

open MeasureTheory Set

namespace OSRT9

lemma image_div (u : ℝ) (hu : 0 < u) : (fun v : ℝ => u / v) '' Ioi 0 = Ioi 0 := by
  ext y
  constructor
  · rintro ⟨v, hv, rfl⟩; exact div_pos hu hv
  · intro hy; exact ⟨u / y, div_pos hu hy, by field_simp⟩

lemma image_negdiv (t : ℝ) (ht : 0 < t) : (fun u : ℝ => -(u / t)) '' Ioi 0 = Iio 0 := by
  ext y
  constructor
  · rintro ⟨u, hu, rfl⟩
    exact neg_neg_iff_pos.mpr (div_pos hu ht)
  · intro hy
    have hyt : y * t < 0 := mul_neg_of_neg_of_pos (mem_Iio.mp hy) ht
    refine ⟨-(y * t), by show (0:ℝ) < -(y * t); linarith, ?_⟩
    field_simp

lemma lintegral_comp_div (u : ℝ) (hu : 0 < u) (g : ℝ → ENNReal) :
    ∫⁻ v in Ioi (0 : ℝ), ENNReal.ofReal (u / v ^ 2) * g (u / v) = ∫⁻ y in Ioi (0 : ℝ), g y := by
  have hderiv : ∀ v ∈ Ioi (0 : ℝ), HasDerivWithinAt (fun v : ℝ => u / v) (-(u / v ^ 2)) (Ioi 0) v := by
    intro v hv
    have hv0 : v ≠ 0 := (ne_of_gt hv)
    have := ((hasDerivAt_inv hv0).const_mul u).hasDerivWithinAt (s := Ioi 0)
    have e1 : (fun v : ℝ => u / v) = fun v => u * v⁻¹ := funext fun w => div_eq_mul_inv u w
    have e2 : -(u / v ^ 2) = u * -(v ^ 2)⁻¹ := by field_simp
    rw [e1, e2]; exact this
  have hinj : InjOn (fun v : ℝ => u / v) (Ioi 0) := by
    intro v hv w hw h
    have hv0 : v ≠ 0 := ne_of_gt hv
    have hw0 : w ≠ 0 := ne_of_gt hw
    field_simp at h
    nlinarith [h, hu]
  have key := lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi hderiv hinj g
  rw [image_div u hu] at key
  rw [key]
  refine setLIntegral_congr_fun measurableSet_Ioi (fun v hv => ?_)
  have : |(-(u / v ^ 2))| = u / v ^ 2 := by
    rw [abs_neg, abs_of_pos (by have : 0 < v := hv; positivity)]
  rw [this]

lemma lintegral_comp_negdiv (t : ℝ) (ht : 0 < t) (h : ℝ → ENNReal) :
    ∫⁻ u in Ioi (0 : ℝ), ENNReal.ofReal t⁻¹ * h (-(u / t)) = ∫⁻ y in Iio (0 : ℝ), h y := by
  have hderiv : ∀ u ∈ Ioi (0 : ℝ), HasDerivWithinAt (fun u : ℝ => -(u / t)) (-(t⁻¹)) (Ioi 0) u := by
    intro u _
    have := ((hasDerivAt_id u).div_const t).fun_neg.hasDerivWithinAt (s := Ioi 0)
    convert this using 1 <;> try with_reducible_and_instances rfl
    all_goals first | rw [one_div] | rfl
  have hinj : InjOn (fun u : ℝ => -(u / t)) (Ioi 0) := by
    intro u _ w _ h
    have ht0 : t ≠ 0 := ht.ne'
    simp only [neg_inj] at h
    field_simp at h
    linarith
  have key := lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi hderiv hinj h
  rw [image_negdiv t ht] at key
  rw [key]
  refine setLIntegral_congr_fun measurableSet_Ioi (fun u _ => ?_)
  rw [abs_neg, abs_of_pos (inv_pos.mpr ht)]

end OSRT9

theorem solution
    (F : ℝ × ℝ × ℝ → ℂ) (hFm : Measurable F)
    (hF : Integrable F ((volume.restrict (Ioi (0 : ℝ))).prod
      ((volume.restrict (Iio (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ)))))) :
    Integrable (fun p : ℝ × ℝ × ℝ =>
        ((p.2.1 / (p.1 * p.2.2 ^ 2) : ℝ) : ℂ) * F (p.1, -(p.2.1 / p.1), p.2.1 / p.2.2))
      ((volume.restrict (Ioi (0 : ℝ))).prod
        ((volume.restrict (Ioi (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ))))) := by
  set μ : Measure ℝ := volume.restrict (Ioi (0 : ℝ)) with hμ
  set μm : Measure ℝ := volume.restrict (Iio (0 : ℝ)) with hμm

  set Ft : ℝ × ℝ × ℝ → ℂ := fun p =>
    ((p.2.1 / (p.1 * p.2.2 ^ 2) : ℝ) : ℂ) * F (p.1, -(p.2.1 / p.1), p.2.1 / p.2.2) with hFt
  have hΦm : Measurable fun p : ℝ × ℝ × ℝ => ((p.1, -(p.2.1 / p.1), p.2.1 / p.2.2) : ℝ × ℝ × ℝ) := by measurability
  have hJm : Measurable fun p : ℝ × ℝ × ℝ => p.2.1 / (p.1 * p.2.2 ^ 2) := by measurability
  have hFtm : Measurable Ft := (Complex.measurable_ofReal.comp hJm).mul (hFm.comp hΦm)
  refine ⟨hFtm.aestronglyMeasurable, ?_⟩

  set G : ℝ × ℝ × ℝ → ENNReal := fun q => ‖F q‖ₑ with hG
  have hGm : Measurable G := hFm.enorm

  have hT1 : ∫⁻ p, ‖Ft p‖ₑ ∂(μ.prod (μ.prod μ)) = ∫⁻ t, ∫⁻ uv, ‖Ft (t, uv)‖ₑ ∂(μ.prod μ) ∂μ :=
    lintegral_prod _ hFtm.enorm.aemeasurable
  have hT2 : ∀ t : ℝ, ∫⁻ uv, ‖Ft (t, uv)‖ₑ ∂(μ.prod μ) = ∫⁻ u, ∫⁻ v, ‖Ft (t, (u, v))‖ₑ ∂μ ∂μ := by
    intro t
    exact lintegral_prod _ ((hFtm.enorm.comp (measurable_const.prodMk measurable_id))).aemeasurable

  have hV : ∀ t : ℝ, 0 < t → ∀ u : ℝ, 0 < u →
      ∫⁻ v, ‖Ft (t, (u, v))‖ₑ ∂μ = ENNReal.ofReal t⁻¹ * ∫⁻ y in Ioi (0 : ℝ), G (t, -(u / t), y) := by
    intro t ht u hu
    have h1 : ∫⁻ v, ‖Ft (t, (u, v))‖ₑ ∂μ =
        ∫⁻ v in Ioi (0 : ℝ), ENNReal.ofReal t⁻¹ *
          (ENNReal.ofReal (u / v ^ 2) * (fun y => G (t, -(u / t), y)) (u / v)) := by
      rw [hμ]
      refine setLIntegral_congr_fun measurableSet_Ioi (fun v hv => ?_)
      have hv' : (0 : ℝ) < v := hv
      simp only [hFt, hG, enorm_mul]
      rw [← ofReal_norm_eq_enorm ((u / (t * v ^ 2) : ℝ) : ℂ), Complex.norm_real,
        Real.norm_of_nonneg (by positivity), ← mul_assoc, ← ENNReal.ofReal_mul (by positivity)]
      congr 2
      field_simp
    rw [h1, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
      OSRT9.lintegral_comp_div u hu (fun y => G (t, -(u / t), y))]

  have hU : ∀ t : ℝ, 0 < t →
      ∫⁻ u, ∫⁻ v, ‖Ft (t, (u, v))‖ₑ ∂μ ∂μ = ∫⁻ y₁ in Iio (0 : ℝ), ∫⁻ y in Ioi (0 : ℝ), G (t, y₁, y) := by
    intro t ht
    have h1 : ∫⁻ u, ∫⁻ v, ‖Ft (t, (u, v))‖ₑ ∂μ ∂μ =
        ∫⁻ u in Ioi (0 : ℝ), ENNReal.ofReal t⁻¹ * (fun y₁ => ∫⁻ y in Ioi (0 : ℝ), G (t, y₁, y)) (-(u / t)) := by
      rw [hμ]
      exact setLIntegral_congr_fun measurableSet_Ioi (fun u hu => by rw [← hμ]; exact hV t ht u hu)
    rw [h1, OSRT9.lintegral_comp_negdiv t ht (fun y₁ => ∫⁻ y in Ioi (0 : ℝ), G (t, y₁, y))]

  have hGsec : ∀ t : ℝ, Measurable fun q : ℝ × ℝ => G (t, q) :=
    fun t => hGm.comp (measurable_const.prodMk measurable_id)
  have hR : ∀ t : ℝ, ∫⁻ y₁ in Iio (0 : ℝ), ∫⁻ y in Ioi (0 : ℝ), G (t, y₁, y) = ∫⁻ q, G (t, q) ∂(μm.prod μ) := by
    intro t
    rw [hμm, hμ, lintegral_prod _ (hGsec t).aemeasurable]
  have hR2 : ∫⁻ t, ∫⁻ q, G (t, q) ∂(μm.prod μ) ∂μ = ∫⁻ q, G q ∂(μ.prod (μm.prod μ)) :=
    (lintegral_prod _ hGm.aemeasurable).symm

  show ∫⁻ p, ‖Ft p‖ₑ ∂(μ.prod (μ.prod μ)) < ⊤
  rw [hT1]
  have : ∫⁻ t, ∫⁻ uv, ‖Ft (t, uv)‖ₑ ∂(μ.prod μ) ∂μ = ∫⁻ t, ∫⁻ q, G (t, q) ∂(μm.prod μ) ∂μ := by
    rw [hμ]
    refine setLIntegral_congr_fun measurableSet_Ioi (fun t ht => ?_)
    rw [← hμ, hT2 t, hU t ht, hR t]
  rw [this, hR2]
  exact hF.2

end S_MeasureTheory_integrable_mul_comp_neg_div_div_of_integrable_prod_Iio_prod_Ioi
end P2MW

-- merged from Theorems/Thm_MeasureTheory_integrable_mul_comp_neg_div_div_of_integrable_prod_Iio_prod_Ioi.lean
section
set_option autoImplicit false

open MeasureTheory Set

theorem MeasureTheory.integrable_mul_comp_neg_div_div_of_integrable_prod_Iio_prod_Ioi
    (F : ℝ × ℝ × ℝ → ℂ) (hFm : Measurable F)
    (hF : Integrable F ((volume.restrict (Ioi (0 : ℝ))).prod
      ((volume.restrict (Iio (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ)))))) :
    Integrable (fun p : ℝ × ℝ × ℝ =>
        ((p.2.1 / (p.1 * p.2.2 ^ 2) : ℝ) : ℂ) * F (p.1, -(p.2.1 / p.1), p.2.1 / p.2.2))
      ((volume.restrict (Ioi (0 : ℝ))).prod
        ((volume.restrict (Ioi (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ))))) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_integrable_mul_comp_neg_div_div_of_integrable_prod_Iio_prod_Ioi.solution

end
