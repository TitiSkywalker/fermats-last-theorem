import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_unit_pow_of_torsor_grading_nsmul

set_option autoImplicit false

set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

theorem solution
    {Λ : Type} [AddCommGroup Λ]
    {R T : Type} [CommRing R] [CommRing T] [Algebra R T]
    (hinj : Function.Injective (algebraMap R T))
    (L : Λ → Submodule R T)
    (hL0 : L 0 = Submodule.span R {(1 : T)})
    (hcyc : ∀ j, ∃ t : T, L j = Submodule.span R {t})
    (hmul : ∀ i j, ∀ x ∈ L i, ∀ y ∈ L j, x * y ∈ L (i + j))
    (htorsor : ∀ i j, L (i + j) ≤ Submodule.span R {z | ∃ x ∈ L i, ∃ y ∈ L j, z = x * y})
    (g : Λ) (Q : ℕ) (hgQ : Q • g = 0) :
    ∃ (t : T) (u : R), IsUnit u ∧ L g = Submodule.span R {t} ∧
      t ^ Q = algebraMap R T u ∧
      ∀ j : ℕ, L (j • g) = Submodule.span R {t ^ j} := by
  obtain ⟨t, ht⟩ := hcyc g
  have key : ∀ j : ℕ, L (j • g) = Submodule.span R {t ^ j} := by
    intro j
    induction j with
    | zero => rw [zero_nsmul, pow_zero]; exact hL0
    | succ j ih =>
      rw [succ_nsmul, pow_succ]
      apply le_antisymm
      · refine (htorsor _ _).trans (Submodule.span_le.mpr ?_)
        rintro z ⟨x, hx, y, hy, rfl⟩
        rw [ih, Submodule.mem_span_singleton] at hx
        rw [ht, Submodule.mem_span_singleton] at hy
        obtain ⟨a, rfl⟩ := hx
        obtain ⟨b, rfl⟩ := hy
        rw [SetLike.mem_coe, Submodule.mem_span_singleton]
        refine ⟨a * b, ?_⟩
        rw [Algebra.smul_def, Algebra.smul_def, Algebra.smul_def, map_mul]
        ring
      · rw [Submodule.span_le, Set.singleton_subset_iff]
        have h1 : t ^ j ∈ L (j • g) := by
          rw [ih]; exact Submodule.mem_span_singleton_self _
        have h2 : t ∈ L g := by rw [ht]; exact Submodule.mem_span_singleton_self _
        exact hmul _ _ _ h1 _ h2
  have hLq : Submodule.span R {(1 : T)} = Submodule.span R {t ^ Q} := by
    rw [← hL0, ← hgQ, key Q]
  have htq : t ^ Q ∈ Submodule.span R {(1 : T)} := by
    rw [hLq]; exact Submodule.mem_span_singleton_self _
  have h1m : (1 : T) ∈ Submodule.span R {t ^ Q} := by
    rw [← hLq]; exact Submodule.mem_span_singleton_self _
  rw [Submodule.mem_span_singleton] at htq h1m
  obtain ⟨u, hu⟩ := htq
  obtain ⟨c, hc⟩ := h1m
  refine ⟨t, u, ?_, ht, ?_, key⟩
  · have hcu : algebraMap R T (c * u) = algebraMap R T 1 := by
      rw [map_one, map_mul]
      calc algebraMap R T c * algebraMap R T u
          = c • (u • (1 : T)) := by rw [Algebra.smul_def, Algebra.smul_def]; ring
        _ = c • (t ^ Q) := by rw [hu]
        _ = 1 := hc
    have hcu1 : c * u = 1 := hinj hcu
    exact ⟨⟨u, c, by rw [mul_comm]; exact hcu1, hcu1⟩, rfl⟩
  · rw [← hu, Algebra.smul_def, mul_one]

end S_HopfAlgebra_exists_unit_pow_of_torsor_grading_nsmul
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_unit_pow_of_torsor_grading_nsmul.lean
section
set_option autoImplicit false

theorem HopfAlgebra.exists_unit_pow_of_torsor_grading_nsmul
    {Λ : Type} [AddCommGroup Λ]
    {R T : Type} [CommRing R] [CommRing T] [Algebra R T]
    (hinj : Function.Injective (algebraMap R T))
    (L : Λ → Submodule R T)
    (hL0 : L 0 = Submodule.span R {(1 : T)})
    (hcyc : ∀ j, ∃ t : T, L j = Submodule.span R {t})
    (hmul : ∀ i j, ∀ x ∈ L i, ∀ y ∈ L j, x * y ∈ L (i + j))
    (htorsor : ∀ i j, L (i + j) ≤ Submodule.span R {z | ∃ x ∈ L i, ∃ y ∈ L j, z = x * y})
    (g : Λ) (Q : ℕ) (hgQ : Q • g = 0) :
    ∃ (t : T) (u : R), IsUnit u ∧ L g = Submodule.span R {t} ∧
      t ^ Q = algebraMap R T u ∧
      ∀ j : ℕ, L (j • g) = Submodule.span R {t ^ j} := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_unit_pow_of_torsor_grading_nsmul.solution

end
