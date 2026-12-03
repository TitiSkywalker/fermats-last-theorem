import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_integrableOn_ball_iff_integrableOn_smul_circleMap

open MeasureTheory Metric Real Set

namespace PolarDiscAux

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem circleMap_eq_center_add_polarCoord_symm (c : ℂ) (p : ℝ × ℝ) :
    circleMap c p.1 p.2 = c + Complex.polarCoord.symm p := by
  simp only [circleMap, Complex.polarCoord_symm_apply, Complex.exp_mul_I]
  push_cast
  ring

theorem indicator_ball_comp_polarCoord_symm (f : ℂ → E) (c : ℂ) (R : ℝ) {p : ℝ × ℝ}
    (hp : p ∈ polarCoord.target) :
    p.1 • (ball (0 : ℂ) R).indicator (fun w ↦ f (c + w)) (Complex.polarCoord.symm p)
      = (Ioo 0 R ×ˢ Ioo (-π) π).indicator (fun q : ℝ × ℝ ↦ q.1 • f (circleMap c q.1 q.2)) p := by
  have hp1 : 0 < p.1 := hp.1
  have hp2 : p.2 ∈ Ioo (-π) π := hp.2
  by_cases hR : p.1 < R
  · have h1 : Complex.polarCoord.symm p ∈ ball (0 : ℂ) R := by
      rw [mem_ball_zero_iff, Complex.norm_polarCoord_symm, abs_of_pos hp1]; exact hR
    have h2 : p ∈ Ioo 0 R ×ˢ Ioo (-π) π := ⟨⟨hp1, hR⟩, hp2⟩
    rw [indicator_of_mem h1, indicator_of_mem h2, circleMap_eq_center_add_polarCoord_symm]
  · have h1 : Complex.polarCoord.symm p ∉ ball (0 : ℂ) R := by
      rw [mem_ball_zero_iff, Complex.norm_polarCoord_symm, abs_of_pos hp1]; exact hR
    have h2 : p ∉ Ioo 0 R ×ˢ Ioo (-π) π := fun h ↦ hR h.1.2
    rw [indicator_of_notMem h1, indicator_of_notMem h2, smul_zero]

theorem Ioo_prod_Ioo_subset_polarCoord_target (R : ℝ) :
    Ioo 0 R ×ˢ Ioo (-π) π ⊆ polarCoord.target :=
  prod_mono Ioo_subset_Ioi_self Subset.rfl

end PolarDiscAux

open PolarDiscAux in
theorem solution {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (f : ℂ → E) (c : ℂ) (R : ℝ) :
    IntegrableOn f (ball c R) ↔
      IntegrableOn (fun p : ℝ × ℝ ↦ p.1 • f (circleMap c p.1 p.2)) (Ioo 0 R ×ˢ Ioo (-π) π) := by

  have h1 : IntegrableOn f (ball c R) ↔
      Integrable ((ball (0 : ℂ) R).indicator (fun w ↦ f (c + w))) := by
    have e : (ball (0 : ℂ) R).indicator (fun w ↦ f (c + w)) = fun w ↦ (ball c R).indicator f (c + w) := by
      ext w
      simp only [indicator, mem_ball, dist_eq_norm, add_sub_cancel_left, sub_zero]
    rw [e, ← integrable_indicator_iff measurableSet_ball]
    constructor
    · exact fun h ↦ h.comp_add_left c
    · intro h
      simpa using h.comp_add_left (-c)

  set G : ℂ → E := (ball (0 : ℂ) R).indicator (fun w ↦ f (c + w)) with hG
  have h2 : Integrable G ↔ Integrable (G ∘ Complex.measurableEquivRealProd.symm) :=
    ((Complex.volume_preserving_equiv_real_prod.symm _).integrable_comp_emb
      Complex.measurableEquivRealProd.symm.measurableEmbedding).symm

  have h3 : Integrable (G ∘ Complex.measurableEquivRealProd.symm) ↔
      IntegrableOn (G ∘ Complex.measurableEquivRealProd.symm) (polarCoord.symm '' polarCoord.target) := by
    rw [polarCoord.symm_image_target_eq_source, ← integrableOn_univ]
    exact ⟨fun h ↦ h.mono_set (subset_univ _),
      fun h ↦ h.congr_set_ae polarCoord_source_ae_eq_univ.symm⟩
  rw [h1, h2, h3, integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume
    polarCoord.open_target.measurableSet
    (fun p _ ↦ (hasFDerivAt_polarCoord_symm p).hasFDerivWithinAt) polarCoord.symm.injOn]
  simp only [det_fderivPolarCoordSymm, Function.comp_apply,
    Complex.measurableEquivRealProd_symm_polarCoord_symm_apply]

  have heq : EqOn (fun p : ℝ × ℝ ↦ |p.1| • G (Complex.polarCoord.symm p))
      ((Ioo 0 R ×ˢ Ioo (-π) π).indicator (fun q : ℝ × ℝ ↦ q.1 • f (circleMap c q.1 q.2)))
      polarCoord.target := fun p hp ↦ by
    simp only [hG]
    rw [abs_of_pos (show 0 < p.1 from hp.1)]
    exact indicator_ball_comp_polarCoord_symm f c R hp
  rw [integrableOn_congr_fun heq polarCoord.open_target.measurableSet]
  rw [IntegrableOn, integrable_indicator_iff (measurableSet_Ioo.prod measurableSet_Ioo),
    IntegrableOn, Measure.restrict_restrict (measurableSet_Ioo.prod measurableSet_Ioo),
    inter_eq_left.mpr (Ioo_prod_Ioo_subset_polarCoord_target R)]
  rfl

end S_Complex_integrableOn_ball_iff_integrableOn_smul_circleMap
end P2MW

-- merged from Theorems/Thm_Complex_integrableOn_ball_iff_integrableOn_smul_circleMap.lean
section
theorem Complex.integrableOn_ball_iff_integrableOn_smul_circleMap {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (f : ℂ → E) (c : ℂ) (R : ℝ) :
    MeasureTheory.IntegrableOn f (Metric.ball c R) ↔
      MeasureTheory.IntegrableOn (fun p : ℝ × ℝ ↦ p.1 • f (circleMap c p.1 p.2))
        (Set.Ioo 0 R ×ˢ Set.Ioo (-Real.pi) Real.pi) := by p2m_exact_reverting @_root_.P2MW.S_Complex_integrableOn_ball_iff_integrableOn_smul_circleMap.solution

end
