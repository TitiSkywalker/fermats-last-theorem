import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.Typeclasses.ZeroOne
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Probability.Distributions.Gaussian.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Quotient
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MellinParseval_integrableOn_and_setIntegral_Ioi_norm_sq_lineIntegral_eq_two_pi_mul_integral_of_memLp_two

set_option autoImplicit false

open MeasureTheory SchwartzMap Real
open scoped FourierTransform ComplexConjugate ContDiff

namespace MellinPlancherel

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V]
  {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

theorem coeFn_fourier_toLp_ae_eq (f : V → F) (hf : Integrable f) (hf2 : MemLp f 2 volume) :
    ((𝓕 (hf2.toLp f) : Lp F 2 (volume : Measure V)) : V → F) =ᵐ[volume] 𝓕 f := by
  set u : Lp F 2 (volume : Measure V) := hf2.toLp f with hu
  set U : Lp F 2 (volume : Measure V) := 𝓕 u with hU
  have hUli : LocallyIntegrable (U : V → F) volume :=
    (Lp.memLp U).locallyIntegrable (by norm_num)
  have hFf_cont : Continuous (𝓕 f) :=
    VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
      (by exact continuous_inner) hf
  have hFfli : LocallyIntegrable (𝓕 f) volume := hFf_cont.locallyIntegrable
  refine ae_eq_of_integral_contDiff_smul_eq hUli hFfli ?_
  intro g hg hgc
  have hgc' : HasCompactSupport (fun x => (g x : ℂ)) := hgc.comp_left Complex.ofReal_zero
  have hg' : ContDiff ℝ ∞ (fun x => (g x : ℂ)) := Complex.ofRealCLM.contDiff.comp hg
  set G : 𝓢(V, ℂ) := hgc'.toSchwartzMap hg' with hG
  have hGcoe : ∀ x, G x = (g x : ℂ) := fun x => rfl

  have h1 : (Lp.toTemperedDistribution U) G = (Lp.toTemperedDistribution u) (𝓕 G) := by
    rw [hU, ← Lp.fourier_toTemperedDistribution_eq u, TemperedDistribution.fourier_apply]
  rw [Lp.toTemperedDistribution_apply, Lp.toTemperedDistribution_apply] at h1

  have h2 : ∫ x, (𝓕 G) x • (u : V → F) x = ∫ x, (𝓕 G) x • f x := by
    apply integral_congr_ae
    filter_upwards [hf2.coeFn_toLp] with x hx
    rw [hx]

  have h3 : ∫ x, (𝓕 (G : V → ℂ)) x • f x = ∫ x, (G : V → ℂ) x • 𝓕 f x := by
    have h := VectorFourier.integral_fourierIntegral_smul_eq_flip (L := innerₗ V)
      (μ := (volume : Measure V)) (ν := (volume : Measure V))
      Real.continuous_fourierChar (by exact continuous_inner) G.integrable hf
    rw [flip_innerₗ] at h
    exact h
  have h4 : ∫ x, (G : V → ℂ) x • (U : V → F) x = ∫ x, (G : V → ℂ) x • 𝓕 f x := by
    rw [h1, h2, fourier_coe, h3]
  simp only [hGcoe, Complex.coe_smul] at h4
  exact h4

theorem memLp_two_fourier_and_integral_norm_sq_eq (f : V → F) (hf : Integrable f)
    (hf2 : MemLp f 2 volume) :
    MemLp (𝓕 f) 2 volume ∧ ∫ ξ, ‖𝓕 f ξ‖ ^ 2 = ∫ x, ‖f x‖ ^ 2 := by
  have hae := coeFn_fourier_toLp_ae_eq f hf hf2
  set u : Lp F 2 (volume : Measure V) := hf2.toLp f with hu
  set U : Lp F 2 (volume : Measure V) := 𝓕 u with hU
  refine ⟨(Lp.memLp U).ae_eq hae, ?_⟩
  have hinner : inner ℂ U U = inner ℂ u u := by rw [hU]; exact Lp.inner_fourier_eq u u
  rw [L2.inner_def, L2.inner_def] at hinner
  simp_rw [inner_self_eq_norm_sq_to_K] at hinner
  have h5 : ∫ a, ‖(U : V → F) a‖ ^ 2 = ∫ a, ‖(u : V → F) a‖ ^ 2 := by
    have h6 : ((∫ a, ‖(U : V → F) a‖ ^ 2 : ℝ) : ℂ) = ((∫ a, ‖(u : V → F) a‖ ^ 2 : ℝ) : ℂ) := by
      rw [← integral_complex_ofReal, ← integral_complex_ofReal]
      push_cast
      exact hinner
    exact_mod_cast h6
  calc ∫ ξ, ‖𝓕 f ξ‖ ^ 2 = ∫ a, ‖(U : V → F) a‖ ^ 2 := by
        apply integral_congr_ae
        filter_upwards [hae] with x hx
        rw [hx]
    _ = ∫ a, ‖(u : V → F) a‖ ^ 2 := h5
    _ = ∫ x, ‖f x‖ ^ 2 := by
        apply integral_congr_ae
        filter_upwards [hf2.coeFn_toLp] with x hx
        rw [hx]

theorem memLp_two_fourierInv_and_integral_norm_sq_eq (f : V → F) (hf : Integrable f)
    (hf2 : MemLp f 2 volume) :
    MemLp (𝓕⁻ f) 2 volume ∧ ∫ ξ, ‖𝓕⁻ f ξ‖ ^ 2 = ∫ x, ‖f x‖ ^ 2 := by
  obtain ⟨h1, h2⟩ := memLp_two_fourier_and_integral_norm_sq_eq f hf hf2
  have hfun : 𝓕⁻ f = fun w => 𝓕 f (-w) := funext (Real.fourierInv_eq_fourier_neg f)
  rw [hfun]
  refine ⟨?_, ?_⟩
  · exact h1.comp_measurePreserving (Measure.measurePreserving_neg (volume : Measure V))
  · rw [← h2]
    exact integral_neg_eq_self (fun w => ‖𝓕 f w‖ ^ 2) volume

end MellinPlancherel

namespace MellinPlancherel

noncomputable def lineProfile (σ : ℝ) (a : ℝ → ℂ) (y : ℝ) : ℂ :=
  ∫ t : ℝ, (y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I) * a t

noncomputable def charIntegral (a : ℝ → ℂ) (u : ℝ) : ℂ :=
  ∫ t : ℝ, Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) * a t

theorem cpow_exp_eq (σ u t : ℝ) :
    ((Real.exp u : ℝ) : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I)
      = ((Real.exp (σ * u) : ℝ) : ℂ) * Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) := by
  have hpos : (0 : ℝ) < Real.exp u := Real.exp_pos u
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hpos.ne'), ← Complex.ofReal_log hpos.le,
    Real.log_exp, mul_add, Complex.exp_add, Complex.ofReal_exp, Complex.ofReal_mul, Complex.ofReal_mul]
  congr 1 <;> (congr 1; ring)

theorem lineProfile_exp (σ : ℝ) (a : ℝ → ℂ) (u : ℝ) :
    lineProfile σ a (Real.exp u) = ((Real.exp (σ * u) : ℝ) : ℂ) * charIntegral a u := by
  unfold lineProfile charIntegral
  rw [← integral_const_mul]
  congr 1
  funext t
  rw [cpow_exp_eq, mul_assoc]

theorem charIntegral_two_pi_mul (a : ℝ → ℂ) (w : ℝ) : charIntegral a (2 * π * w) = 𝓕⁻ a w := by
  rw [Real.fourierInv_eq']
  unfold charIntegral
  have h : ∀ t : ℝ, ((t * (2 * π * w) : ℝ) : ℂ) = ((2 * π * inner ℝ t w : ℝ) : ℂ) := fun t => by
    rw [Real.inner_apply]
    push_cast
    ring
  simp_rw [h, smul_eq_mul]

theorem collapse (σ : ℝ) (a : ℝ → ℂ) (u : ℝ) :
    |Real.exp u| • ((Real.exp u ^ (-(2 * σ)) / Real.exp u) * ‖lineProfile σ a (Real.exp u)‖ ^ 2)
      = ‖charIntegral a u‖ ^ 2 := by
  rw [lineProfile_exp, norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
    smul_eq_mul, mul_pow]
  have hs : |Real.exp u| * (Real.exp u ^ (-(2 * σ)) / Real.exp u) * Real.exp (σ * u) ^ 2 = 1 := by
    rw [abs_of_pos (Real.exp_pos u), ← Real.exp_mul, div_eq_mul_inv, ← Real.exp_neg, pow_two]
    simp only [← Real.exp_add]
    rw [← Real.exp_zero]
    congr 1
    ring
  linear_combination (‖charIntegral a u‖ ^ 2) * hs

theorem integrableOn_and_setIntegral (σ : ℝ) (a : ℝ → ℂ) (ha : Integrable a) (ha2 : MemLp a 2) :
    IntegrableOn (fun y : ℝ => (y ^ (-(2 * σ)) / y) * ‖lineProfile σ a y‖ ^ 2) (Set.Ioi 0) ∧
    ∫ y in Set.Ioi (0 : ℝ), (y ^ (-(2 * σ)) / y) * ‖lineProfile σ a y‖ ^ 2
      = 2 * π * ∫ t : ℝ, ‖a t‖ ^ 2 := by
  have h2π : (2 : ℝ) * π ≠ 0 := by positivity
  have himage : Set.Ioi (0 : ℝ) = Real.exp '' Set.univ := by rw [Set.image_univ, Real.range_exp]
  have hderiv : ∀ x ∈ (Set.univ : Set ℝ), HasDerivWithinAt Real.exp (Real.exp x) Set.univ x :=
    fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt
  have hinj : Set.InjOn Real.exp Set.univ := fun _ _ _ _ h => Real.exp_injective h
  obtain ⟨hF2, hFeq⟩ := memLp_two_fourierInv_and_integral_norm_sq_eq a ha ha2

  have hFint : Integrable (fun w : ℝ => ‖𝓕⁻ a w‖ ^ 2) :=
    (memLp_two_iff_integrable_sq_norm hF2.1).mp hF2
  have hCint : Integrable (fun u : ℝ => ‖charIntegral a u‖ ^ 2) := by
    have h3 : Integrable (fun w : ℝ => ‖charIntegral a (2 * π * w)‖ ^ 2) := by
      simpa only [charIntegral_two_pi_mul] using hFint
    exact (integrable_comp_mul_left_iff (fun u : ℝ => ‖charIntegral a u‖ ^ 2) h2π).mp h3
  refine ⟨?_, ?_⟩
  · rw [himage, integrableOn_image_iff_integrableOn_abs_deriv_smul MeasurableSet.univ hderiv hinj,
      integrableOn_univ]
    simp_rw [collapse]
    exact hCint
  · calc ∫ y in Set.Ioi (0 : ℝ), (y ^ (-(2 * σ)) / y) * ‖lineProfile σ a y‖ ^ 2
        = ∫ u : ℝ, ‖charIntegral a u‖ ^ 2 := by
          rw [himage, integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ hderiv hinj,
            Measure.restrict_univ]
          exact integral_congr_ae (Filter.Eventually.of_forall (collapse σ a))
      _ = |2 * π| • ∫ w : ℝ, ‖charIntegral a (2 * π * w)‖ ^ 2 := by
          rw [Measure.integral_comp_mul_left (fun u : ℝ => ‖charIntegral a u‖ ^ 2) (2 * π),
            smul_smul, abs_inv, mul_inv_cancel₀ (abs_ne_zero.mpr h2π), one_smul]
      _ = 2 * π * ∫ t : ℝ, ‖a t‖ ^ 2 := by
          simp_rw [charIntegral_two_pi_mul]
          rw [hFeq, abs_of_pos (by positivity), smul_eq_mul]

end MellinPlancherel

open MeasureTheory

theorem solution
    (σ : ℝ) (a : ℝ → ℂ) (_ha : Integrable a) (_ha2 : MemLp a 2) :
    IntegrableOn (fun y : ℝ => (y ^ (-(2 * σ)) / y) *
        ‖∫ t : ℝ, (y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I) * a t‖ ^ 2) (Set.Ioi 0) ∧
    ∫ y in Set.Ioi (0 : ℝ), (y ^ (-(2 * σ)) / y) *
        ‖∫ t : ℝ, (y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I) * a t‖ ^ 2
      = 2 * Real.pi * ∫ t : ℝ, ‖a t‖ ^ 2 :=
  MellinPlancherel.integrableOn_and_setIntegral σ a _ha _ha2

end S_MellinParseval_integrableOn_and_setIntegral_Ioi_norm_sq_lineIntegral_eq_two_pi_mul_integral_of_memLp_two
end P2MW

-- merged from Theorems/Thm_MellinParseval_integrableOn_and_setIntegral_Ioi_norm_sq_lineIntegral_eq_two_pi_mul_integral_of_memLp_two.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MellinParseval.integrableOn_and_setIntegral_Ioi_norm_sq_lineIntegral_eq_two_pi_mul_integral_of_memLp_two
    (σ : ℝ) (a : ℝ → ℂ) (_ha : Integrable a) (_ha2 : MemLp a 2) :
    IntegrableOn (fun y : ℝ => (y ^ (-(2 * σ)) / y) *
        ‖∫ t : ℝ, (y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I) * a t‖ ^ 2) (Set.Ioi 0) ∧
    ∫ y in Set.Ioi (0 : ℝ), (y ^ (-(2 * σ)) / y) *
        ‖∫ t : ℝ, (y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I) * a t‖ ^ 2
      = 2 * Real.pi * ∫ t : ℝ, ‖a t‖ ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_MellinParseval_integrableOn_and_setIntegral_Ioi_norm_sq_lineIntegral_eq_two_pi_mul_integral_of_memLp_two.solution

end
