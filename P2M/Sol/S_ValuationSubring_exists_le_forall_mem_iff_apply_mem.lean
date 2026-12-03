import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_le_forall_mem_iff_apply_mem

namespace ValuationSubring
p2m_export "ValuationSubring" "neg_mem ext mem_nonunits_iff_or zero_mem nonunits mem_or_inv_mem' mul_mem one_mem mem_or_inv_mem add_mem valuation"
namespace W9OComposite
p2m_open "ValuationSubring"

variable {F : Type*} [Field F] (O : ValuationSubring F)
variable {Kbar : Type*} [Field Kbar] (res : O →+* Kbar)
variable (hker : IsLocalRing.maximalIdeal O ≤ RingHom.ker res)

include hker in

theorem exists_inv_mem (x : F) (hx : x ∈ O) (h0 : res ⟨x, hx⟩ ≠ 0) :
    ∃ hx' : x⁻¹ ∈ O, res ⟨x⁻¹, hx'⟩ = (res ⟨x, hx⟩)⁻¹ := by
  have hu : IsUnit (⟨x, hx⟩ : O) := by
    by_contra h
    exact h0 (hker ((IsLocalRing.mem_maximalIdeal _).mpr h))
  obtain ⟨u, hu⟩ := hu
  have hx0 : x ≠ 0 := by
    rintro rfl
    apply h0
    have : (⟨(0 : F), hx⟩ : O) = 0 := rfl
    rw [this, map_zero]
  have hinv : ((u⁻¹ : Oˣ) : O) = (x⁻¹ : F) := by
    have h1 : ((u⁻¹ : Oˣ) : O) * (u : O) = 1 := u.inv_mul
    have h2 : (((u⁻¹ : Oˣ) : O) : F) * x = 1 := by
      have := congrArg (fun y : O => (y : F)) h1
      simpa [hu] using this
    exact eq_inv_of_mul_eq_one_left h2
  refine ⟨hinv ▸ ((u⁻¹ : Oˣ) : O).2, ?_⟩
  have h3 : (⟨x⁻¹, hinv ▸ ((u⁻¹ : Oˣ) : O).2⟩ : O) = ((u⁻¹ : Oˣ) : O) := Subtype.ext hinv.symm
  rw [h3, map_units_inv, hu]

include hker in
theorem apply_eq_zero_of_not_isUnit (x : O) (hx : ¬IsUnit x) : res x = 0 :=
  hker ((IsLocalRing.mem_maximalIdeal _).mpr hx)

def composite (W : ValuationSubring Kbar) : ValuationSubring F where
  carrier := {x | ∃ hx : x ∈ O, res ⟨x, hx⟩ ∈ W}
  mul_mem' := by
    rintro a b ⟨ha, haW⟩ ⟨hb, hbW⟩
    refine ⟨MulMemClass.mul_mem ha hb, ?_⟩
    have : (⟨a * b, MulMemClass.mul_mem ha hb⟩ : O) = ⟨a, ha⟩ * ⟨b, hb⟩ := rfl
    rw [this, map_mul]
    exact MulMemClass.mul_mem haW hbW
  one_mem' := ⟨O.one_mem, by
    have : (⟨(1 : F), O.one_mem⟩ : O) = 1 := rfl
    rw [this, map_one]; exact W.one_mem⟩
  add_mem' := by
    rintro a b ⟨ha, haW⟩ ⟨hb, hbW⟩
    refine ⟨AddMemClass.add_mem ha hb, ?_⟩
    have : (⟨a + b, AddMemClass.add_mem ha hb⟩ : O) = ⟨a, ha⟩ + ⟨b, hb⟩ := rfl
    rw [this, map_add]
    exact AddMemClass.add_mem haW hbW
  zero_mem' := ⟨O.zero_mem, by
    have : (⟨(0 : F), O.zero_mem⟩ : O) = 0 := rfl
    rw [this, map_zero]; exact W.zero_mem⟩
  neg_mem' := by
    rintro a ⟨ha, haW⟩
    refine ⟨NegMemClass.neg_mem ha, ?_⟩
    have : (⟨-a, NegMemClass.neg_mem ha⟩ : O) = -⟨a, ha⟩ := rfl
    rw [this, map_neg]
    exact NegMemClass.neg_mem haW
  mem_or_inv_mem' := by
    intro x
    by_cases hx : x ∈ O
    · by_cases hW : res ⟨x, hx⟩ ∈ W
      · exact Or.inl ⟨hx, hW⟩
      · right
        have h0 : res ⟨x, hx⟩ ≠ 0 := by
          rintro h; exact hW (h ▸ W.zero_mem)
        obtain ⟨hx', hres⟩ := exists_inv_mem O res hker x hx h0
        refine ⟨hx', ?_⟩
        rw [hres]
        rcases W.mem_or_inv_mem (res ⟨x, hx⟩) with h | h
        · exact (hW h).elim
        · exact h
    · right
      have hx' : x⁻¹ ∈ O := (O.mem_or_inv_mem x).resolve_left hx
      refine ⟨hx', ?_⟩
      have hnu : ¬IsUnit (⟨x⁻¹, hx'⟩ : O) := by
        intro hu
        have h0 : res ⟨x⁻¹, hx'⟩ ≠ 0 := (hu.map res).ne_zero
        obtain ⟨hx'', -⟩ := exists_inv_mem O res hker x⁻¹ hx' h0
        exact hx (by simpa using hx'')
      rw [apply_eq_zero_of_not_isUnit O res hker _ hnu]
      exact W.zero_mem

variable (W : ValuationSubring Kbar)

theorem mem_composite_iff {x : F} :
    x ∈ composite O res hker W ↔ ∃ hx : x ∈ O, res ⟨x, hx⟩ ∈ W := Iff.rfl

theorem composite_le : composite O res hker W ≤ O := by
  rintro x ⟨hx, -⟩; exact hx

theorem coe_mem_composite_iff (x : O) : (x : F) ∈ composite O res hker W ↔ res x ∈ W := by
  rw [mem_composite_iff]
  exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨x.2, h⟩⟩

theorem coe_mem_nonunits_composite_iff (x : O) :
    (x : F) ∈ (composite O res hker W).nonunits ↔ res x ∈ W.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff_or, ValuationSubring.mem_nonunits_iff_or]
  constructor
  · rintro (h | h)
    · left
      have : x = 0 := Subtype.ext h
      rw [this, map_zero]
    ·
      by_cases h0 : res x = 0
      · exact Or.inl h0
      · right
        intro hW
        obtain ⟨hx', hres⟩ := exists_inv_mem O res hker (x : F) x.2 (by simpa using h0)
        apply h
        rw [mem_composite_iff]
        refine ⟨hx', ?_⟩
        rw [hres]
        simpa using hW
  · rintro (h | h)
    ·
      by_cases hx0 : (x : F) = 0
      · exact Or.inl hx0
      · right
        intro hmem
        have hxO : (x : F)⁻¹ ∈ O := composite_le O res hker W hmem

        have hu : IsUnit x := by
          refine isUnit_iff_exists_inv.mpr ⟨⟨(x : F)⁻¹, hxO⟩, ?_⟩
          apply Subtype.ext
          simp [hx0]
        exact ((hu.map res).ne_zero h).elim
    · right
      intro hmem
      apply h
      have hxO : (x : F)⁻¹ ∈ O := composite_le O res hker W hmem
      have hx0 : (x : F) ≠ 0 := by
        rintro e
        apply h
        have : x = 0 := Subtype.ext e
        rw [this, map_zero, inv_zero]; exact W.zero_mem
      have h0 : res x ≠ 0 := by
        have hu : IsUnit x := by
          refine isUnit_iff_exists_inv.mpr ⟨⟨(x : F)⁻¹, hxO⟩, ?_⟩
          apply Subtype.ext
          simp [hx0]
        exact (hu.map res).ne_zero
      obtain ⟨hx', hres⟩ := exists_inv_mem O res hker (x : F) x.2 (by simpa using h0)
      have := (coe_mem_composite_iff O res hker W ⟨(x : F)⁻¹, hx'⟩).mp hmem
      rw [hres] at this
      simpa using this

end ValuationSubring.W9OComposite

open ValuationSubring.W9OComposite in
theorem solution
    {F : Type*} [Field F] (O : ValuationSubring F)
    {Kbar : Type*} [Field Kbar] (res : O →+* Kbar)
    (hker : IsLocalRing.maximalIdeal O ≤ RingHom.ker res)
    (W : ValuationSubring Kbar) :
    ∃ O' : ValuationSubring F, O' ≤ O ∧
      (∀ x : O, (x : F) ∈ O' ↔ res x ∈ W) ∧
      (∀ x : O, (x : F) ∈ O'.nonunits ↔ res x ∈ W.nonunits) :=
  ⟨composite O res hker W, composite_le O res hker W, coe_mem_composite_iff O res hker W,
    coe_mem_nonunits_composite_iff O res hker W⟩

end S_ValuationSubring_exists_le_forall_mem_iff_apply_mem
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_le_forall_mem_iff_apply_mem.lean
section
theorem ValuationSubring.exists_le_forall_mem_iff_apply_mem
    {F : Type*} [Field F] (O : ValuationSubring F)
    {Kbar : Type*} [Field Kbar] (res : O →+* Kbar)
    (hker : IsLocalRing.maximalIdeal O ≤ RingHom.ker res)
    (W : ValuationSubring Kbar) :
    ∃ O' : ValuationSubring F, O' ≤ O ∧
      (∀ x : O, (x : F) ∈ O' ↔ res x ∈ W) ∧
      (∀ x : O, (x : F) ∈ O'.nonunits ↔ res x ∈ W.nonunits) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_le_forall_mem_iff_apply_mem.solution

end
