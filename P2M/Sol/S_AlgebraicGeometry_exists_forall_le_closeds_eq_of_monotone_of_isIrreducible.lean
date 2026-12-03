import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_forall_le_closeds_eq_of_monotone_of_isIrreducible

set_option autoImplicit false

universe u v

open CategoryTheory AlgebraicGeometry Topology

theorem solution
    {X : Scheme.{u}} [IsLocallyNoetherian X] (x : X) {ι : Type v} [Preorder ι] [Nonempty ι]
    (Z : ι → TopologicalSpace.Closeds X) (hZ : ∀ i, IsIrreducible (Z i : Set X)) (hx : ∀ i, x ∈ Z i)
    (hmono : Monotone Z) :
    ∃ i₀ : ι, ∀ i : ι, i₀ ≤ i → Z i = Z i₀ := by
  classical

  have hgen : ∀ i, IsGenericPoint (hZ i).genericPoint (Z i : Set X) :=
    fun i => (hZ i).isGenericPoint_genericPoint (Z i).isClosed
  have hsp : ∀ i, (hZ i).genericPoint ⤳ x := fun i => by
    rw [specializes_iff_mem_closure, (hgen i).def]; exact hx i

  have hmem : ∀ i, (hZ i).genericPoint ∈ Set.range (X.fromSpecStalk x) := fun i => by
    rw [Scheme.range_fromSpecStalk]; exact hsp i
  choose q hq using hmem
  let p : ι → PrimeSpectrum (X.presheaf.stalk x) := fun i => q i

  have hanti : ∀ i i', i ≤ i' → p i' ≤ p i := fun i i' h => by
    rw [PrimeSpectrum.le_iff_specializes]
    have hs : q i' ⤳ q i := by
      rw [← (X.fromSpecStalk x).isEmbedding.isInducing.specializes_iff, hq, hq, specializes_iff_mem_closure, (hgen i').def]
      have hmemi : (hZ i).genericPoint ∈ (Z i : Set X) := by
        have hcl : (hZ i).genericPoint ∈ closure ({(hZ i).genericPoint} : Set X) := subset_closure (Set.mem_singleton _)
        rwa [(hgen i).def] at hcl
      exact hmono h hmemi
    exact hs

  have hfin : ∀ i, Order.height (p i) < ⊤ := fun i => by
    have h1 : (Order.height (p i) : WithBot ℕ∞) ≤ Order.krullDim (PrimeSpectrum (X.presheaf.stalk x)) :=
      Order.height_le_krullDim (p i)
    have h2 : Order.krullDim (PrimeSpectrum (X.presheaf.stalk x)) < ⊤ := ringKrullDim_lt_top
    have h3 := lt_of_le_of_lt h1 h2
    rw [← WithBot.coe_top, WithBot.coe_lt_coe] at h3
    exact h3

  refine ⟨Function.argmin (fun i => Order.height (p i)), fun i hi => ?_⟩
  have hle : p i ≤ p (Function.argmin fun i => Order.height (p i)) := hanti _ _ hi
  have heq : p i = p (Function.argmin fun i => Order.height (p i)) := by
    by_contra hne
    exact Function.not_lt_argmin (fun i => Order.height (p i)) i (Order.height_strictMono (lt_of_le_of_ne hle hne) (hfin i))
  have hζ : (hZ i).genericPoint = (hZ (Function.argmin fun i => Order.height (p i))).genericPoint := by
    rw [← hq i, ← hq (Function.argmin fun i => Order.height (p i))]
    exact congrArg (X.fromSpecStalk x) heq
  apply TopologicalSpace.Closeds.ext
  rw [← (hgen i).def, ← (hgen (Function.argmin fun i => Order.height (p i))).def, hζ]

end S_AlgebraicGeometry_exists_forall_le_closeds_eq_of_monotone_of_isIrreducible
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_forall_le_closeds_eq_of_monotone_of_isIrreducible.lean
section
universe u v

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_forall_le_closeds_eq_of_monotone_of_isIrreducible
    {X : Scheme.{u}} [IsLocallyNoetherian X] (x : X) {ι : Type v} [Preorder ι] [Nonempty ι]
    (Z : ι → TopologicalSpace.Closeds X) (hZ : ∀ i, IsIrreducible (Z i : Set X)) (hx : ∀ i, x ∈ Z i)
    (hmono : Monotone Z) :
    ∃ i₀ : ι, ∀ i : ι, i₀ ≤ i → Z i = Z i₀ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_forall_le_closeds_eq_of_monotone_of_isIrreducible.solution

end
