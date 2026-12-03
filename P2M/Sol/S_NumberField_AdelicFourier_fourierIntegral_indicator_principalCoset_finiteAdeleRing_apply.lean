import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.Notation
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_NumberField_AdelicFourier
import Definitions.Def_NumberField_AdelicBox
import P2M.Util
namespace P2MW.S_NumberField_AdelicFourier_fourierIntegral_indicator_principalCoset_finiteAdeleRing_apply

set_option autoImplicit false
set_option maxHeartbeats 1600000

noncomputable section

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_fourierIntegral_indicator_principalCoset_finiteAdeleRing_apply.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_fourierIntegral_indicator_principalCoset_finiteAdeleRing_apply.NumberField.AdelicFourier NumberField.AdelicBox AutomorphicForm IsDedekindDomain MeasureTheory"

open scoped Classical FourierTransform nonZeroDivisors

namespace NumberField
namespace AdelicFourier
p2m_export "NumberField.AdelicFourier" "fourierIntegral fourierIntegral_def"
namespace Ws25Fcoset
p2m_open "NumberField.AdelicFourier NumberField"

variable {F : Type} [Field F] [NumberField F]
  [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)]
  (ν : Measure (FiniteAdeleRing (𝓞 F) F)) [ν.IsAddHaarMeasure]
  (ψf : AddChar (FiniteAdeleRing (𝓞 F) F) ℂ)

omit [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)] in

theorem addChar_neg_eq_one_iff (x : FiniteAdeleRing (𝓞 F) F) : ψf (-x) = 1 ↔ ψf x = 1 := by
  have key : ψf (-x) * ψf x = 1 := by
    rw [← AddChar.map_add_eq_mul, neg_add_cancel, AddChar.map_zero_eq_one]
  constructor
  · intro h
    rw [h, one_mul] at key
    exact key
  · intro h
    rw [h, mul_one] at key
    exact key

theorem setIntegral_image_add_left (g : FiniteAdeleRing (𝓞 F) F → ℂ)
    (c : FiniteAdeleRing (𝓞 F) F) (B : Set (FiniteAdeleRing (𝓞 F) F)) :
    ∫ v in (fun b => c + b) '' B, g v ∂ν = ∫ b in B, g (c + b) ∂ν := by
  have h := (measurePreserving_add_left ν c).setIntegral_preimage_emb
    (measurableEmbedding_addLeft c) g ((fun b => c + b) '' B)
  rw [Set.preimage_image_eq B (add_right_injective c)] at h
  exact h.symm

theorem setIntegral_addChar_eq_ite {B : Set (FiniteAdeleRing (𝓞 F) F)} (hBm : MeasurableSet B)
    (hadd : ∀ ⦃x y⦄, x ∈ B → y ∈ B → x + y ∈ B) (hneg : ∀ ⦃x⦄, x ∈ B → -x ∈ B)
    (ξ : FiniteAdeleRing (𝓞 F) F) :
    ∫ z in B, ψf (ξ * z) ∂ν = if (∀ z ∈ B, ψf (ξ * z) = 1) then ((ν B).toReal : ℂ) else 0 := by
  split_ifs with h
  · rw [setIntegral_congr_fun hBm (fun z hz => h z hz), setIntegral_const]
    simp [Measure.real, Complex.real_smul]
  · have h' : ∃ c ∈ B, ψf (ξ * c) ≠ 1 := by
      by_contra h'
      exact h (fun z hz => by_contra fun hz' => h' ⟨z, hz, hz'⟩)
    obtain ⟨c, hcB, hc⟩ := h'
    have hpre : (fun z : FiniteAdeleRing (𝓞 F) F => c + z) ⁻¹' B = B := by
      ext z
      simp only [Set.mem_preimage]
      exact ⟨fun hz => by simpa using hadd (hneg hcB) hz, fun hz => hadd hcB hz⟩
    have hshift : ∫ z in B, ψf (ξ * (c + z)) ∂ν = ∫ z in B, ψf (ξ * z) ∂ν := by
      have h := (measurePreserving_add_left ν c).setIntegral_preimage_emb
        (measurableEmbedding_addLeft c) (fun z => ψf (ξ * z)) B
      rwa [hpre] at h
    have hkey : ψf (ξ * c) * ∫ z in B, ψf (ξ * z) ∂ν = ∫ z in B, ψf (ξ * z) ∂ν := by
      calc ψf (ξ * c) * ∫ z in B, ψf (ξ * z) ∂ν
          = ∫ z in B, ψf (ξ * c) * ψf (ξ * z) ∂ν := (integral_const_mul _ _).symm
        _ = ∫ z in B, ψf (ξ * (c + z)) ∂ν := by
            refine setIntegral_congr_fun hBm (fun z _ => ?_)
            rw [mul_add, AddChar.map_add_eq_mul]
        _ = ∫ z in B, ψf (ξ * z) ∂ν := hshift
    by_contra hI
    apply hc
    have h1 : ψf (ξ * c) * ∫ z in B, ψf (ξ * z) ∂ν = 1 * ∫ z in B, ψf (ξ * z) ∂ν := by
      rw [hkey, one_mul]
    exact mul_right_cancel₀ hI h1

theorem fourierIntegral_indicator_coset (c a w : FiniteAdeleRing (𝓞 F) F) :
    fourierIntegral ψf ν
        (((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F).indicator 1) w
      = ψf (-(c * w))
        * ((ν ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F)).toReal : ℂ)
        * (if ∀ z ∈ integralFiniteAdeles (𝓞 F) F, ψf (a * w * z) = 1 then 1 else 0) := by

  have hO_cpt : IsCompact (integralFiniteAdeles (𝓞 F) F) := isCompact_integralFiniteAdeles (K := F)
  have hB_cpt : IsCompact ((fun z => a * z) '' integralFiniteAdeles (𝓞 F) F) :=
    hO_cpt.image (continuous_const.mul continuous_id)
  have hBm : MeasurableSet ((fun z => a * z) '' integralFiniteAdeles (𝓞 F) F) :=
    hB_cpt.isClosed.measurableSet
  have hS_eq : (fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F
      = (fun b => c + b) '' ((fun z => a * z) '' integralFiniteAdeles (𝓞 F) F) :=
    (Set.image_image (fun b => c + b) (fun z => a * z) (integralFiniteAdeles (𝓞 F) F)).symm
  have hS_cpt : IsCompact ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F) :=
    hO_cpt.image (continuous_const.add (continuous_const.mul continuous_id))
  have hSm : MeasurableSet ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F) :=
    hS_cpt.isClosed.measurableSet
  have hadd : ∀ ⦃x y⦄, x ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F →
      y ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F →
      x + y ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F := by
    rintro x y ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩
    exact ⟨z₁ + z₂, fun v => add_mem (hz₁ v) (hz₂ v), by simp only [mul_add]⟩
  have hneg : ∀ ⦃x⦄, x ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F →
      -x ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F := by
    rintro x ⟨z, hz, rfl⟩
    exact ⟨-z, fun v => neg_mem (hz v), by simp only [mul_neg]⟩

  have h1 : fourierIntegral ψf ν
        (((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F).indicator 1) w
      = ∫ v in (fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F, ψf (-(v * w)) ∂ν := by
    rw [fourierIntegral_def]
    have hrw : (fun v => ψf (-(v * w))
          * ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F).indicator 1 v)
        = ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F).indicator
            (fun v => ψf (-(v * w))) := by
      funext v
      by_cases hv : v ∈ (fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F
      · rw [Set.indicator_of_mem hv, Set.indicator_of_mem hv, Pi.one_apply, mul_one]
      · rw [Set.indicator_of_notMem hv, Set.indicator_of_notMem hv, mul_zero]
    rw [hrw, integral_indicator hSm]

  have h2 : ∫ v in (fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F, ψf (-(v * w)) ∂ν
      = ψf (-(c * w))
        * ∫ b in (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F, ψf (-w * b) ∂ν := by
    rw [hS_eq, setIntegral_image_add_left ν (fun v => ψf (-(v * w))) c, ← integral_const_mul]
    refine setIntegral_congr_fun hBm (fun b _ => ?_)
    rw [← AddChar.map_add_eq_mul]
    congr 1
    ring

  have h3 := setIntegral_addChar_eq_ite ν ψf hBm hadd hneg (-w)

  have h4 : (∀ b ∈ (fun z => a * z) '' integralFiniteAdeles (𝓞 F) F, ψf (-w * b) = 1)
      ↔ (∀ z ∈ integralFiniteAdeles (𝓞 F) F, ψf (a * w * z) = 1) := by
    constructor
    · intro h z hz
      have hb := h (a * z) ⟨z, hz, rfl⟩
      have e : -w * (a * z) = -(a * w * z) := by ring
      rw [e, addChar_neg_eq_one_iff] at hb
      exact hb
    · rintro h b ⟨z, hz, rfl⟩
      have e : -w * (a * z) = -(a * w * z) := by ring
      rw [e, addChar_neg_eq_one_iff]
      exact h z hz

  have h5 : ν ((fun z => c + a * z) '' integralFiniteAdeles (𝓞 F) F)
      = ν ((fun z => a * z) '' integralFiniteAdeles (𝓞 F) F) := by
    rw [hS_eq, Set.image_add_left, measure_preimage_add]
  rw [h1, h2, h3, h5]
  by_cases hc : ∀ z ∈ integralFiniteAdeles (𝓞 F) F, ψf (a * w * z) = 1
  · rw [if_pos (h4.mpr hc), if_pos hc, mul_one]
  · rw [if_neg (fun h => hc (h4.mp h)), if_neg hc, mul_zero, mul_zero]

end NumberField.AdelicFourier.Ws25Fcoset

end

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_fourierIntegral_indicator_principalCoset_finiteAdeleRing_apply.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_fourierIntegral_indicator_principalCoset_finiteAdeleRing_apply.NumberField.AdelicFourier NumberField.AdelicBox AutomorphicForm IsDedekindDomain MeasureTheory"
open scoped Classical FourierTransform nonZeroDivisors

open scoped Classical in
theorem solution
    (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)]
    (ν : MeasureTheory.Measure (FiniteAdeleRing (𝓞 F) F)) [ν.IsAddHaarMeasure]
    {ψf : AddChar (FiniteAdeleRing (𝓞 F) F) ℂ} (hψf : Continuous ψf)
    (d : 𝓞 F) (hd : d ≠ 0) (k : F) (w : FiniteAdeleRing (𝓞 F) F) :
    fourierIntegral ψf ν
        (((fun z ↦ algebraMap F (FiniteAdeleRing (𝓞 F) F) k + algebraMap F (FiniteAdeleRing (𝓞 F) F) (d : F) * z) ''
            integralFiniteAdeles (𝓞 F) F).indicator 1)
        w
      = ψf (-(algebraMap F (FiniteAdeleRing (𝓞 F) F) k * w))
        * ((ν ((fun z ↦ algebraMap F (FiniteAdeleRing (𝓞 F) F) k + algebraMap F (FiniteAdeleRing (𝓞 F) F) (d : F) * z) ''
            integralFiniteAdeles (𝓞 F) F)).toReal : ℂ)
        * (if ∀ z ∈ integralFiniteAdeles (𝓞 F) F,
              ψf (algebraMap F (FiniteAdeleRing (𝓞 F) F) (d : F) * w * z) = 1
            then 1 else 0) :=
  NumberField.AdelicFourier.Ws25Fcoset.fourierIntegral_indicator_coset ν ψf
    (algebraMap F (FiniteAdeleRing (𝓞 F) F) k) (algebraMap F (FiniteAdeleRing (𝓞 F) F) (d : F)) w
