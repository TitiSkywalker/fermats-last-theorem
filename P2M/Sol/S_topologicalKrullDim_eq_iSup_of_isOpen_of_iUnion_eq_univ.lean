import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_topologicalKrullDim_eq_iSup_of_isOpen_of_iUnion_eq_univ

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

open TopologicalSpace in

theorem solution
    {T : Type} [TopologicalSpace T] {ι : Type} (W : ι → Set T) (hW : ∀ i, IsOpen (W i))
    (hcov : ⋃ i, W i = Set.univ) :
    topologicalKrullDim T = ⨆ i, topologicalKrullDim ↥(W i) := by
  classical
  apply le_antisymm
  ·
    show Order.krullDim (IrreducibleCloseds T) ≤ ⨆ i, Order.krullDim (IrreducibleCloseds ↥(W i))
    rw [Order.krullDim]
    refine iSup_le (fun p => ?_)
    obtain ⟨x, hx⟩ := (p 0).isIrreducible'.nonempty
    obtain ⟨i, hi⟩ : ∃ i, x ∈ W i := by
      have : x ∈ ⋃ i, W i := by rw [hcov]; trivial
      simpa only [Set.mem_iUnion] using this
    have hmono : Monotone p := p.monotone
    have hxj : ∀ j : Fin (p.length + 1), x ∈ (p j : Set T) := fun j => hmono (Fin.zero_le j) hx
    have hne : ∀ j : Fin (p.length + 1), (((p j : Set T)) ∩ W i).Nonempty := fun j => ⟨x, hxj j, hi⟩
    have key : ∀ k : Fin (p.length + 1), (p k : Set T) = closure ((p k : Set T) ∩ W i) := by
      intro k
      apply le_antisymm
      · exact subset_closure_inter_of_isPreirreducible_of_isOpen (p k).isIrreducible'.isPreirreducible (hW i) (hne k)
      · exact (p k).isClosed'.closure_subset_iff.2 Set.inter_subset_left
    let r : Fin (p.length + 1) → IrreducibleCloseds ↥(W i) := fun j =>
      { carrier := Subtype.val ⁻¹' (p j : Set T)
        isIrreducible' := ⟨⟨⟨x, hi⟩, hxj j⟩,
          ((p j).isIrreducible'.isPreirreducible).preimage (hW i).isOpenEmbedding_subtypeVal⟩
        isClosed' := (p j).isClosed'.preimage continuous_subtype_val }
    have hr_carrier : ∀ j, ((r j : Set ↥(W i))) = Subtype.val ⁻¹' (p j : Set T) := fun j => rfl
    have hstep : ∀ j : Fin p.length, r (Fin.castSucc j) < r j.succ := by
      intro j
      have hlt : p (Fin.castSucc j) < p j.succ := p.step j
      refine lt_of_le_of_ne ?_ ?_
      · intro y hy
        show (y : T) ∈ (p j.succ : Set T)
        exact (le_of_lt hlt) hy
      · intro heq
        apply ne_of_lt hlt
        have h1 : (Subtype.val : ↥(W i) → T) ⁻¹' (p (Fin.castSucc j) : Set T) = Subtype.val ⁻¹' (p j.succ : Set T) := by
          rw [← hr_carrier, ← hr_carrier, heq]
        have hsets : (p (Fin.castSucc j) : Set T) ∩ W i = (p j.succ : Set T) ∩ W i := by
          have := congrArg (fun A : Set ↥(W i) => (Subtype.val '' A)) h1
          simpa only [Subtype.image_preimage_coe, Set.inter_comm] using this
        apply IrreducibleCloseds.ext
        rw [key (Fin.castSucc j), key j.succ, hsets]
    let q : LTSeries (IrreducibleCloseds ↥(W i)) := { length := p.length, toFun := r, step := hstep }
    calc ((p.length : ℕ) : WithBot ℕ∞) = q.length := rfl
      _ ≤ Order.krullDim (IrreducibleCloseds ↥(W i)) := Order.LTSeries.length_le_krullDim q
      _ ≤ ⨆ i, Order.krullDim (IrreducibleCloseds ↥(W i)) := le_iSup (fun i => Order.krullDim (IrreducibleCloseds ↥(W i))) i
  · exact iSup_le (fun i => topologicalKrullDim_subspace_le T (W i))

end S_topologicalKrullDim_eq_iSup_of_isOpen_of_iUnion_eq_univ
end P2MW

-- merged from Theorems/Thm_topologicalKrullDim_eq_iSup_of_isOpen_of_iUnion_eq_univ.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem topologicalKrullDim_eq_iSup_of_isOpen_of_iUnion_eq_univ
    {T : Type} [TopologicalSpace T] {ι : Type} (W : ι → Set T) (hW : ∀ i, IsOpen (W i))
    (hcov : ⋃ i, W i = Set.univ) :
    topologicalKrullDim T = ⨆ i, topologicalKrullDim ↥(W i) := by p2m_exact_reverting @_root_.P2MW.S_topologicalKrullDim_eq_iSup_of_isOpen_of_iUnion_eq_univ.solution

end
