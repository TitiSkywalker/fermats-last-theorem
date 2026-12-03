import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Quaternion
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
import Mathlib.Order.Category.Lat
import Mathlib.Order.Grade
import Mathlib.Probability.Distributions.Gaussian.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.CompletelyRegular
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.PeakFunction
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
import Mathlib.Order.Quotient
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MellinParseval_setIntegral_Ioi_inv_mul_cpow_neg_mul_lineIntegral_eq_two_pi_mul

set_option autoImplicit false

noncomputable section

open MeasureTheory Real
open scoped FourierTransform

namespace Ws31
namespace MellinInv

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

def lineProfile (σ : ℝ) (a : ℝ → E) (y : ℝ) : E :=
  ∫ t : ℝ, (((y : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I)) • a t)

def HasIntegrableProfile (σ : ℝ) (b : ℝ → E) : Prop :=
  IntegrableOn (fun y : ℝ => ((y ^ (-σ) / y : ℝ) : ℂ) • lineProfile σ b y) (Set.Ioi (0 : ℝ))

def charIntegral (a : ℝ → E) (u : ℝ) : E :=
  ∫ t : ℝ, Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) • a t

theorem cpow_exp_eq (σ u t : ℝ) :
    ((Real.exp u : ℝ) : ℂ) ^ ((σ : ℂ) + (t : ℂ) * Complex.I)
      = ((Real.exp (σ * u) : ℝ) : ℂ) * Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) := by
  have hpos : (0 : ℝ) < Real.exp u := Real.exp_pos u
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hpos.ne'), ← Complex.ofReal_log hpos.le,
    Real.log_exp, mul_add, Complex.exp_add, Complex.ofReal_exp, Complex.ofReal_mul, Complex.ofReal_mul]
  congr 1 <;> (congr 1; ring)

theorem cpow_exp_eq_zero (u t : ℝ) :
    ((Real.exp u : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) = Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) := by
  have hpos : (0 : ℝ) < Real.exp u := Real.exp_pos u
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hpos.ne'), ← Complex.ofReal_log hpos.le,
    Real.log_exp]
  congr 1
  push_cast
  ring

theorem lineProfile_exp (σ : ℝ) (a : ℝ → E) (u : ℝ) :
    lineProfile σ a (Real.exp u) = ((Real.exp (σ * u) : ℝ) : ℂ) • charIntegral a u := by
  unfold lineProfile charIntegral
  rw [← integral_smul]
  congr 1
  funext t
  rw [cpow_exp_eq, mul_smul]

theorem charIntegral_two_pi_mul (a : ℝ → E) (w : ℝ) : charIntegral a (2 * π * w) = 𝓕⁻ a w := by
  rw [fourierInv_eq']
  unfold charIntegral
  have h : ∀ t : ℝ, ((t * (2 * π * w) : ℝ) : ℂ) = ((2 * π * inner ℝ t w : ℝ) : ℂ) := fun t => by
    rw [Real.inner_apply]
    push_cast
    ring
  simp_rw [h]

theorem charIntegral_eq_integral_mul (b : ℝ → ℂ) (u : ℝ) :
    charIntegral b u = ∫ t : ℝ, Complex.exp (((t * u : ℝ) : ℂ) * Complex.I) * b t := by
  unfold charIntegral
  simp_rw [smul_eq_mul]

theorem HasIntegrableProfile.integrable_fourierInv {σ : ℝ} {b : ℝ → E}
    (hbp : HasIntegrableProfile σ b) : Integrable (𝓕⁻ b) := by
  have h2π : (2 : ℝ) * π ≠ 0 := by positivity
  have himage : Set.Ioi (0 : ℝ) = Real.exp '' Set.univ := by rw [Set.image_univ, Real.range_exp]
  have hderiv : ∀ x ∈ (Set.univ : Set ℝ), HasDerivWithinAt Real.exp (Real.exp x) Set.univ x :=
    fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt
  have hinj : Set.InjOn Real.exp Set.univ := fun _ _ _ _ h => Real.exp_injective h
  have h1 := hbp
  unfold HasIntegrableProfile at h1
  rw [himage, integrableOn_image_iff_integrableOn_abs_deriv_smul MeasurableSet.univ hderiv hinj,
    integrableOn_univ] at h1
  have h2 : ∀ u : ℝ, |Real.exp u| • ((((Real.exp u ^ (-σ) / Real.exp u : ℝ) : ℂ)) •
      lineProfile σ b (Real.exp u)) = charIntegral b u := by
    intro u
    rw [lineProfile_exp, ← Complex.coe_smul, smul_smul, smul_smul]
    have hs : |Real.exp u| * (Real.exp u ^ (-σ) / Real.exp u) * Real.exp (σ * u) = 1 := by
      rw [abs_of_pos (Real.exp_pos u), ← Real.exp_mul, div_eq_mul_inv, ← Real.exp_neg]
      simp only [← Real.exp_add]
      rw [← Real.exp_zero]
      congr 1
      ring
    have hsC : ((|Real.exp u| : ℝ) : ℂ) * ((Real.exp u ^ (-σ) / Real.exp u : ℝ) : ℂ) *
        ((Real.exp (σ * u) : ℝ) : ℂ) = 1 := by
      exact_mod_cast hs
    rw [hsC, one_smul]
  simp_rw [h2] at h1
  have h3 : Integrable (fun w : ℝ => charIntegral b (2 * π * w)) := h1.comp_mul_left' h2π
  simpa only [charIntegral_two_pi_mul] using h3

theorem main (a : ℝ → ℂ) (ha : Integrable a) (hac : Continuous a)
    (hap : IntegrableOn (fun y : ℝ => ((y ^ (-(0 : ℝ)) / y : ℝ) : ℂ) *
        ∫ t : ℝ, (y : ℂ) ^ (((0 : ℝ) : ℂ) + (t : ℂ) * Complex.I) * a t) (Set.Ioi 0))
    (t₀ : ℝ) :
    ∫ y in Set.Ioi (0 : ℝ), ((y⁻¹ : ℝ) : ℂ) * ((y : ℂ) ^ (-((t₀ : ℂ) * Complex.I)) *
        ∫ t : ℝ, (y : ℂ) ^ ((t : ℂ) * Complex.I) * a t) = ((2 * Real.pi : ℝ) : ℂ) * a t₀ := by
  have h2π : (2 : ℝ) * π ≠ 0 := by positivity

  have hap' : HasIntegrableProfile 0 a := by
    unfold HasIntegrableProfile lineProfile
    simpa only [smul_eq_mul] using hap
  have hFa : Integrable (𝓕⁻ a) := hap'.integrable_fourierInv
  have hFa' : Integrable (𝓕 fun x : ℝ => a (-x)) := by
    rw [← fourierInv_eq_fourier_comp_neg a]
    exact hFa
  have hinv : 𝓕⁻ (𝓕 fun x : ℝ => a (-x)) = fun x : ℝ => a (-x) :=
    (hac.comp continuous_neg).fourierInv_fourier_eq ha.comp_neg hFa'

  have himage : Set.Ioi (0 : ℝ) = Real.exp '' Set.univ := by rw [Set.image_univ, Real.range_exp]
  have hderiv : ∀ x ∈ (Set.univ : Set ℝ), HasDerivWithinAt Real.exp (Real.exp x) Set.univ x :=
    fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt
  have hinj : Set.InjOn Real.exp Set.univ := fun _ _ _ _ h => Real.exp_injective h
  have hcollapse : ∀ u : ℝ, |Real.exp u| • ((((Real.exp u)⁻¹ : ℝ) : ℂ) *
      ((((Real.exp u : ℝ) : ℂ) ^ (-((t₀ : ℂ) * Complex.I))) *
        ∫ t : ℝ, ((Real.exp u : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) * a t))
      = Complex.exp ((((-t₀) * u : ℝ) : ℂ) * Complex.I) * charIntegral a u := by
    intro u
    have hker : ((Real.exp u : ℝ) : ℂ) ^ (-((t₀ : ℂ) * Complex.I))
        = Complex.exp ((((-t₀) * u : ℝ) : ℂ) * Complex.I) := by
      rw [show -((t₀ : ℂ) * Complex.I) = ((-t₀ : ℝ) : ℂ) * Complex.I by push_cast; ring]
      exact cpow_exp_eq_zero u (-t₀)
    have hprof : (∫ t : ℝ, ((Real.exp u : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) * a t) = charIntegral a u := by
      unfold charIntegral
      congr 1
      funext t
      rw [cpow_exp_eq_zero, smul_eq_mul]
    rw [hker, hprof, ← Complex.coe_smul, smul_eq_mul, abs_of_pos (Real.exp_pos u), ← mul_assoc,
      ← Complex.ofReal_mul, mul_inv_cancel₀ (Real.exp_pos u).ne', Complex.ofReal_one, one_mul]
  have hc : ∀ w : ℝ, (((-t₀) * (2 * π * w) : ℝ) : ℂ) = ((w * (2 * π * (-t₀)) : ℝ) : ℂ) := fun w => by
    push_cast
    ring
  calc ∫ y in Set.Ioi (0 : ℝ), ((y⁻¹ : ℝ) : ℂ) * ((y : ℂ) ^ (-((t₀ : ℂ) * Complex.I)) *
          ∫ t : ℝ, (y : ℂ) ^ ((t : ℂ) * Complex.I) * a t)
      = ∫ u : ℝ, Complex.exp ((((-t₀) * u : ℝ) : ℂ) * Complex.I) * charIntegral a u := by
        rw [himage, integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ hderiv hinj,
          Measure.restrict_univ]
        exact integral_congr_ae (Filter.Eventually.of_forall hcollapse)
    _ = |2 * π| • ∫ w : ℝ, Complex.exp ((((-t₀) * (2 * π * w) : ℝ) : ℂ) * Complex.I) *
          charIntegral a (2 * π * w) := by
        rw [Measure.integral_comp_mul_left
            (fun u : ℝ => Complex.exp ((((-t₀) * u : ℝ) : ℂ) * Complex.I) * charIntegral a u) (2 * π),
          smul_smul, abs_inv, mul_inv_cancel₀ (abs_ne_zero.mpr h2π), one_smul]
    _ = |2 * π| • 𝓕⁻ (𝓕⁻ a) (-t₀) := by
        congr 1
        rw [← charIntegral_two_pi_mul (𝓕⁻ a) (-t₀), charIntegral_eq_integral_mul (𝓕⁻ a)]
        simp_rw [charIntegral_two_pi_mul, hc]
    _ = |2 * π| • a t₀ := by
        rw [fourierInv_eq_fourier_comp_neg a, hinv]
        simp only [neg_neg]
    _ = ((2 * Real.pi : ℝ) : ℂ) * a t₀ := by
        rw [abs_of_pos (by positivity : (0 : ℝ) < 2 * π), Complex.real_smul]

end Ws31.MellinInv

end

open MeasureTheory
open scoped ComplexConjugate

theorem solution
    (a : ℝ → ℂ) (_ha : Integrable a) (_hac : Continuous a)
    (_hap : IntegrableOn (fun y : ℝ => ((y ^ (-(0 : ℝ)) / y : ℝ) : ℂ) *
        ∫ t : ℝ, (y : ℂ) ^ (((0 : ℝ) : ℂ) + (t : ℂ) * Complex.I) * a t) (Set.Ioi 0))
    (t₀ : ℝ) :
    ∫ y in Set.Ioi (0 : ℝ), ((y⁻¹ : ℝ) : ℂ) * ((y : ℂ) ^ (-((t₀ : ℂ) * Complex.I)) *
        ∫ t : ℝ, (y : ℂ) ^ ((t : ℂ) * Complex.I) * a t) = ((2 * Real.pi : ℝ) : ℂ) * a t₀ :=
  Ws31.MellinInv.main a _ha _hac _hap t₀

end S_MellinParseval_setIntegral_Ioi_inv_mul_cpow_neg_mul_lineIntegral_eq_two_pi_mul
end P2MW

-- merged from Theorems/Thm_MellinParseval_setIntegral_Ioi_inv_mul_cpow_neg_mul_lineIntegral_eq_two_pi_mul.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate

theorem MellinParseval.setIntegral_Ioi_inv_mul_cpow_neg_mul_lineIntegral_eq_two_pi_mul
    (a : ℝ → ℂ) (_ha : Integrable a) (_hac : Continuous a)
    (_hap : IntegrableOn (fun y : ℝ => ((y ^ (-(0 : ℝ)) / y : ℝ) : ℂ) *
        ∫ t : ℝ, (y : ℂ) ^ (((0 : ℝ) : ℂ) + (t : ℂ) * Complex.I) * a t) (Set.Ioi 0))
    (t₀ : ℝ) :
    ∫ y in Set.Ioi (0 : ℝ), ((y⁻¹ : ℝ) : ℂ) * ((y : ℂ) ^ (-((t₀ : ℂ) * Complex.I)) *
        ∫ t : ℝ, (y : ℂ) ^ ((t : ℂ) * Complex.I) * a t) = ((2 * Real.pi : ℝ) : ℂ) * a t₀ := by p2m_exact_reverting @_root_.P2MW.S_MellinParseval_setIntegral_Ioi_inv_mul_cpow_neg_mul_lineIntegral_eq_two_pi_mul.solution

end
