import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.LowerUpperTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_div_le_of_le_setAverage_of_nonpos

open Real MeasureTheory Metric

theorem solution {α : Type*} [MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {s E : Set α} {ψ : α → ℝ} {A θ : ℝ}
    (hsm : MeasurableSet s) (hψ : MeasureTheory.IntegrableOn ψ s μ) (hψ0 : ∀ x ∈ s, ψ x ≤ 0)
    (hE : E ⊆ s) (hs0 : μ s ≠ 0) (hs : μ s ≠ ⊤) (hθ : 0 < θ) (hθE : θ * μ.real s ≤ μ.real E)
    (hA : -A ≤ ⨍ x in s, ψ x ∂μ) :
    ∃ x ∈ E, -A / θ ≤ ψ x := by
  have hψ0' : ∀ᵐ x ∂μ.restrict s, ψ x ≤ 0 := ae_restrict_of_forall_mem hsm hψ0
  have hsr : 0 < μ.real s := ENNReal.toReal_pos hs0 hs
  have hEr : 0 < μ.real E := lt_of_lt_of_le (mul_pos hθ hsr) hθE
  have hEtop : μ E ≠ ⊤ := measure_ne_top_of_subset hE hs
  have hE0 : μ E ≠ 0 := fun h ↦ hEr.ne' ((measureReal_eq_zero_iff hEtop).mpr h)
  have hψE : IntegrableOn ψ E μ := hψ.mono_set hE
  have h1 : ∫ x in s, ψ x ∂μ ≤ ∫ x in E, ψ x ∂μ := by
    have := setIntegral_mono_set (μ := μ) (f := fun x ↦ -ψ x) hψ.neg
      (hψ0'.mono fun x hx ↦ by simpa using hx) hE.eventuallyLE
    simpa [integral_neg] using this
  have h2 : -A * μ.real s ≤ ∫ x in s, ψ x ∂μ := by
    rw [← measure_smul_setAverage ψ hs, smul_eq_mul, mul_comm]
    exact mul_le_mul_of_nonneg_left hA hsr.le
  have hA0 : 0 ≤ A := by
    have : ⨍ x in s, ψ x ∂μ ≤ 0 := by
      rw [setAverage_eq, smul_eq_mul]
      exact mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.mpr hsr.le) (integral_nonpos_of_ae hψ0')
    linarith
  have h3 : -A / θ ≤ ⨍ x in E, ψ x ∂μ := by
    rw [setAverage_eq, smul_eq_mul]
    have h4 : -A * (μ.real E / θ) ≤ -A * μ.real s := by
      have : μ.real s ≤ μ.real E / θ := by rw [le_div_iff₀ hθ, mul_comm]; exact hθE
      exact mul_le_mul_of_nonpos_left this (by linarith)
    calc -A / θ = (μ.real E)⁻¹ * (-A * (μ.real E / θ)) := by field_simp
      _ ≤ (μ.real E)⁻¹ * ∫ x in E, ψ x ∂μ :=
        mul_le_mul_of_nonneg_left (h4.trans (h2.trans h1)) (inv_nonneg.mpr hEr.le)
  obtain ⟨x, hx, hle⟩ := exists_setAverage_le hE0 hEtop hψE
  exact ⟨x, hx, h3.trans hle⟩

end S_MeasureTheory_exists_div_le_of_le_setAverage_of_nonpos
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_div_le_of_le_setAverage_of_nonpos.lean
section
theorem MeasureTheory.exists_div_le_of_le_setAverage_of_nonpos {α : Type*} [MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {s E : Set α} {ψ : α → ℝ} {A θ : ℝ}
    (hsm : MeasurableSet s) (hψ : MeasureTheory.IntegrableOn ψ s μ) (hψ0 : ∀ x ∈ s, ψ x ≤ 0)
    (hE : E ⊆ s) (hs0 : μ s ≠ 0) (hs : μ s ≠ ⊤) (hθ : 0 < θ) (hθE : θ * μ.real s ≤ μ.real E)
    (hA : -A ≤ ⨍ x in s, ψ x ∂μ) :
    ∃ x ∈ E, -A / θ ≤ ψ x := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_div_le_of_le_setAverage_of_nonpos.solution

end
