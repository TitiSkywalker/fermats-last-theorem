import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_contDiff_comp_abs_of_contDiffOn_halfSpace_of_iteratedFDerivWithin_eq_zero

set_option autoImplicit false

open Set

theorem solution
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (D : E × ℝ → F) (hD : ContDiffOn ℝ (⊤ : ℕ∞) D {p : E × ℝ | 0 ≤ p.2})
    (hflat : ∀ (n : ℕ) (e : E), iteratedFDerivWithin ℝ n D {p : E × ℝ | 0 ≤ p.2} (e, 0) = 0) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => D (p.1, |p.2|)) := by

  set H : Set (E × ℝ) := {p : E × ℝ | 0 ≤ p.2} with hH
  set H' : Set (E × ℝ) := {p : E × ℝ | p.2 ≤ 0} with hH'
  have hHc : IsClosed H := isClosed_le continuous_const continuous_snd
  have hH'c : IsClosed H' := isClosed_le continuous_snd continuous_const
  have hHu : UniqueDiffOn ℝ H := by
    refine uniqueDiffOn_convex ?_ ⟨((0 : E), (1 : ℝ)), ?_⟩
    · intro a ha b hb s t hs ht hst
      show (0 : ℝ) ≤ (s • a + t • b).2
      simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      exact add_nonneg (mul_nonneg hs ha) (mul_nonneg ht hb)
    · rw [mem_interior_iff_mem_nhds]
      have ho : IsOpen {p : E × ℝ | 0 < p.2} := isOpen_lt continuous_const continuous_snd
      exact Filter.mem_of_superset (ho.mem_nhds (by show (0 : ℝ) < 1; norm_num))
        fun p hp => show (0 : ℝ) ≤ p.2 from le_of_lt hp
  have hH'u : UniqueDiffOn ℝ H' := by
    refine uniqueDiffOn_convex ?_ ⟨((0 : E), (-1 : ℝ)), ?_⟩
    · intro a ha b hb s t hs ht hst
      show (s • a + t • b).2 ≤ 0
      simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      have h1 : s * a.2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hs ha
      have h2 : t * b.2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ht hb
      linarith
    · rw [mem_interior_iff_mem_nhds]
      have ho : IsOpen {p : E × ℝ | p.2 < 0} := isOpen_lt continuous_snd continuous_const
      exact Filter.mem_of_superset (ho.mem_nhds (by show (-1 : ℝ) < 0; norm_num))
        fun p hp => show p.2 ≤ 0 from le_of_lt hp
  let r : (E × ℝ) ≃L[ℝ] (E × ℝ) := (ContinuousLinearEquiv.refl ℝ E).prodCongr (ContinuousLinearEquiv.neg ℝ)
  have hr : ∀ p : E × ℝ, r p = (p.1, -p.2) := fun p => rfl
  have hrH : r ⁻¹' H = H' := by
    ext p
    simp only [mem_preimage, hr, hH, hH', mem_setOf_eq, neg_nonneg]

  set D' : E × ℝ → F := D ∘ r with hD'def
  have hD' : ContDiffOn ℝ (⊤ : ℕ∞) D' H' := by
    refine hD.comp r.contDiff.contDiffOn fun p hp => ?_
    show (0 : ℝ) ≤ (r p).2
    rw [hr]
    exact neg_nonneg.mpr hp

  set P : E × ℝ → FormalMultilinearSeries ℝ (E × ℝ) F := ftaylorSeriesWithin ℝ D H with hPdef
  set P' : E × ℝ → FormalMultilinearSeries ℝ (E × ℝ) F := ftaylorSeriesWithin ℝ D' H' with hP'def
  have hP : HasFTaylorSeriesUpToOn (⊤ : ℕ∞) D P H := hD.ftaylorSeriesWithin hHu
  have hP' : HasFTaylorSeriesUpToOn (⊤ : ℕ∞) D' P' H' := hD'.ftaylorSeriesWithin hH'u

  have hP0 : ∀ (x : E × ℝ), x.2 = 0 → ∀ m, P x m = 0 := by
    intro x hx m
    show iteratedFDerivWithin ℝ m D H x = 0
    have : x = (x.1, 0) := by ext <;> simp [hx]
    rw [this]
    exact hflat m x.1
  have hP'0 : ∀ (x : E × ℝ), x.2 = 0 → ∀ m, P' x m = 0 := by
    intro x hx m
    show iteratedFDerivWithin ℝ m (D ∘ r) H' x = 0
    have hx' : r x ∈ H := by show (0 : ℝ) ≤ (r x).2; rw [hr]; simp [hx]
    rw [← hrH, r.iteratedFDerivWithin_comp_right D hHu hx' m]
    have : iteratedFDerivWithin ℝ m D H (r x) = 0 := by
      have : r x = (x.1, 0) := by rw [hr]; ext <;> simp [hx]
      rw [this]
      exact hflat m x.1
    rw [this]
    ext v
    simp

  let Q : E × ℝ → FormalMultilinearSeries ℝ (E × ℝ) F := fun x => if 0 ≤ x.2 then P x else P' x
  have hQH : ∀ x ∈ H, Q x = P x := fun x hx => if_pos hx
  have hQH' : ∀ x ∈ H', Q x = P' x := by
    intro x hx
    by_cases h0 : x.2 = 0
    · have : Q x = P x := if_pos (le_of_eq h0.symm)
      rw [this]
      ext m : 1
      rw [hP0 x h0 m, hP'0 x h0 m]
    · exact if_neg (fun h => h0 (le_antisymm hx h))
  have hG : HasFTaylorSeriesUpToOn (⊤ : ℕ∞) (fun p : E × ℝ => D (p.1, |p.2|)) Q univ := by
    refine ⟨?_, ?_, ?_⟩
    · intro x _
      by_cases hx : 0 ≤ x.2
      · rw [hQH x hx, hP.zero_eq x hx, abs_of_nonneg hx]
      · have hx' : x ∈ H' := le_of_lt (not_le.mp hx)
        rw [hQH' x hx', hP'.zero_eq x hx']
        show D (r x) = D (x.1, |x.2|)
        rw [hr, abs_of_neg (not_le.mp hx)]
    · intro m hm x _
      have h1 : ∀ x ∈ H, HasFDerivWithinAt (fun y => Q y m) (Q x (m + 1)).curryLeft H x := by
        intro x hx
        have h := hP.fderivWithin m hm x hx
        rw [hQH x hx]
        exact h.congr (fun y hy => by show Q y m = P y m; rw [hQH y hy]) (by show Q x m = P x m; rw [hQH x hx])
      have h2 : ∀ x ∈ H', HasFDerivWithinAt (fun y => Q y m) (Q x (m + 1)).curryLeft H' x := by
        intro x hx
        have h := hP'.fderivWithin m hm x hx
        rw [hQH' x hx]
        exact h.congr (fun y hy => by show Q y m = P' y m; rw [hQH' y hy]) (by show Q x m = P' x m; rw [hQH' x hx])
      rcases lt_trichotomy x.2 0 with hlt | heq | hgt
      · have hx : x ∈ H' := le_of_lt hlt
        have hn : H' ∈ nhds x :=
          Filter.mem_of_superset ((isOpen_lt continuous_snd continuous_const).mem_nhds
            (show x ∈ {p : E × ℝ | p.2 < 0} from hlt)) fun p hp => show p.2 ≤ 0 from le_of_lt hp
        exact ((h2 x hx).hasFDerivAt hn).hasFDerivWithinAt
      · have hu : H ∪ H' = univ := by
          ext p; simp only [mem_union, hH, hH', mem_setOf_eq, mem_univ, iff_true]; exact le_total _ _
        rw [← hu]
        exact (h1 x (le_of_eq heq.symm)).union (h2 x (le_of_eq heq))
      · have hx : x ∈ H := le_of_lt hgt
        have hn : H ∈ nhds x :=
          Filter.mem_of_superset ((isOpen_lt continuous_const continuous_snd).mem_nhds
            (show x ∈ {p : E × ℝ | 0 < p.2} from hgt)) fun p hp => show (0 : ℝ) ≤ p.2 from le_of_lt hp
        exact ((h1 x hx).hasFDerivAt hn).hasFDerivWithinAt
    · intro m hm
      have hu : H ∪ H' = univ := by
        ext p; simp only [mem_union, hH, hH', mem_setOf_eq, mem_univ, iff_true]; exact le_total _ _
      rw [← hu]
      refine ContinuousOn.union_of_isClosed ?_ ?_ hHc hH'c
      · exact (hP.cont m hm).congr (fun y hy => by show Q y m = P y m; rw [hQH y hy])
      · exact (hP'.cont m hm).congr (fun y hy => by show Q y m = P' y m; rw [hQH' y hy])
  exact contDiffOn_univ.mp hG.contDiffOn

end S_MeasureTheory_contDiff_comp_abs_of_contDiffOn_halfSpace_of_iteratedFDerivWithin_eq_zero
end P2MW

-- merged from Theorems/Thm_MeasureTheory_contDiff_comp_abs_of_contDiffOn_halfSpace_of_iteratedFDerivWithin_eq_zero.lean
section
set_option autoImplicit false

theorem MeasureTheory.contDiff_comp_abs_of_contDiffOn_halfSpace_of_iteratedFDerivWithin_eq_zero
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (D : E × ℝ → F) (hD : ContDiffOn ℝ (⊤ : ℕ∞) D {p : E × ℝ | 0 ≤ p.2})
    (hflat : ∀ (n : ℕ) (e : E), iteratedFDerivWithin ℝ n D {p : E × ℝ | 0 ≤ p.2} (e, 0) = 0) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => D (p.1, |p.2|)) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_contDiff_comp_abs_of_contDiffOn_halfSpace_of_iteratedFDerivWithin_eq_zero.solution

end
