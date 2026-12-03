import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ContDiff_exists_forall_norm_iteratedDeriv_slice_le_of_isCompact

set_option autoImplicit false

namespace Ws31
namespace SmoothFamily

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

noncomputable def dU (G : E × ℝ → F) : ℕ → (E × ℝ → F)
  | 0 => G
  | n + 1 => fun p => fderiv ℝ (dU G n) p (0, 1)

theorem contDiff_dU (G : E × ℝ → F) (hG : ContDiff ℝ (⊤ : ℕ∞) G) : ∀ n, ContDiff ℝ (⊤ : ℕ∞) (dU G n) := by
  intro n
  induction n with
  | zero => exact hG
  | succ n ih =>
    show ContDiff ℝ (⊤ : ℕ∞) (fun p => fderiv ℝ (dU G n) p (0, 1))
    have h1 : ContDiff ℝ (⊤ : ℕ∞) (fderiv ℝ (dU G n)) := ih.fderiv_right (by simp)
    exact h1.clm_apply contDiff_const

theorem iteratedDeriv_slice (G : E × ℝ → F) (hG : ContDiff ℝ (⊤ : ℕ∞) G) :
    ∀ (n : ℕ) (a : E) (u : ℝ), iteratedDeriv n (fun u => G (a, u)) u = dU G n (a, u) := by
  intro n
  induction n with
  | zero => intro a u; rfl
  | succ n ih =>
    intro a u
    rw [iteratedDeriv_succ]
    have hfun : iteratedDeriv n (fun u => G (a, u)) = fun u => dU G n (a, u) := funext (ih a)
    rw [hfun]
    show deriv (fun u => dU G n (a, u)) u = fderiv ℝ (dU G n) (a, u) (0, 1)
    have hd : DifferentiableAt ℝ (dU G n) (a, u) :=
      ((contDiff_dU G hG n).differentiable (by simp)).differentiableAt
    have hγ : HasDerivAt (fun u : ℝ => ((a, u) : E × ℝ)) ((0 : E), (1 : ℝ)) u :=
      (hasDerivAt_const u a).prodMk (hasDerivAt_id u)
    exact (hd.hasFDerivAt.comp_hasDerivAt u hγ).deriv

theorem main {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Ψ : E → ℝ → F) (hΨ : ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => Ψ p.1 p.2))
    (S : Set E) (hS : IsCompact S) (R : ℝ) (N : ℕ) :
    (∀ a : E, ContDiff ℝ N (Ψ a)) ∧
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a ∈ S, ∀ u ∈ Set.Icc (-R) R, ∀ n ≤ N, ‖iteratedDeriv n (Ψ a) u‖ ≤ C := by
  set G : E × ℝ → F := fun p => Ψ p.1 p.2 with hGdef
  have hslice : ∀ a : E, ContDiff ℝ (⊤ : ℕ∞) (Ψ a) := fun a => by
    have : Ψ a = G ∘ fun u : ℝ => ((a, u) : E × ℝ) := rfl
    rw [this]
    exact hΨ.comp (contDiff_const.prodMk contDiff_id)
  refine ⟨fun a => (hslice a).of_le (by exact_mod_cast le_top), ?_⟩

  have hK : IsCompact (S ×ˢ Set.Icc (-R) R) := hS.prod isCompact_Icc
  have hb : ∀ n : ℕ, ∃ Cn : ℝ, ∀ p ∈ S ×ˢ Set.Icc (-R) R, ‖dU G n p‖ ≤ Cn := fun n =>
    hK.exists_bound_of_continuousOn ((contDiff_dU G hΨ n).continuous.continuousOn)
  choose Cn hCn using hb
  refine ⟨∑ n ∈ Finset.range (N + 1), |Cn n|, Finset.sum_nonneg fun n _ => abs_nonneg _, ?_⟩
  intro a ha u hu n hn
  have hmem : ((a, u) : E × ℝ) ∈ S ×ˢ Set.Icc (-R) R := ⟨ha, hu⟩
  have h1 : ‖iteratedDeriv n (Ψ a) u‖ ≤ |Cn n| := by
    rw [show Ψ a = fun u => G (a, u) from rfl, iteratedDeriv_slice G hΨ n a u]
    exact (hCn n _ hmem).trans (le_abs_self _)
  refine h1.trans ?_
  exact Finset.single_le_sum (f := fun n => |Cn n|) (fun n _ => abs_nonneg _)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))

end Ws31.SmoothFamily

theorem solution
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Ψ : E → ℝ → F) (hΨ : ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => Ψ p.1 p.2))
    (S : Set E) (hS : IsCompact S) (R : ℝ) (N : ℕ) :
    (∀ a : E, ContDiff ℝ N (Ψ a)) ∧
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a ∈ S, ∀ u ∈ Set.Icc (-R) R, ∀ n ≤ N, ‖iteratedDeriv n (Ψ a) u‖ ≤ C :=
  Ws31.SmoothFamily.main Ψ hΨ S hS R N

end S_ContDiff_exists_forall_norm_iteratedDeriv_slice_le_of_isCompact
end P2MW

-- merged from Theorems/Thm_ContDiff_exists_forall_norm_iteratedDeriv_slice_le_of_isCompact.lean
section
set_option autoImplicit false

theorem ContDiff.exists_forall_norm_iteratedDeriv_slice_le_of_isCompact
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Ψ : E → ℝ → F) (hΨ : ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => Ψ p.1 p.2))
    (S : Set E) (hS : IsCompact S) (R : ℝ) (N : ℕ) :
    (∀ a : E, ContDiff ℝ N (Ψ a)) ∧
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a ∈ S, ∀ u ∈ Set.Icc (-R) R, ∀ n ≤ N, ‖iteratedDeriv n (Ψ a) u‖ ≤ C := by p2m_exact_reverting @_root_.P2MW.S_ContDiff_exists_forall_norm_iteratedDeriv_slice_le_of_isCompact.solution

end
