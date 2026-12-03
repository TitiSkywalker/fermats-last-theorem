import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.FunctionsBoundedAtInfty
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.WithTop
import Lean.Meta.Inductive
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.WithTop.Untop0
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Filter.ZeroAndBoundedAtFilter
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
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
import Mathlib.Topology.MetricSpace.Bilipschitz
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_exists_meromorphicOrderAt_eq_coe_of_tendsto_atImInfty

noncomputable section

open UpperHalfPlane Filter
open scoped MatrixGroups Topology

namespace ModularCurve
namespace OrderFiniteProof

def UHP : Set ℂ := {z : ℂ | 0 < z.im}

theorem convex_UHP : Convex ℝ UHP := convex_halfSpace_im_gt 0

theorem isPreconnected_UHP : IsPreconnected UHP := convex_UHP.isPreconnected

theorem coe_mem_UHP (τ : ℍ) : (τ : ℂ) ∈ UHP := τ.im_pos

theorem meromorphicOn_of_forall (F : ℍ → ℂ)
    (hF : ∀ τ : ℍ, MeromorphicAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ)) :
    MeromorphicOn (fun z : ℂ => F (ofComplex z)) UHP := by
  intro z hz
  have := hF ⟨z, hz⟩
  simpa using this

theorem exists_forall_ne_zero_of_tendsto (F : ℍ → ℂ) {L : ℂ} (hL : L ≠ 0)
    (h : Tendsto F atImInfty (𝓝 L)) :
    ∃ A : ℝ, ∀ τ : ℍ, A ≤ τ.im → F τ ≠ 0 := by
  have hev : ∀ᶠ τ in atImInfty, F τ ≠ 0 := h.eventually_ne hL
  obtain ⟨A, hA⟩ := (atImInfty_mem _).1 hev
  exact ⟨A, fun τ hτ => hA τ hτ⟩

theorem exists_meromorphicOrderAt_ne_top (F : ℍ → ℂ)
    {L : ℂ} (hL : L ≠ 0) (h : Tendsto F atImInfty (𝓝 L)) :
    ∃ τ₀ : ℍ, meromorphicOrderAt (fun z : ℂ => F (ofComplex z)) (τ₀ : ℂ) ≠ ⊤ := by
  obtain ⟨A, hA⟩ := exists_forall_ne_zero_of_tendsto F hL h

  set y : ℝ := max A 0 + 1 with hy
  have hypos : 0 < y := by rw [hy]; positivity
  have hyA : A < y := by rw [hy]; exact lt_of_le_of_lt (le_max_left _ _) (lt_add_one _)
  let τ₀ : ℍ := ⟨Complex.I * y, by simpa using hypos⟩
  have him : (τ₀ : ℂ).im = y := by
    change (Complex.I * y).im = y
    simp
  refine ⟨τ₀, ?_⟩
  intro htop
  rw [meromorphicOrderAt_eq_top_iff] at htop

  have hnhds : ∀ᶠ z in 𝓝[≠] (τ₀ : ℂ), A < z.im ∧ 0 < z.im := by
    apply eventually_nhdsWithin_of_eventually_nhds
    have hc : ContinuousAt Complex.im (τ₀ : ℂ) := Complex.continuous_im.continuousAt
    have h1 : ∀ᶠ z in 𝓝 (τ₀ : ℂ), A < z.im :=
      hc.eventually (lt_mem_nhds (by rw [him]; exact hyA))
    have h2 : ∀ᶠ z in 𝓝 (τ₀ : ℂ), 0 < z.im :=
      hc.eventually (lt_mem_nhds (by rw [him]; exact hypos))
    exact h1.and h2
  obtain ⟨z, hz0, hzA, hzim⟩ := (htop.and hnhds).exists
  refine hA ⟨z, hzim⟩ ?_ ?_
  · change A ≤ z.im
    exact hzA.le
  · simpa [ofComplex_apply_of_im_pos hzim] using hz0

theorem meromorphicOrderAt_ne_top (F : ℍ → ℂ)
    (hF : ∀ τ : ℍ, MeromorphicAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ))
    {L : ℂ} (hL : L ≠ 0) (h : Tendsto F atImInfty (𝓝 L)) (τ : ℍ) :
    meromorphicOrderAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ) ≠ ⊤ := by
  obtain ⟨τ₀, hτ₀⟩ := exists_meromorphicOrderAt_ne_top F hL h
  exact (meromorphicOn_of_forall F hF).meromorphicOrderAt_ne_top_of_isPreconnected
    isPreconnected_UHP (coe_mem_UHP τ₀) (coe_mem_UHP τ) hτ₀

end ModularCurve.OrderFiniteProof

end

open UpperHalfPlane
open scoped MatrixGroups Topology

open ModularCurve.OrderFiniteProof in
theorem solution
    (F : ℍ → ℂ)
    (hF : ∀ τ : ℍ, MeromorphicAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ))
    (hcusp : ∀ σ : SL(2, ℤ), ∃ L : ℂ, L ≠ 0 ∧
      Filter.Tendsto (fun τ : ℍ => F (σ • τ)) atImInfty (𝓝 L)) :
    ∀ τ : ℍ, ∃ n : ℤ,
      meromorphicOrderAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ) = (n : WithTop ℤ) := by
  intro τ
  obtain ⟨L, hL, hT⟩ := hcusp 1
  simp only [one_smul] at hT
  exact ⟨_, (WithTop.coe_untop _ (meromorphicOrderAt_ne_top F hF hL hT τ)).symm⟩

end S_ModularCurve_exists_meromorphicOrderAt_eq_coe_of_tendsto_atImInfty
end P2MW

-- merged from Theorems/Thm_ModularCurve_exists_meromorphicOrderAt_eq_coe_of_tendsto_atImInfty.lean
section
open UpperHalfPlane
open scoped MatrixGroups Topology

theorem ModularCurve.exists_meromorphicOrderAt_eq_coe_of_tendsto_atImInfty
    (F : ℍ → ℂ)
    (hF : ∀ τ : ℍ, MeromorphicAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ))
    (hcusp : ∀ σ : SL(2, ℤ), ∃ L : ℂ, L ≠ 0 ∧
      Filter.Tendsto (fun τ : ℍ => F (σ • τ)) atImInfty (𝓝 L)) :
    ∀ τ : ℍ, ∃ n : ℤ,
      meromorphicOrderAt (fun z : ℂ => F (ofComplex z)) (τ : ℂ) = (n : WithTop ℤ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_meromorphicOrderAt_eq_coe_of_tendsto_atImInfty.solution

end
