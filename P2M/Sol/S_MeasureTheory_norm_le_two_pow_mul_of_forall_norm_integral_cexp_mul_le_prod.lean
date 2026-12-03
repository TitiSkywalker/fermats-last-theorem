import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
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
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Hadamard
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.PeakFunction
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_norm_le_two_pow_mul_of_forall_norm_integral_cexp_mul_le_prod

set_option autoImplicit false

open MeasureTheory

namespace SUPFT9

open scoped FourierTransform RealInnerProductSpace

lemma continuous_w : Continuous fun t : ℝ => (1 + |t|)⁻¹ ^ 2 :=
  ((continuous_const.add continuous_abs).inv₀
    (fun t => (by have := abs_nonneg t; linarith : (1 : ℝ) + |t| ≠ 0))).pow 2

lemma integral_Ioi_w : ∫ t in Set.Ioi (0 : ℝ), (1 + t)⁻¹ ^ 2 = 1 := by
  have h := integral_Ioi_of_hasDerivAt_of_nonneg (g := fun t : ℝ => -(1 + t)⁻¹) (g' := fun t => (1 + t)⁻¹ ^ 2)
    (a := 0) (l := 0) ?_ ?_ ?_ ?_
  · simpa using h
  · exact (((continuous_const.add continuous_id).continuousAt.inv₀ (by norm_num)).neg).continuousWithinAt
  · intro t ht
    have ht' : (1 : ℝ) + t ≠ 0 := by have := Set.mem_Ioi.mp ht; linarith
    have h1 : HasDerivAt (fun x : ℝ => 1 + x) 1 t := (hasDerivAt_id t).const_add 1
    have h2 := (h1.inv ht').neg
    convert h2 using 1
    · rfl
    · rfl
    · rfl
    field_simp
  · intro t _; positivity
  · have : Filter.Tendsto (fun t : ℝ => (1 + t)⁻¹) Filter.atTop (nhds 0) :=
      tendsto_inv_atTop_zero.comp (Filter.tendsto_atTop_add_const_left _ 1 Filter.tendsto_id)
    simpa using this.neg

lemma integral_w : ∫ t : ℝ, (1 + |t|)⁻¹ ^ 2 = 2 := by
  have := integral_comp_abs (f := fun t => (1 + t)⁻¹ ^ 2)
  rw [this, integral_Ioi_w]; norm_num

lemma w_le (η : ℝ) : (1 + |η|)⁻¹ ^ 2 ≤ (1 + η ^ 2)⁻¹ := by
  rw [inv_pow]
  apply inv_anti₀ (by positivity)
  nlinarith [abs_nonneg η, sq_abs η]

lemma integrable_w : Integrable (fun η : ℝ => (1 + |η|)⁻¹ ^ 2) := by
  refine (integrable_inv_one_add_sq).mono' continuous_w.aestronglyMeasurable (ae_of_all _ fun η => ?_)
  rw [Real.norm_of_nonneg (by positivity)]
  exact w_le η

lemma integrable_P (r : ℕ) : Integrable (fun x : Fin r → ℝ => ∏ k, (1 + |x k|)⁻¹ ^ 2) := by
  have := Integrable.fintype_prod (ι := Fin r) (f := fun _ (t : ℝ) => (1 + |t|)⁻¹ ^ 2) (μ := fun _ => volume)
    (fun _ => integrable_w)
  simpa [volume_pi] using this

lemma integral_P (r : ℕ) : ∫ x : Fin r → ℝ, ∏ k, (1 + |x k|)⁻¹ ^ 2 = 2 ^ r := by
  rw [integral_fintype_prod_volume_eq_pow (fun t : ℝ => (1 + |t|)⁻¹ ^ 2), integral_w, Fintype.card_fin]

variable {r : ℕ}

lemma mp_toLp : MeasurePreserving (WithLp.toLp 2 : (Fin r → ℝ) → EuclideanSpace ℝ (Fin r)) :=
  PiLp.volume_preserving_toLp (Fin r)
lemma me_toLp : MeasurableEmbedding (WithLp.toLp 2 : (Fin r → ℝ) → EuclideanSpace ℝ (Fin r)) :=
  (MeasurableEquiv.toLp 2 (Fin r → ℝ)).measurableEmbedding
lemma mp_ofLp : MeasurePreserving (WithLp.ofLp : EuclideanSpace ℝ (Fin r) → (Fin r → ℝ)) :=
  PiLp.volume_preserving_ofLp (Fin r)
lemma me_ofLp : MeasurableEmbedding (WithLp.ofLp : EuclideanSpace ℝ (Fin r) → (Fin r → ℝ)) :=
  (MeasurableEquiv.toLp 2 (Fin r → ℝ)).symm.measurableEmbedding

lemma integrable_comp_ofLp {g : (Fin r → ℝ) → ℂ} (hg : Integrable g) :
    Integrable (fun v : EuclideanSpace ℝ (Fin r) => g (WithLp.ofLp v)) :=
  (mp_ofLp.integrable_comp_emb me_ofLp).mpr hg

lemma integrable_comp_ofLp_real {g : (Fin r → ℝ) → ℝ} (hg : Integrable g) :
    Integrable (fun v : EuclideanSpace ℝ (Fin r) => g (WithLp.ofLp v)) :=
  (mp_ofLp.integrable_comp_emb me_ofLp).mpr hg

lemma integral_comp_ofLp_real (g : (Fin r → ℝ) → ℝ) :
    ∫ v : EuclideanSpace ℝ (Fin r), g (WithLp.ofLp v) = ∫ y, g y :=
  mp_ofLp.integral_comp me_ofLp g

lemma fourier_transport (f : (Fin r → ℝ) → ℂ) (w : EuclideanSpace ℝ (Fin r)) :
    𝓕 (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v)) w =
      ∫ y : Fin r → ℝ, Complex.exp (-(2 * Real.pi * Complex.I * ((∑ k, (WithLp.ofLp w) k * y k : ℝ) : ℂ))) * f y := by
  rw [Real.fourier_eq', ← mp_toLp.integral_comp me_toLp]
  refine integral_congr_ae (ae_of_all _ fun y => ?_)
  simp only [WithLp.ofLp_toLp, PiLp.inner_apply, smul_eq_mul]
  congr 1
  congr 1
  push_cast
  simp only [RCLike.inner_apply, conj_trivial, Finset.mul_sum, neg_mul, Finset.sum_neg_distrib]
  rw [Finset.sum_mul]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  push_cast
  ring

lemma continuous_fourier {F : EuclideanSpace ℝ (Fin r) → ℂ} (hF : Integrable F) : Continuous (𝓕 F) :=
  VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar (innerSL ℝ).continuous₂ hF

lemma norm_fourierInv_le {G : EuclideanSpace ℝ (Fin r) → ℂ} {B : EuclideanSpace ℝ (Fin r) → ℝ}
    (hG : Integrable G) (hB : Integrable B) (h : ∀ w, ‖G w‖ ≤ B w) (v : EuclideanSpace ℝ (Fin r)) :
    ‖𝓕⁻ G v‖ ≤ ∫ w, B w := by
  rw [Real.fourierInv_eq]
  calc ‖∫ w, 𝐞 ⟪w, v⟫ • G w‖ ≤ ∫ w, ‖𝐞 ⟪w, v⟫ • G w‖ := norm_integral_le_integral_norm _
    _ = ∫ w, ‖G w‖ := by simp_rw [Circle.norm_smul]
    _ ≤ ∫ w, B w := integral_mono hG.norm hB h

end SUPFT9

theorem solution
    {r : ℕ} (f : (Fin r → ℝ) → ℂ) (hf : Continuous f) (hfi : Integrable f) (C : ℝ)
    (hC : ∀ ξ : Fin r → ℝ,
      ‖∫ x : Fin r → ℝ, Complex.exp (-(2 * Real.pi * Complex.I * ((∑ k, ξ k * x k : ℝ) : ℂ))) * f x‖ ≤ C * ∏ k, (1 + |ξ k|)⁻¹ ^ 2)
    (x : Fin r → ℝ) :
    ‖f x‖ ≤ 2 ^ r * C := by
  have hFc : Continuous (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v)) := hf.comp (PiLp.continuous_ofLp 2 _)
  have hFi : Integrable (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v)) := SUPFT9.integrable_comp_ofLp hfi
  have hbd : ∀ w : EuclideanSpace ℝ (Fin r),
      ‖FourierTransform.fourier (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v)) w‖ ≤
        C * ∏ k, (1 + |(WithLp.ofLp w) k|)⁻¹ ^ 2 := by
    intro w; rw [SUPFT9.fourier_transport]; exact hC _
  have hPi : Integrable (fun w : EuclideanSpace ℝ (Fin r) => C * ∏ k, (1 + |(WithLp.ofLp w) k|)⁻¹ ^ 2) :=
    SUPFT9.integrable_comp_ofLp_real ((SUPFT9.integrable_P r).const_mul C)
  have hFTi : Integrable (FourierTransform.fourier (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v))) :=
    hPi.mono' (SUPFT9.continuous_fourier hFi).aestronglyMeasurable (Filter.Eventually.of_forall hbd)
  have hinv := hFc.fourierInv_fourier_eq hFi hFTi
  have hx : f x = FourierTransformInv.fourierInv
      (FourierTransform.fourier (fun v : EuclideanSpace ℝ (Fin r) => f (WithLp.ofLp v))) (WithLp.toLp 2 x) := by
    rw [hinv]
  rw [hx]
  calc _ ≤ ∫ w : EuclideanSpace ℝ (Fin r), C * ∏ k, (1 + |(WithLp.ofLp w) k|)⁻¹ ^ 2 :=
        SUPFT9.norm_fourierInv_le hFTi hPi hbd _
    _ = C * ∫ y : Fin r → ℝ, ∏ k, (1 + |y k|)⁻¹ ^ 2 := by
        rw [integral_const_mul, ← SUPFT9.integral_comp_ofLp_real]
    _ = 2 ^ r * C := by rw [SUPFT9.integral_P, mul_comm]

end S_MeasureTheory_norm_le_two_pow_mul_of_forall_norm_integral_cexp_mul_le_prod
end P2MW

-- merged from Theorems/Thm_MeasureTheory_norm_le_two_pow_mul_of_forall_norm_integral_cexp_mul_le_prod.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.norm_le_two_pow_mul_of_forall_norm_integral_cexp_mul_le_prod
    {r : ℕ} (f : (Fin r → ℝ) → ℂ) (hf : Continuous f) (hfi : Integrable f) (C : ℝ)
    (hC : ∀ ξ : Fin r → ℝ,
      ‖∫ x : Fin r → ℝ, Complex.exp (-(2 * Real.pi * Complex.I * ((∑ k, ξ k * x k : ℝ) : ℂ))) * f x‖ ≤ C * ∏ k, (1 + |ξ k|)⁻¹ ^ 2)
    (x : Fin r → ℝ) :
    ‖f x‖ ≤ 2 ^ r * C := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_norm_le_two_pow_mul_of_forall_norm_integral_cexp_mul_le_prod.solution

end
