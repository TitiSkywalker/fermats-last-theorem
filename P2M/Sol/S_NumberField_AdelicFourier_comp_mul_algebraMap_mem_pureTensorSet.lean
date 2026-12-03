import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_NumberField_AdelicFourier
import P2M.Util
namespace P2MW.S_NumberField_AdelicFourier_comp_mul_algebraMap_mem_pureTensorSet

set_option autoImplicit false
set_option maxHeartbeats 1600000

noncomputable section

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_comp_mul_algebraMap_mem_pureTensorSet.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_comp_mul_algebraMap_mem_pureTensorSet.NumberField.AdelicFourier IsDedekindDomain"
open scoped Classical SchwartzMap

namespace NumberField
p2m_export "NumberField" "InfiniteAdeleRing InfiniteAdeleRing.mixedEmbedding_eq_algebraMap_comp mixedEmbedding mixedEmbedding.mixedSpace InfiniteAdeleRing.ringEquiv_mixedSpace AdeleRing"
namespace AdelicFourier
p2m_export "NumberField.AdelicFourier" "pureTensorSet"
namespace Ws25DIL
p2m_open "NumberField.AdelicFourier NumberField"

def mulLeftLinearEquiv {A : Type*} [CommRing A] [Algebra ℝ A] (c c' : A) (h : c' * c = 1) :
    A ≃ₗ[ℝ] A where
  toFun x := c * x
  invFun x := c' * x
  map_add' x y := mul_add c x y
  map_smul' r x := by simp only [RingHom.id_apply, mul_smul_comm]
  left_inv x := by show c' * (c * x) = x; rw [← mul_assoc, h, one_mul]
  right_inv x := by show c * (c' * x) = x; rw [← mul_assoc, mul_comm c, h, one_mul]

def mulLeftHomeomorph {A : Type*} [CommRing A] [TopologicalSpace A] [ContinuousMul A]
    (c c' : A) (h : c' * c = 1) : A ≃ₜ A where
  toFun x := c * x
  invFun x := c' * x
  left_inv x := by show c' * (c * x) = x; rw [← mul_assoc, h, one_mul]
  right_inv x := by show c * (c' * x) = x; rw [← mul_assoc, mul_comm c, h, one_mul]
  continuous_toFun := continuous_const.mul continuous_id
  continuous_invFun := continuous_const.mul continuous_id

variable (F : Type) [Field F] [NumberField F]

theorem dil_impl {a : F} (ha : a ≠ 0)
    {f : AdeleRing (𝓞 F) F → ℂ} (hf : f ∈ pureTensorSet F) :
    (fun x ↦ f (algebraMap F (AdeleRing (𝓞 F) F) a * x)) ∈ pureTensorSet F := by
  obtain ⟨g, h, hlc, hcs, rfl⟩ := hf

  set c : mixedEmbedding.mixedSpace F := mixedEmbedding F a with hc
  set c' : mixedEmbedding.mixedSpace F := mixedEmbedding F a⁻¹ with hc'
  have hcc : c' * c = 1 := by rw [hc, hc', ← map_mul, inv_mul_cancel₀ ha, map_one]
  let M : mixedEmbedding.mixedSpace F ≃L[ℝ] mixedEmbedding.mixedSpace F :=
    (mulLeftLinearEquiv c c' hcc).toContinuousLinearEquiv
  have hM : ∀ v, M v = c * v := fun v => rfl
  let g' : 𝓢(mixedEmbedding.mixedSpace F, ℂ) := SchwartzMap.compCLMOfContinuousLinearEquiv ℝ M g
  have hg' : ∀ v, g' v = g (c * v) := fun v => by
    show (SchwartzMap.compCLMOfContinuousLinearEquiv ℝ M g) v = _
    rw [SchwartzMap.compCLMOfContinuousLinearEquiv_apply]
    rfl

  set d : FiniteAdeleRing (𝓞 F) F := algebraMap F (FiniteAdeleRing (𝓞 F) F) a with hd
  set d' : FiniteAdeleRing (𝓞 F) F := algebraMap F (FiniteAdeleRing (𝓞 F) F) a⁻¹ with hd'
  have hdd : d' * d = 1 := by rw [hd, hd', ← map_mul, inv_mul_cancel₀ ha, map_one]
  let Φ : FiniteAdeleRing (𝓞 F) F ≃ₜ FiniteAdeleRing (𝓞 F) F := mulLeftHomeomorph d d' hdd
  have hΦ : (fun z => h (d * z)) = h ∘ Φ := rfl
  refine ⟨g', fun z => h (d * z), hlc.comp_continuous (continuous_const.mul continuous_id),
    by rw [hΦ]; exact hcs.comp_homeomorph Φ, ?_⟩
  funext x
  have h1 : (algebraMap F (AdeleRing (𝓞 F) F) a * x).1 = algebraMap F (InfiniteAdeleRing F) a * x.1 := rfl
  have h2 : (algebraMap F (AdeleRing (𝓞 F) F) a * x).2 = d * x.2 := rfl
  show g (InfiniteAdeleRing.ringEquiv_mixedSpace F (algebraMap F (AdeleRing (𝓞 F) F) a * x).1)
      * h (algebraMap F (AdeleRing (𝓞 F) F) a * x).2
    = g' (InfiniteAdeleRing.ringEquiv_mixedSpace F x.1) * h (d * x.2)
  rw [h1, h2, map_mul, ← InfiniteAdeleRing.mixedEmbedding_eq_algebraMap_comp, hg']

end NumberField.AdelicFourier.Ws25DIL

end

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_comp_mul_algebraMap_mem_pureTensorSet.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_comp_mul_algebraMap_mem_pureTensorSet.NumberField.AdelicFourier IsDedekindDomain"
open scoped Classical

theorem solution
    (F : Type) [Field F] [NumberField F] {a : F} (ha : a ≠ 0)
    {f : AdeleRing (𝓞 F) F → ℂ} (hf : f ∈ pureTensorSet F) :
    (fun x ↦ f (algebraMap F (AdeleRing (𝓞 F) F) a * x)) ∈ pureTensorSet F :=
  NumberField.AdelicFourier.Ws25DIL.dil_impl F ha hf
