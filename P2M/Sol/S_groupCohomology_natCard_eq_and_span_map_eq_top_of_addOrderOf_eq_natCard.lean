import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_natCard_eq_and_span_map_eq_top_of_addOrderOf_eq_natCard
set_option autoImplicit false
open CategoryTheory

theorem solution
    {G : Type} [Group G] [Finite G]
    (X : Rep ℤ G) (u : groupCohomology X 2) (hu : addOrderOf u = Nat.card G)
    (h5 : ∀ (S : Subgroup G) [Fintype S], Finite (groupCohomology (Rep.res S.subtype X) 2) ∧
      Nat.card (groupCohomology (Rep.res S.subtype X) 2) ≤ Fintype.card S)
    (cor : ∀ S : Subgroup G, groupCohomology (Rep.res S.subtype X) 2 →ₗ[ℤ] groupCohomology X 2)
    (hcor : ∀ (S : Subgroup G) (x : groupCohomology X 2),
      cor S ((groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom x) = S.index • x) :
    (∀ (S : Subgroup G) [Fintype S], Nat.card (groupCohomology (Rep.res S.subtype X) 2) = Fintype.card S) ∧
    (∀ S : Subgroup G, Submodule.span ℤ
      {(groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom u} = ⊤) := by
  classical
  set res : ∀ S : Subgroup G, groupCohomology X 2 → groupCohomology (Rep.res S.subtype X) 2 :=
    fun S x => (groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom x with hres
  have key : ∀ (S : Subgroup G) [Fintype S], addOrderOf (res S u) = Fintype.card S ∧
      Nat.card (groupCohomology (Rep.res S.subtype X) 2) = Fintype.card S := by
    intro S _
    haveI := (h5 S).1
    have hS0 : 0 < Fintype.card S := Fintype.card_pos
    have hidx : Fintype.card S * S.index = Nat.card G := by
      have := S.card_mul_index
      rwa [Nat.card_eq_fintype_card] at this
    have hi0 : S.index ≠ 0 := by
      intro h0; rw [h0, mul_zero] at hidx; exact (Nat.card_pos (α := G)).ne' hidx.symm
    have hord_nsmul : addOrderOf (S.index • u) = Fintype.card S := by
      rw [addOrderOf_nsmul' u hi0, hu, ← hidx, Nat.gcd_eq_right (dvd_mul_left S.index (Fintype.card S)),
        Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hi0)]
    have hdvd : Fintype.card S ∣ addOrderOf (res S u) := by
      rw [← hord_nsmul, ← hcor S u]
      exact addOrderOf_map_dvd (cor S).toAddMonoidHom (res S u)
    letI : Fintype (groupCohomology (Rep.res S.subtype X) 2) := Fintype.ofFinite _
    have hle' : addOrderOf (res S u) ≤ Fintype.card S := by
      calc addOrderOf (res S u) ≤ Fintype.card (groupCohomology (Rep.res S.subtype X) 2) := addOrderOf_le_card_univ
        _ = Nat.card (groupCohomology (Rep.res S.subtype X) 2) := (Nat.card_eq_fintype_card).symm
        _ ≤ Fintype.card S := (h5 S).2
    have hpos : 0 < addOrderOf (res S u) := addOrderOf_pos (res S u)
    have hordeq : addOrderOf (res S u) = Fintype.card S :=
      le_antisymm hle' (Nat.le_of_dvd hpos hdvd)
    refine ⟨hordeq, le_antisymm ((h5 S).2) ?_⟩
    calc Fintype.card S = addOrderOf (res S u) := hordeq.symm
      _ ≤ Fintype.card (groupCohomology (Rep.res S.subtype X) 2) := addOrderOf_le_card_univ
      _ = Nat.card (groupCohomology (Rep.res S.subtype X) 2) := (Nat.card_eq_fintype_card).symm
  refine ⟨fun S _ => (key S).2, fun S => ?_⟩
  letI : Fintype S := Fintype.ofFinite S
  haveI := (h5 S).1
  obtain ⟨hord, hcard⟩ := key S
  have hzm : AddSubgroup.zmultiples (res S u) = ⊤ := by
    apply AddSubgroup.eq_top_of_card_eq
    rw [Nat.card_zmultiples, hord, hcard]
  rw [eq_top_iff]
  intro x _
  have hx : x ∈ AddSubgroup.zmultiples (res S u) := by rw [hzm]; trivial
  obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp hx
  refine Submodule.mem_span_singleton.mpr ⟨n, ?_⟩
  rw [← hn, ← Int.cast_smul_eq_zsmul ℤ n (res S u), Int.cast_id]

end S_groupCohomology_natCard_eq_and_span_map_eq_top_of_addOrderOf_eq_natCard
end P2MW

-- merged from Theorems/Thm_groupCohomology_natCard_eq_and_span_map_eq_top_of_addOrderOf_eq_natCard.lean
section
set_option autoImplicit false
open CategoryTheory

theorem groupCohomology.natCard_eq_and_span_map_eq_top_of_addOrderOf_eq_natCard
    {G : Type} [Group G] [Finite G]
    (X : Rep ℤ G) (u : groupCohomology X 2) (hu : addOrderOf u = Nat.card G)
    (h5 : ∀ (S : Subgroup G) [Fintype S], Finite (groupCohomology (Rep.res S.subtype X) 2) ∧
      Nat.card (groupCohomology (Rep.res S.subtype X) 2) ≤ Fintype.card S)
    (cor : ∀ S : Subgroup G, groupCohomology (Rep.res S.subtype X) 2 →ₗ[ℤ] groupCohomology X 2)
    (hcor : ∀ (S : Subgroup G) (x : groupCohomology X 2),
      cor S ((groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom x) = S.index • x) :
    (∀ (S : Subgroup G) [Fintype S], Nat.card (groupCohomology (Rep.res S.subtype X) 2) = Fintype.card S) ∧
    (∀ S : Subgroup G, Submodule.span ℤ
      {(groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom u} = ⊤) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_natCard_eq_and_span_map_eq_top_of_addOrderOf_eq_natCard.solution

end
