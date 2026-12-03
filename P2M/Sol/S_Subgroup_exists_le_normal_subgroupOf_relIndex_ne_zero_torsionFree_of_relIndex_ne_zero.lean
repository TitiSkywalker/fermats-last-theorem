import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_exists_le_normal_subgroupOf_relIndex_ne_zero_torsionFree_of_relIndex_ne_zero

set_option autoImplicit false

theorem solution
    {G : Type} [Group G] (H K N₀ : Subgroup G) (hHK : H ≤ K) (hHidx : H.relIndex K ≠ 0)
    (hN₀ : N₀ ≤ H) (hN₀idx : N₀.relIndex H ≠ 0) (htf : ∀ g ∈ N₀, IsOfFinOrder g → g = 1) :
    ∃ N : Subgroup G, N ≤ N₀ ∧ (N.subgroupOf K).Normal ∧ N.relIndex H ≠ 0 ∧ ∀ g ∈ N, IsOfFinOrder g → g = 1 := by
  classical

  let N₀' : Subgroup K := N₀.subgroupOf K
  have hN₀K : N₀.relIndex K ≠ 0 := by
    rw [← Subgroup.relIndex_mul_relIndex N₀ H K hN₀ hHK]
    exact mul_ne_zero hN₀idx hHidx
  haveI : N₀'.FiniteIndex := ⟨hN₀K⟩
  let C : Subgroup K := N₀'.normalCore
  haveI hCfin : C.FiniteIndex := inferInstance
  let N : Subgroup G := C.map K.subtype
  have hNK : N.subgroupOf K = C := Subgroup.comap_map_eq_self_of_injective K.subtype_injective C
  have hNle : N ≤ N₀ := by
    intro g hg
    obtain ⟨k, hk, rfl⟩ := hg
    exact Subgroup.normalCore_le N₀' hk
  have hNleK : N ≤ K := fun g hg => by obtain ⟨k, -, rfl⟩ := hg; exact k.2
  refine ⟨N, hNle, ?_, ?_, fun g hg hfin => htf g (hNle hg) hfin⟩
  · rw [hNK]; infer_instance
  · have h1 : N.relIndex K ≠ 0 := by
      show (N.subgroupOf K).index ≠ 0
      rw [hNK]; exact hCfin.index_ne_zero
    rw [← Subgroup.relIndex_mul_relIndex N H K (hNle.trans hN₀) hHK] at h1
    exact left_ne_zero_of_mul h1

end S_Subgroup_exists_le_normal_subgroupOf_relIndex_ne_zero_torsionFree_of_relIndex_ne_zero
end P2MW

-- merged from Theorems/Thm_Subgroup_exists_le_normal_subgroupOf_relIndex_ne_zero_torsionFree_of_relIndex_ne_zero.lean
section
set_option autoImplicit false

theorem Subgroup.exists_le_normal_subgroupOf_relIndex_ne_zero_torsionFree_of_relIndex_ne_zero
    {G : Type} [Group G] (H K N₀ : Subgroup G) (hHK : H ≤ K) (hHidx : H.relIndex K ≠ 0)
    (hN₀ : N₀ ≤ H) (hN₀idx : N₀.relIndex H ≠ 0) (htf : ∀ g ∈ N₀, IsOfFinOrder g → g = 1) :
    ∃ N : Subgroup G, N ≤ N₀ ∧ (N.subgroupOf K).Normal ∧ N.relIndex H ≠ 0 ∧ ∀ g ∈ N, IsOfFinOrder g → g = 1 := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_exists_le_normal_subgroupOf_relIndex_ne_zero_torsionFree_of_relIndex_ne_zero.solution

end
