import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IndexNSmul
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddCommGroup_moduleFinite_and_free_of_fg_saturation_of_ker_le_nsmul

set_option autoImplicit false

namespace P2mEndFG

open Module

variable {R : Type*} [AddCommGroup R]

def Saturated (S : AddSubgroup R) : Prop := ∀ (k : ℤ) (x : R), k ≠ 0 → k • x ∈ S → x ∈ S

theorem saturated_of_iff {M M' : AddSubgroup R}
    (h : ∀ x : R, x ∈ M' ↔ ∃ k : ℤ, k ≠ 0 ∧ k • x ∈ M) : M ≤ M' ∧ Saturated M' := by
  refine ⟨fun x hx => (h x).2 ⟨1, one_ne_zero, by simpa using hx⟩, ?_⟩
  intro k x hk hkx
  obtain ⟨k', hk', hk'x⟩ := (h _).1 hkx
  exact (h x).2 ⟨k' * k, mul_ne_zero hk' hk, by simpa [mul_smul] using hk'x⟩

section Bound

variable [IsAddTorsionFree R]
variable {G : Type*} [AddCommGroup G] [Finite G] (ρ : R →+ G) (n : ℕ)
  (hρ : ∀ x : R, ρ x = 0 → ∃ y : R, x = n • y)

include hρ in

theorem pow_finrank_le_card (S : AddSubgroup R) (hS : Saturated S) (hfg : S.FG) (hn : n ≠ 0) :
    n ^ finrank ℤ S ≤ Nat.card G := by
  haveI : Module.Finite ℤ S :=
    Module.Finite.iff_addGroup_fg.mpr ((AddGroup.fg_iff_addSubgroup_fg S).mpr hfg)
  haveI : IsAddTorsionFree S := inferInstance
  haveI : Module.Free ℤ S := Module.free_of_finite_type_torsion_free'

  set ρ' : S →+ G := ρ.comp S.subtype with hρ'

  have hker : ρ'.ker ≤ (nsmulAddMonoidHom (α := S) n).range := by
    intro x hx
    rw [AddMonoidHom.mem_ker] at hx
    obtain ⟨y, hy⟩ := hρ (x : R) hx
    have hyS : y ∈ S := by
      refine hS n y (by exact_mod_cast hn) ?_
      rw [natCast_zsmul, ← hy]
      exact x.2
    refine ⟨⟨y, hyS⟩, ?_⟩
    apply Subtype.ext
    simp [hy]
  have h1 : (nsmulAddMonoidHom (α := S) n).range.index = n ^ finrank ℤ S :=
    AddSubgroup.index_range_nsmul S n
  have h2 : (nsmulAddMonoidHom (α := S) n).range.index ∣ ρ'.ker.index :=
    AddSubgroup.index_dvd_of_le hker
  have h3 : ρ'.ker.index = Nat.card ρ'.range := AddSubgroup.index_ker ρ'
  have h4 : Nat.card ρ'.range ≤ Nat.card G :=
    Nat.card_le_card_of_injective _ Subtype.val_injective
  have h5 : Nat.card ρ'.range ≠ 0 := Nat.card_ne_zero.mpr ⟨⟨0, zero_mem _⟩, inferInstance⟩
  calc n ^ finrank ℤ S = (nsmulAddMonoidHom (α := S) n).range.index := h1.symm
    _ ≤ ρ'.ker.index := Nat.le_of_dvd (by rw [h3]; exact Nat.pos_of_ne_zero h5) h2
    _ = Nat.card ρ'.range := h3
    _ ≤ Nat.card G := h4

end Bound

theorem linearIndependent_cod {ι : Type*} (S : AddSubgroup R) (v : ι → R)
    (hv : LinearIndependent ℤ v) (hmem : ∀ i, v i ∈ S) :
    LinearIndependent ℤ (fun i => (⟨v i, hmem i⟩ : S)) := by
  refine LinearIndependent.of_comp S.subtype.toIntLinearMap ?_
  exact hv

theorem main [IsAddTorsionFree R]
    (hsat : ∀ M : AddSubgroup R, M.FG →
      ∃ M' : AddSubgroup R, M'.FG ∧ ∀ x : R, x ∈ M' ↔ ∃ k : ℤ, k ≠ 0 ∧ k • x ∈ M)
    {G : Type*} [AddCommGroup G] [Finite G] (ρ : R →+ G) (n : ℕ) (hn : 1 < n)
    (hρ : ∀ x : R, ρ x = 0 → ∃ y : R, x = n • y) :
    Module.Finite ℤ R ∧ Module.Free ℤ R := by
  classical
  have hn0 : n ≠ 0 := by omega

  have hbound : ∀ s : Finset R, LinearIndependent ℤ ((↑) : s → R) → s.card < Nat.card G := by
    intro s hs
    obtain ⟨M', hM'fg, hM'⟩ := hsat (Submodule.span ℤ (s : Set R)).toAddSubgroup
      (by
        rw [← Submodule.fg_iff_addSubgroup_fg]
        exact Submodule.fg_span s.finite_toSet)
    obtain ⟨hle, hsatM'⟩ := saturated_of_iff hM'
    have hmem : ∀ i : s, (i : R) ∈ M' := fun i =>
      hle (Submodule.subset_span (by exact_mod_cast i.2))
    haveI : Module.Finite ℤ M' :=
      Module.Finite.iff_addGroup_fg.mpr ((AddGroup.fg_iff_addSubgroup_fg M').mpr hM'fg)
    have hli : LinearIndependent ℤ (fun i : s => (⟨(i : R), hmem i⟩ : M')) :=
      linearIndependent_cod M' _ hs hmem
    have hcard : s.card ≤ finrank ℤ M' := by
      simpa using hli.fintype_card_le_finrank
    have hpow : n ^ finrank ℤ M' ≤ Nat.card G := pow_finrank_le_card ρ n hρ M' hsatM' hM'fg hn0
    calc s.card < n ^ s.card := Nat.lt_pow_self hn
      _ ≤ n ^ finrank ℤ M' := Nat.pow_le_pow_right (by omega) hcard
      _ ≤ Nat.card G := hpow

  obtain ⟨I, hIli, hImax⟩ := exists_maximal_linearIndepOn ℤ (id : R → R)
  have hIfin : I.Finite := by
    by_contra hinf
    obtain ⟨t, htI, htcard⟩ := Set.Infinite.exists_subset_card_eq hinf (Nat.card G)
    have hli : LinearIndependent ℤ ((↑) : t → R) := by
      have := hIli.mono htI
      exact this.linearIndependent
    exact absurd (htcard ▸ hbound t hli) (lt_irrefl _)

  set M : AddSubgroup R := (Submodule.span ℤ I).toAddSubgroup with hMdef
  have hMfg : M.FG := by
    rw [hMdef, ← Submodule.fg_iff_addSubgroup_fg]
    exact Submodule.fg_span hIfin
  obtain ⟨M', hM'fg, hM'⟩ := hsat M hMfg
  obtain ⟨hle, hsatM'⟩ := saturated_of_iff hM'
  have htop : M' = ⊤ := by
    rw [eq_top_iff]
    intro x _
    by_cases hx : x ∈ I
    · exact hle (Submodule.subset_span hx)
    · obtain ⟨a, ha, hax⟩ := hImax x hx
      refine hsatM' a x ha (hle ?_)
      simpa [hMdef] using hax
  have hfgtop : (⊤ : AddSubgroup R).FG := htop ▸ hM'fg
  haveI hfin : Module.Finite ℤ R :=
    Module.Finite.iff_addGroup_fg.mpr ((AddGroup.fg_def).mpr hfgtop)
  exact ⟨hfin, Module.free_of_finite_type_torsion_free'⟩

end P2mEndFG

theorem solution
    {R : Type*} [AddCommGroup R] [IsAddTorsionFree R]
    (hsat : ∀ M : AddSubgroup R, M.FG →
      ∃ M' : AddSubgroup R, M'.FG ∧ ∀ x : R, x ∈ M' ↔ ∃ k : ℤ, k ≠ 0 ∧ k • x ∈ M)
    {G : Type*} [AddCommGroup G] [Finite G] (ρ : R →+ G) (n : ℕ) (hn : 1 < n)
    (hρ : ∀ x : R, ρ x = 0 → ∃ y : R, x = n • y) :
    Module.Finite ℤ R ∧ Module.Free ℤ R :=
  P2mEndFG.main hsat ρ n hn hρ

end S_AddCommGroup_moduleFinite_and_free_of_fg_saturation_of_ker_le_nsmul
end P2MW

-- merged from Theorems/Thm_AddCommGroup_moduleFinite_and_free_of_fg_saturation_of_ker_le_nsmul.lean
section
set_option autoImplicit false

theorem AddCommGroup.moduleFinite_and_free_of_fg_saturation_of_ker_le_nsmul
    {R : Type*} [AddCommGroup R] [IsAddTorsionFree R]
    (hsat : ∀ M : AddSubgroup R, M.FG →
      ∃ M' : AddSubgroup R, M'.FG ∧ ∀ x : R, x ∈ M' ↔ ∃ k : ℤ, k ≠ 0 ∧ k • x ∈ M)
    {G : Type*} [AddCommGroup G] [Finite G] (ρ : R →+ G) (n : ℕ) (hn : 1 < n)
    (hρ : ∀ x : R, ρ x = 0 → ∃ y : R, x = n • y) :
    Module.Finite ℤ R ∧ Module.Free ℤ R := by p2m_exact_reverting @_root_.P2MW.S_AddCommGroup_moduleFinite_and_free_of_fg_saturation_of_ker_le_nsmul.solution

end
