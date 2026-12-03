import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_opens_nonempty_subset_image_of_apply_genericPoint_eq

set_option autoImplicit false
open CategoryTheory AlgebraicGeometry Topology

universe u

namespace C1Sol

open Topology

theorem exists_open_of_isConstructible_of_genericPoint_mem {Y : Type u} [TopologicalSpace Y] [QuasiSober Y] [IrreducibleSpace Y]
    {s : Set Y} (hs : IsConstructible s) (hξ : genericPoint Y ∈ s) :
    ∃ V : Set Y, IsOpen V ∧ V.Nonempty ∧ V ⊆ s := by
  have hgen : ∀ W : Set Y, IsOpen W → W.Nonempty → genericPoint Y ∈ W := fun W hW hne =>
    ((genericPoint_spec Y).mem_open_set_iff hW).mpr (by simpa using hne)
  revert hξ
  induction s, hs using BooleanSubalgebra.closure_sdiff_sup_induction with
  | isSublattice =>
    exact ⟨fun s hs t ht ↦ ⟨hs.1.union ht.1, hs.2.union ht.2⟩,
      fun s hs t ht ↦ ⟨hs.1.inter ht.1, hs.2.inter_isOpen ht.2 ht.1⟩⟩
  | bot_mem => exact ⟨isOpen_empty, .empty⟩
  | top_mem => exact ⟨isOpen_univ, .univ⟩
  | sdiff U hU V hV =>
    intro hξ
    have hV0 : V = ∅ := by
      by_contra hne
      exact hξ.2 (hgen V hV.1 (Set.nonempty_iff_ne_empty.mpr hne))
    refine ⟨U, hU.1, ⟨_, hξ.1⟩, ?_⟩
    rw [hV0, Set.diff_empty]
  | sup s _ t _ hs' ht' =>
    rintro (h | h)
    · obtain ⟨V, hV, hne, hsub⟩ := hs' h
      exact ⟨V, hV, hne, hsub.trans Set.subset_union_left⟩
    · obtain ⟨V, hV, hne, hsub⟩ := ht' h
      exact ⟨V, hV, hne, hsub.trans Set.subset_union_right⟩

end C1Sol

theorem solution
    {X Y : Scheme.{u}} (f : X ⟶ Y) [LocallyOfFinitePresentation f] [QuasiCompact f]
    [CompactSpace ↥Y] [QuasiSeparatedSpace ↥Y] [IrreducibleSpace ↥X] [IrreducibleSpace ↥Y]
    (hdom : f.base (genericPoint ↥X) = genericPoint ↥Y)
    (U : X.Opens) (hU : (U : Set ↥X).Nonempty) :
    ∃ V : Y.Opens, (V : Set ↥Y).Nonempty ∧ (V : Set ↥Y) ⊆ f.base '' (U : Set ↥X) := by
  classical
  obtain ⟨x, hx⟩ := hU

  obtain ⟨_, ⟨U'', hU'aff, rfl⟩, hxU', hU'U⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open hx U.isOpen
  let U' : X.Opens := U''
  haveI : IsAffine U' := hU'aff
  change x ∈ (U' : Set ↥X) at hxU'
  change (U' : Set ↥X) ⊆ U at hU'U

  have hT : IsConstructible ((U'.ι ≫ f).base '' Set.univ) :=
    (U'.ι ≫ f).isConstructible_image (IsCompact.isConstructible isCompact_univ isOpen_univ)

  have hξX : genericPoint ↥X ∈ (U' : Set ↥X) :=
    ((genericPoint_spec ↥X).mem_open_set_iff U'.isOpen).mpr (by simpa using ⟨x, hxU'⟩)
  have hξ : genericPoint ↥Y ∈ (U'.ι ≫ f).base '' Set.univ := by
    refine ⟨⟨genericPoint ↥X, hξX⟩, Set.mem_univ _, ?_⟩
    rw [← hdom]
    rfl
  obtain ⟨V, hV, hne, hsub⟩ := C1Sol.exists_open_of_isConstructible_of_genericPoint_mem hT hξ
  refine ⟨⟨V, hV⟩, hne, hsub.trans ?_⟩
  rintro y ⟨z, -, rfl⟩
  exact ⟨z.1, hU'U z.2, rfl⟩

end S_AlgebraicGeometry_exists_opens_nonempty_subset_image_of_apply_genericPoint_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_opens_nonempty_subset_image_of_apply_genericPoint_eq.lean
section
set_option autoImplicit false
open CategoryTheory AlgebraicGeometry Topology

universe u

theorem AlgebraicGeometry.exists_opens_nonempty_subset_image_of_apply_genericPoint_eq
    {X Y : Scheme.{u}} (f : X ⟶ Y) [LocallyOfFinitePresentation f] [QuasiCompact f]
    [CompactSpace ↥Y] [QuasiSeparatedSpace ↥Y] [IrreducibleSpace ↥X] [IrreducibleSpace ↥Y]
    (hdom : f.base (genericPoint ↥X) = genericPoint ↥Y)
    (U : X.Opens) (hU : (U : Set ↥X).Nonempty) :
    ∃ V : Y.Opens, (V : Set ↥Y).Nonempty ∧ (V : Set ↥Y) ⊆ f.base '' (U : Set ↥X) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_opens_nonempty_subset_image_of_apply_genericPoint_eq.solution

end
