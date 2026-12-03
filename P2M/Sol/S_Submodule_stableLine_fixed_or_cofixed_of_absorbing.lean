import Mathlib.Algebra.Field.ZMod
import Mathlib.FieldTheory.Finiteness
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_Submodule_stableLine_fixed_or_cofixed_of_absorbing

theorem solution {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] (hV : Nat.card V = p ^ 2) {G : Type*} [SMul G V] (S : Set G) (N : Submodule (ZMod p) V) (hN : ∀ g ∈ S, ∀ x ∈ N, g • x ∈ N) (hbot : N ≠ ⊥) (htop : N ≠ ⊤) (M : Submodule (ZMod p) V) (hM : M ≠ ⊤) (habs : ∀ g ∈ S, ∀ y : V, g • y - y ∈ M) : (∀ g ∈ S, ∀ x ∈ N, g • x = x) ∨ (∀ g ∈ S, ∀ y : V, g • y - y ∈ N) := by
  classical
  have hp : p.Prime := Fact.out

  haveI : Finite V := Nat.finite_of_card_ne_zero (by rw [hV]; exact pow_ne_zero _ hp.ne_zero)
  haveI : Module.Finite (ZMod p) V := Module.Finite.of_finite
  have hfr : Module.finrank (ZMod p) V = 2 := by
    have h := Module.natCard_eq_pow_finrank (K := ZMod p) (V := V)
    rw [Nat.card_zmod, hV] at h
    exact (Nat.pow_right_injective hp.two_le h).symm

  have hN1 : Module.finrank (ZMod p) N = 1 := by
    have hlt : Module.finrank (ZMod p) N < Module.finrank (ZMod p) V :=
      Submodule.finrank_lt htop
    have hne : Module.finrank (ZMod p) N ≠ 0 := by
      rwa [Ne, Submodule.finrank_eq_zero]
    omega
  by_cases hle : N ≤ M
  ·
    right
    have hMlt : Module.finrank (ZMod p) M < Module.finrank (ZMod p) V :=
      Submodule.finrank_lt hM
    have hMN : N = M := Submodule.eq_of_le_of_finrank_le hle (by omega)
    intro g hg y
    rw [hMN]
    exact habs g hg y
  ·
    left
    have hinf : N ⊓ M = ⊥ := by
      by_contra hne
      have hne' : Module.finrank (ZMod p) ↥(N ⊓ M) ≠ 0 := by
        rwa [Ne, Submodule.finrank_eq_zero]
      have heq : N ⊓ M = N :=
        Submodule.eq_of_le_of_finrank_le inf_le_left (by omega)
      exact hle (heq ▸ inf_le_right)
    intro g hg x hx
    have hmem : g • x - x ∈ N ⊓ M := ⟨N.sub_mem (hN g hg x hx) hx, habs g hg x⟩
    rw [hinf, Submodule.mem_bot] at hmem
    exact sub_eq_zero.mp hmem

end S_Submodule_stableLine_fixed_or_cofixed_of_absorbing
end P2MW

-- merged from Theorems/Thm_Submodule_stableLine_fixed_or_cofixed_of_absorbing.lean
section
theorem Submodule.stableLine_fixed_or_cofixed_of_absorbing {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] (hV : Nat.card V = p ^ 2) {G : Type*} [SMul G V] (S : Set G) (N : Submodule (ZMod p) V) (hN : ∀ g ∈ S, ∀ x ∈ N, g • x ∈ N) (hbot : N ≠ ⊥) (htop : N ≠ ⊤) (M : Submodule (ZMod p) V) (hM : M ≠ ⊤) (habs : ∀ g ∈ S, ∀ y : V, g • y - y ∈ M) : (∀ g ∈ S, ∀ x ∈ N, g • x = x) ∨ (∀ g ∈ S, ∀ y : V, g • y - y ∈ N) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_stableLine_fixed_or_cofixed_of_absorbing.solution

end
