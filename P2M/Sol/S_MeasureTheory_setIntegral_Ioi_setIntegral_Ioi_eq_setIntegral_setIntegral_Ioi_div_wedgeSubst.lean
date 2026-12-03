import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.RepresentationTheory.Invariants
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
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
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_setIntegral_Ioi_setIntegral_Ioi_eq_setIntegral_setIntegral_Ioi_div_wedgeSubst

set_option autoImplicit false

open MeasureTheory Set

theorem solution
    (H : ℝ → ℝ → ℂ) (hHm : Measurable (Function.uncurry H))
    (hHi : Integrable (Function.uncurry H)
      ((volume.restrict (Ioi (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ)))))
    (v : ℝ) (hv : 0 < v) :
    ∫ u in Ioi (0 : ℝ), ∫ t in Ioi (0 : ℝ), H t u =
      ∫ σ in Ioi (0 : ℝ), ∫ w in Ioi (v / σ),
        ((v ^ 2 / w ^ 3 : ℝ) : ℂ) * H (v * (σ * w - v) / w ^ 2) (v / w) := by
  set μ : Measure ℝ := volume.restrict (Ioi (0 : ℝ)) with hμ

  have img1 : ∀ u : ℝ, 0 < u → (fun σ : ℝ => u * (σ - u)) '' Ioi u = Ioi 0 := by
    intro u hu
    ext t
    constructor
    · rintro ⟨σ, hσ, rfl⟩
      exact mul_pos hu (sub_pos.2 hσ)
    · intro ht
      refine ⟨t / u + u, ?_, ?_⟩
      · show u < t / u + u
        linarith [div_pos (show (0:ℝ) < t from ht) hu]
      · show u * (t / u + u - u) = t
        field_simp
        ring
  have hder1 : ∀ u : ℝ, ∀ x ∈ Ioi u, HasDerivWithinAt (fun σ : ℝ => u * (σ - u)) u (Ioi u) x := by
    intro u x _
    have h := ((hasDerivAt_id x).sub_const u).const_mul u
    simp only [id, mul_one] at h
    exact h.hasDerivWithinAt
  have hinj1 : ∀ u : ℝ, 0 < u → InjOn (fun σ : ℝ => u * (σ - u)) (Ioi u) := by
    intro u hu a _ b _ h
    have := mul_left_cancel₀ hu.ne' h
    linarith
  have img2 : ∀ σ : ℝ, 0 < σ → (fun w : ℝ => v / w) '' Ioi (v / σ) = Ioo 0 σ := by
    intro σ hσ
    ext u
    constructor
    · rintro ⟨w, hw, rfl⟩
      have hw0 : 0 < w := lt_trans (div_pos hv hσ) hw
      refine ⟨div_pos hv hw0, ?_⟩
      rw [div_lt_iff₀ hw0]
      have := (div_lt_iff₀ hσ).1 hw
      linarith [mul_comm σ w]
    · rintro ⟨hu0, huσ⟩
      refine ⟨v / u, ?_, ?_⟩
      · show v / σ < v / u
        exact div_lt_div_of_pos_left hv hu0 huσ
      · show v / (v / u) = u
        field_simp
  have hder2 : ∀ σ : ℝ, 0 < σ → ∀ x ∈ Ioi (v / σ),
      HasDerivWithinAt (fun w : ℝ => v / w) (-(v / x ^ 2)) (Ioi (v / σ)) x := by
    intro σ hσ x hx
    have hx0 : 0 < x := lt_trans (div_pos hv hσ) hx
    have h := (hasDerivAt_const x v).div (hasDerivAt_id x) hx0.ne'
    simp only [id, zero_mul, mul_one, zero_sub] at h
    have e : -v / x ^ 2 = -(v / x ^ 2) := by ring
    rw [e] at h
    exact h.hasDerivWithinAt
  have hinj2 : ∀ σ : ℝ, 0 < σ → InjOn (fun w : ℝ => v / w) (Ioi (v / σ)) := by
    intro σ hσ a ha b hb h
    have ha0 : 0 < a := lt_trans (div_pos hv hσ) ha
    have hb0 : 0 < b := lt_trans (div_pos hv hσ) hb
    have h' : v / a = v / b := h
    field_simp at h'
    nlinarith [h', hv]

  have sub1 : ∀ u : ℝ, 0 < u → ∀ G : ℝ → ℂ,
      ∫ t in Ioi (0 : ℝ), G t = ∫ σ in Ioi u, u • G (u * (σ - u)) := by
    intro u hu G
    have h := integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi (hder1 u) (hinj1 u hu) G
    rw [img1 u hu] at h
    rw [h]
    refine setIntegral_congr_fun measurableSet_Ioi fun σ _ => ?_
    rw [abs_of_pos hu]

  obtain ⟨Kp, hKp⟩ : ∃ Kp : ℝ × ℝ → ℂ,
      Kp = Set.indicator {p : ℝ × ℝ | p.1 < p.2} (fun p => p.1 • H (p.1 * (p.2 - p.1)) p.1) := ⟨_, rfl⟩
  have hKu : ∀ u : ℝ, (fun σ => Kp (u, σ)) = (Ioi u).indicator (fun σ => u • H (u * (σ - u)) u) := by
    intro u; funext σ
    rw [hKp]
    simp only [Set.indicator_apply, Set.mem_setOf_eq, Set.mem_Ioi]
  have hKσ : ∀ σ : ℝ, (fun u => Kp (u, σ)) = (Iio σ).indicator (fun u => u • H (u * (σ - u)) u) := by
    intro σ; funext u
    rw [hKp]
    simp only [Set.indicator_apply, Set.mem_setOf_eq, Set.mem_Iio]
  have hKm : Measurable Kp := by
    rw [hKp]
    refine Measurable.indicator ?_ (measurableSet_lt measurable_fst measurable_snd)
    exact measurable_fst.smul (hHm.comp (by measurability : Measurable fun p : ℝ × ℝ => (p.1 * (p.2 - p.1), p.1)))

  have hKslice : ∀ u : ℝ, 0 < u → ∫⁻ σ in Ioi (0 : ℝ), ‖Kp (u, σ)‖ₑ = ∫⁻ t in Ioi (0 : ℝ), ‖H t u‖ₑ := by
    intro u hu
    have e1 : (fun σ => ‖Kp (u, σ)‖ₑ) = (Ioi u).indicator (fun σ => ENNReal.ofReal |u| * ‖H (u * (σ - u)) u‖ₑ) := by
      funext σ
      have := congrFun (hKu u) σ
      rw [this, Set.indicator_apply, Set.indicator_apply]
      split_ifs
      · rw [enorm_smul, Real.enorm_eq_ofReal_abs]
      · simp
    rw [e1, setLIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_left hu.le]
    have h := lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi (hder1 u) (hinj1 u hu)
      (fun t => ‖H t u‖ₑ)
    rw [img1 u hu] at h
    rw [h]
  have hKint : Integrable Kp (μ.prod μ) := by
    refine ⟨hKm.aestronglyMeasurable, ?_⟩
    rw [hasFiniteIntegral_iff_enorm]
    have hfin := hHi.hasFiniteIntegral
    rw [hasFiniteIntegral_iff_enorm] at hfin
    calc ∫⁻ p, ‖Kp p‖ₑ ∂(μ.prod μ) = ∫⁻ u, ∫⁻ σ, ‖Kp (u, σ)‖ₑ ∂μ ∂μ :=
          lintegral_prod _ hKm.enorm.aemeasurable
      _ = ∫⁻ u, ∫⁻ t, ‖H t u‖ₑ ∂μ ∂μ := by
          refine setLIntegral_congr_fun measurableSet_Ioi fun u hu => ?_
          exact hKslice u hu
      _ = ∫⁻ p, ‖Function.uncurry H p‖ₑ ∂(μ.prod μ) :=
          (lintegral_prod_symm (fun p : ℝ × ℝ => ‖Function.uncurry H p‖ₑ) hHm.enorm.aemeasurable).symm
      _ < ⊤ := hfin

  calc ∫ u in Ioi (0 : ℝ), ∫ t in Ioi (0 : ℝ), H t u
      = ∫ u in Ioi (0 : ℝ), ∫ σ in Ioi (0 : ℝ), Kp (u, σ) := by
        refine setIntegral_congr_fun measurableSet_Ioi fun u hu => ?_
        have hu0 : (0 : ℝ) < u := hu
        rw [sub1 u hu0 (fun t => H t u)]
        show ∫ σ in Ioi u, u • H (u * (σ - u)) u = ∫ σ in Ioi (0 : ℝ), (fun σ => Kp (u, σ)) σ
        rw [hKu u, setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_right hu0.le]
    _ = ∫ σ in Ioi (0 : ℝ), ∫ u in Ioi (0 : ℝ), Kp (u, σ) :=
        integral_integral_swap (f := fun u σ => Kp (u, σ)) hKint
    _ = ∫ σ in Ioi (0 : ℝ), ∫ w in Ioi (v / σ),
          ((v ^ 2 / w ^ 3 : ℝ) : ℂ) * H (v * (σ * w - v) / w ^ 2) (v / w) := by
        refine setIntegral_congr_fun measurableSet_Ioi fun σ hσ => ?_
        have hσ0 : (0 : ℝ) < σ := hσ
        show ∫ u in Ioi (0 : ℝ), (fun u => Kp (u, σ)) u = _
        rw [hKσ σ, setIntegral_indicator measurableSet_Iio, Ioi_inter_Iio, ← img2 σ hσ0,
          integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi (hder2 σ hσ0) (hinj2 σ hσ0)]
        refine setIntegral_congr_fun measurableSet_Ioi fun w hw => ?_
        have hw0 : 0 < w := lt_trans (div_pos hv hσ0) hw
        rw [abs_neg, abs_of_pos (div_pos hv (pow_pos hw0 2)), smul_smul, Complex.real_smul]
        have e1 : v / w ^ 2 * (v / w) = v ^ 2 / w ^ 3 := by field_simp
        have e2 : v / w * (σ - v / w) = v * (σ * w - v) / w ^ 2 := by field_simp
        rw [e1, e2]

end S_MeasureTheory_setIntegral_Ioi_setIntegral_Ioi_eq_setIntegral_setIntegral_Ioi_div_wedgeSubst
end P2MW

-- merged from Theorems/Thm_MeasureTheory_setIntegral_Ioi_setIntegral_Ioi_eq_setIntegral_setIntegral_Ioi_div_wedgeSubst.lean
section
set_option autoImplicit false

open MeasureTheory Set

theorem MeasureTheory.setIntegral_Ioi_setIntegral_Ioi_eq_setIntegral_setIntegral_Ioi_div_wedgeSubst
    (H : ℝ → ℝ → ℂ) (hHm : Measurable (Function.uncurry H))
    (hHi : Integrable (Function.uncurry H)
      ((volume.restrict (Ioi (0 : ℝ))).prod (volume.restrict (Ioi (0 : ℝ)))))
    (v : ℝ) (hv : 0 < v) :
    ∫ u in Ioi (0 : ℝ), ∫ t in Ioi (0 : ℝ), H t u =
      ∫ σ in Ioi (0 : ℝ), ∫ w in Ioi (v / σ),
        ((v ^ 2 / w ^ 3 : ℝ) : ℂ) * H (v * (σ * w - v) / w ^ 2) (v / w) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_setIntegral_Ioi_setIntegral_Ioi_eq_setIntegral_setIntegral_Ioi_div_wedgeSubst.solution

end
