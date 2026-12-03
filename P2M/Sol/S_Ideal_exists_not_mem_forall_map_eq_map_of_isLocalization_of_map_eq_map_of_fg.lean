import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_exists_not_mem_forall_map_eq_map_of_isLocalization_of_map_eq_map_of_fg

set_option autoImplicit false

namespace ClosedSpread

theorem exists_not_mem_mul_le_of_map_le {S B Bp : Type} [CommRing S] [CommRing B] [CommRing Bp]
    (φ : S →+* B) (𝔭 : Ideal S) [𝔭.IsPrime] (J₁ J₂ : Ideal B) (h₁ : J₁.FG)
    [Algebra B Bp] [IsLocalization (𝔭.primeCompl.map φ.toMonoidHom) Bp]
    (h : J₁.map (algebraMap B Bp) ≤ J₂.map (algebraMap B Bp)) :
    ∃ s : S, s ∉ 𝔭 ∧ ∀ x ∈ J₁, φ s * x ∈ J₂ := by
  classical
  obtain ⟨gens, hgens⟩ := h₁

  have key : ∀ x ∈ J₁, ∃ s : S, s ∉ 𝔭 ∧ φ s * x ∈ J₂ := by
    intro x hx
    have hx' : algebraMap B Bp x ∈ J₂.map (algebraMap B Bp) := h (Ideal.mem_map_of_mem _ hx)
    obtain ⟨⟨a, t⟩, hat⟩ := (IsLocalization.mem_map_algebraMap_iff (𝔭.primeCompl.map φ.toMonoidHom) Bp).mp hx'

    have hat' : algebraMap B Bp (x * (t : B)) = algebraMap B Bp (a : B) := by
      rw [map_mul]; exact hat
    obtain ⟨c, hc⟩ := (IsLocalization.eq_iff_exists (𝔭.primeCompl.map φ.toMonoidHom) Bp).mp hat'

    obtain ⟨sc, hsc, hscq⟩ := Submonoid.mem_map.mp c.2
    obtain ⟨st, hst, hstq⟩ := Submonoid.mem_map.mp t.2
    refine ⟨sc * st, ?_, ?_⟩
    · intro hmem
      rcases (Ideal.IsPrime.mem_or_mem ‹𝔭.IsPrime› hmem) with h' | h'
      · exact hsc h'
      · exact hst h'
    · have : φ (sc * st) * x = (c : B) * (x * (t : B)) := by
        rw [map_mul, show φ sc = (c : B) from hscq, show φ st = ((t : _) : B) from hstq]; ring
      rw [this, hc]
      exact J₂.mul_mem_left _ a.2
  choose sf hsf using key
  refine ⟨∏ x ∈ gens.attach, sf x.1 (hgens ▸ Ideal.subset_span x.2), ?_, ?_⟩
  · refine Finset.prod_induction _ (fun y : S => y ∉ 𝔭) ?_ ?_ ?_
    · intro a b ha hb hab
      rcases (Ideal.IsPrime.mem_or_mem ‹𝔭.IsPrime› hab) with h' | h'
      · exact ha h'
      · exact hb h'
    · exact (Ideal.ne_top_iff_one 𝔭).mp (Ideal.IsPrime.ne_top ‹_›)
    · intro x _
      exact (hsf x.1 _).1
  · intro x hx
    rw [← hgens] at hx
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
    · intro y hy
      obtain ⟨rest, hrest⟩ : ∃ rest : S, (∏ x ∈ gens.attach, sf x.1 (hgens ▸ Ideal.subset_span x.2)) =
          sf y (hgens ▸ Ideal.subset_span hy) * rest := by
        refine ⟨∏ x ∈ (gens.attach.erase ⟨y, hy⟩), sf x.1 (hgens ▸ Ideal.subset_span x.2), ?_⟩
        rw [← Finset.mul_prod_erase _ _ (Finset.mem_attach _ ⟨y, hy⟩)]
      rw [hrest, map_mul, mul_comm (φ _) (φ rest), mul_assoc]
      exact J₂.mul_mem_left _ (hsf y _).2
    · simp
    · intro y z _ _ hy hz
      rw [mul_add]; exact J₂.add_mem hy hz
    · intro r y _ hy
      rw [smul_eq_mul, mul_left_comm]
      exact J₂.mul_mem_left _ hy

theorem exists_not_mem_map_eq_map {S B Bp : Type} [CommRing S] [CommRing B] [CommRing Bp]
    (φ : S →+* B) (𝔭 : Ideal S) [𝔭.IsPrime] (J₁ J₂ : Ideal B) (h₁ : J₁.FG) (h₂ : J₂.FG)
    [Algebra B Bp] [IsLocalization (𝔭.primeCompl.map φ.toMonoidHom) Bp]
    (h : J₁.map (algebraMap B Bp) = J₂.map (algebraMap B Bp)) :
    ∃ g : S, g ∉ 𝔭 ∧ ∀ (Bg : Type) [CommRing Bg] [Algebra B Bg]
      [IsLocalization (Submonoid.powers (φ g)) Bg],
      J₁.map (algebraMap B Bg) = J₂.map (algebraMap B Bg) := by
  obtain ⟨s₁, hs₁, H₁⟩ := exists_not_mem_mul_le_of_map_le φ 𝔭 J₁ J₂ h₁ h.le
  obtain ⟨s₂, hs₂, H₂⟩ := exists_not_mem_mul_le_of_map_le φ 𝔭 J₂ J₁ h₂ h.ge
  refine ⟨s₁ * s₂, ?_, ?_⟩
  · intro hmem
    rcases (Ideal.IsPrime.mem_or_mem ‹𝔭.IsPrime› hmem) with h' | h'
    · exact hs₁ h'
    · exact hs₂ h'
  intro Bg _ _ _
  have hunit : IsUnit (algebraMap B Bg (φ (s₁ * s₂))) :=
    IsLocalization.map_units Bg (⟨φ (s₁ * s₂), Submonoid.mem_powers _⟩ : Submonoid.powers (φ (s₁ * s₂)))
  have hu₁ : IsUnit (algebraMap B Bg (φ s₁)) := by
    rw [map_mul, map_mul] at hunit; exact isUnit_of_mul_isUnit_left hunit
  have hu₂ : IsUnit (algebraMap B Bg (φ s₂)) := by
    rw [map_mul, map_mul] at hunit; exact isUnit_of_mul_isUnit_right hunit
  apply le_antisymm
  · rw [Ideal.map_le_iff_le_comap]
    intro x hx
    rw [Ideal.mem_comap]
    have : algebraMap B Bg x = hu₁.unit⁻¹ * algebraMap B Bg (φ s₁ * x) := by
      rw [map_mul, ← mul_assoc, IsUnit.val_inv_mul, one_mul]
    rw [this]
    exact Ideal.mul_mem_left _ _ (Ideal.mem_map_of_mem _ (H₁ x hx))
  · rw [Ideal.map_le_iff_le_comap]
    intro x hx
    rw [Ideal.mem_comap]
    have : algebraMap B Bg x = hu₂.unit⁻¹ * algebraMap B Bg (φ s₂ * x) := by
      rw [map_mul, ← mul_assoc, IsUnit.val_inv_mul, one_mul]
    rw [this]
    exact Ideal.mul_mem_left _ _ (Ideal.mem_map_of_mem _ (H₂ x hx))

end ClosedSpread

theorem solution
    {S B : Type} [CommRing S] [CommRing B] (φ : S →+* B) (𝔭 : Ideal S) [𝔭.IsPrime]
    (Bₚ : Type) [CommRing Bₚ] [Algebra B Bₚ] [IsLocalization (𝔭.primeCompl.map φ.toMonoidHom) Bₚ]
    (J₁ J₂ : Ideal B) (h₁ : J₁.FG) (h₂ : J₂.FG)
    (h : J₁.map (algebraMap B Bₚ) = J₂.map (algebraMap B Bₚ)) :
    ∃ g : S, g ∉ 𝔭 ∧
      ∀ (B' : Type) [CommRing B'] [Algebra B B'] [IsLocalization.Away (φ g) B'],
        J₁.map (algebraMap B B') = J₂.map (algebraMap B B') := by
  exact ClosedSpread.exists_not_mem_map_eq_map φ 𝔭 J₁ J₂ h₁ h₂ (Bp := Bₚ) h

end S_Ideal_exists_not_mem_forall_map_eq_map_of_isLocalization_of_map_eq_map_of_fg
end P2MW

-- merged from Theorems/Thm_Ideal_exists_not_mem_forall_map_eq_map_of_isLocalization_of_map_eq_map_of_fg.lean
section
set_option autoImplicit false

theorem Ideal.exists_not_mem_forall_map_eq_map_of_isLocalization_of_map_eq_map_of_fg
    {S B : Type} [CommRing S] [CommRing B] (φ : S →+* B) (𝔭 : Ideal S) [𝔭.IsPrime]
    (Bₚ : Type) [CommRing Bₚ] [Algebra B Bₚ] [IsLocalization (𝔭.primeCompl.map φ.toMonoidHom) Bₚ]
    (J₁ J₂ : Ideal B) (h₁ : J₁.FG) (h₂ : J₂.FG)
    (h : J₁.map (algebraMap B Bₚ) = J₂.map (algebraMap B Bₚ)) :
    ∃ g : S, g ∉ 𝔭 ∧
      ∀ (B' : Type) [CommRing B'] [Algebra B B'] [IsLocalization.Away (φ g) B'],
        J₁.map (algebraMap B B') = J₂.map (algebraMap B B') := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_not_mem_forall_map_eq_map_of_isLocalization_of_map_eq_map_of_fg.solution

end
