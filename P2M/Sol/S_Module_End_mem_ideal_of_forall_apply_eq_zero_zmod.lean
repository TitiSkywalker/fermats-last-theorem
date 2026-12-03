import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.SmallObject.Construction
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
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
import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.RelativeCellComplex.AttachCells
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

namespace Module
p2m_export "Module" "Baer.of_injective Injective Free.chooseBasis Free.ChooseBasisIndex Free Baer annihilator End.mul_apply Injective.pi Finite.of_injective End Injective.extension_property finite_of_finite Baer.of_equiv Free.ChooseBasisIndex.fintype"
namespace End
p2m_export "Module.End" "mul_apply"
p2m_open "Module.End Module"

namespace DoubleAnnihilatorZMod

variable {n : ℕ} [NeZero n]

theorem exists_eq_mul_of_forall_mul_eq_zero (a y : ZMod n)
    (h : ∀ t : ZMod n, t * a = 0 → t * y = 0) : ∃ s : ZMod n, y = a * s := by

  set A : ℕ := a.val with hA
  set d : ℕ := Nat.gcd A n with hd
  have hn0 : n ≠ 0 := NeZero.ne n
  have hd0 : d ≠ 0 := Nat.gcd_ne_zero_right hn0
  obtain ⟨e, he⟩ : d ∣ n := Nat.gcd_dvd_right A n
  obtain ⟨A', hA'⟩ : d ∣ A := Nat.gcd_dvd_left A n
  have he0 : e ≠ 0 := by rintro rfl; rw [mul_zero] at he; exact hn0 he

  have hea : (e : ZMod n) * a = 0 := by
    rw [← ZMod.natCast_zmod_val a, ← hA, hA', Nat.cast_mul, ← mul_assoc, ← Nat.cast_mul, mul_comm e d, ← he,
      ZMod.natCast_self, zero_mul]
  have hey : (e : ZMod n) * y = 0 := h _ hea
  have hdy : d ∣ y.val := by
    rw [← ZMod.natCast_zmod_val y, ← Nat.cast_mul, ZMod.natCast_eq_zero_iff] at hey
    obtain ⟨c, hc⟩ := hey
    refine ⟨c, Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero he0) ?_⟩
    rw [hc, he]
    ring
  obtain ⟨Y', hY'⟩ := hdy

  have hbez : (d : ZMod n) = a * (Nat.gcdA A n : ZMod n) := by
    have h1 : ((d : ℤ) : ZMod n) = ((A : ℤ) * Nat.gcdA A n + (n : ℤ) * Nat.gcdB A n : ℤ) := by
      rw [hd, Nat.gcd_eq_gcd_ab]
    push_cast at h1
    rw [ZMod.natCast_self, zero_mul, add_zero, hA, ZMod.natCast_zmod_val] at h1
    exact h1
  refine ⟨(Nat.gcdA A n : ZMod n) * (Y' : ZMod n), ?_⟩
  rw [← mul_assoc, ← hbez, ← Nat.cast_mul, ← hY', ZMod.natCast_zmod_val]

theorem baer : Module.Baer (ZMod n) (ZMod n) := by
  intro I g

  haveI : IsAddCyclic I.toAddSubgroup := AddSubgroup.isAddCyclic _
  obtain ⟨⟨a, haI⟩, hagen⟩ := IsAddCyclic.exists_generator (α := I.toAddSubgroup)
  have hgen : ∀ x ∈ I, ∃ k : ℤ, x = k • a := by
    intro x hx
    obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hagen ⟨x, hx⟩)
    exact ⟨k, by simpa using congrArg Subtype.val hk.symm⟩

  have hann : ∀ t : ZMod n, t * a = 0 → t * g ⟨a, haI⟩ = 0 := by
    intro t ht
    have : t • g ⟨a, haI⟩ = g (t • ⟨a, haI⟩) := (g.map_smul t _).symm
    rw [smul_eq_mul] at this
    rw [this]
    have h0 : (t • ⟨a, haI⟩ : I) = 0 := Subtype.ext (by simp [ht])
    rw [h0, map_zero]
  obtain ⟨s, hs⟩ := exists_eq_mul_of_forall_mul_eq_zero a _ hann
  refine ⟨LinearMap.lsmul (ZMod n) (ZMod n) |>.flip s, fun x hx => ?_⟩
  obtain ⟨k, rfl⟩ := hgen x hx
  have e1 : (⟨k • a, hx⟩ : I) = k • ⟨a, haI⟩ := Subtype.ext rfl
  rw [e1, map_zsmul, map_zsmul, hs]
  simp only [LinearMap.flip_apply, LinearMap.lsmul_apply, smul_eq_mul]

scoped instance injective_self : Module.Injective (ZMod n) (ZMod n) := baer.injective

theorem injective_of_free (M : Type*) [AddCommGroup M] [Module (ZMod n) M]
    [Module.Free (ZMod n) M] [Module.Finite (ZMod n) M] : Module.Injective (ZMod n) M := by
  haveI := Module.Free.ChooseBasisIndex.fintype (ZMod n) M
  let e : M ≃ₗ[ZMod n] (Module.Free.ChooseBasisIndex (ZMod n) M → ZMod n) :=
    (Module.Free.chooseBasis (ZMod n) M).equivFun
  haveI : Module.Injective (ZMod n) (Module.Free.ChooseBasisIndex (ZMod n) M → ZMod n) := inferInstance
  exact (Module.Baer.of_equiv e.symm (Module.Baer.of_injective inferInstance)).injective

theorem main {M : Type*} [AddCommGroup M] [Module (ZMod n) M]
    [Module.Free (ZMod n) M] [Module.Finite (ZMod n) M]
    (J : Ideal (Module.End (ZMod n) M)) (b : Module.End (ZMod n) M)
    (hb : ∀ m : M, (∀ j ∈ J, j m = 0) → b m = 0) : b ∈ J := by
  classical
  haveI : _root_.Finite M := Module.finite_of_finite (ZMod n)
  haveI : _root_.Finite (Module.End (ZMod n) M) :=
    _root_.Finite.of_injective (β := M → M) (fun f : Module.End (ZMod n) M => (f : M → M))
      (fun f g h => LinearMap.ext (congrFun h))
  haveI : Fintype J := Fintype.ofFinite J
  haveI hinj : Module.Injective (ZMod n) M := injective_of_free M

  let Φ : M →ₗ[ZMod n] (J → M) := LinearMap.pi fun j : J => (j : Module.End (ZMod n) M)
  have hker : LinearMap.ker Φ ≤ LinearMap.ker b := by
    intro m hm
    rw [LinearMap.mem_ker] at hm ⊢
    refine hb m fun j hj => ?_
    have := congrFun hm ⟨j, hj⟩
    exact this

  let f : (M ⧸ LinearMap.ker Φ) →ₗ[ZMod n] (J → M) := (LinearMap.ker Φ).liftQ Φ le_rfl
  have hf : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot]
    exact Submodule.ker_liftQ_eq_bot _ _ _ le_rfl
  let g : (M ⧸ LinearMap.ker Φ) →ₗ[ZMod n] M := (LinearMap.ker Φ).liftQ b hker
  obtain ⟨h, hh⟩ := Module.Injective.extension_property (ZMod n) M _ _ f hf g
  have hb' : h ∘ₗ Φ = b := by
    have e1 : Φ = f ∘ₗ (LinearMap.ker Φ).mkQ := (Submodule.liftQ_mkQ _ _ _).symm
    rw [e1, ← LinearMap.comp_assoc, hh]
    exact Submodule.liftQ_mkQ _ _ _

  have hsum : b = ∑ j : J, (h ∘ₗ LinearMap.single (ZMod n) (fun _ : J => M) j) * (j : Module.End (ZMod n) M) := by
    rw [← hb']
    ext m
    have e2 : Φ m = ∑ j : J, Pi.single j ((j : Module.End (ZMod n) M) m) := by
      rw [Finset.univ_sum_single]
      rfl
    rw [LinearMap.comp_apply, e2, map_sum]
    simp only [LinearMap.coe_sum, Finset.sum_apply, Module.End.mul_apply, LinearMap.comp_apply]
    rfl
  rw [hsum]
  exact J.sum_mem fun j _ => J.mul_mem_left _ j.2

end DoubleAnnihilatorZMod
p2m_reactivate "P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module.End.DoubleAnnihilatorZMod"

end Module.End
p2m_reactivate "P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module.End.DoubleAnnihilatorZMod P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module.End"
p2m_reactivate "P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module.End.DoubleAnnihilatorZMod P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.Module"

theorem solution
    {n : ℕ} [NeZero n] {M : Type*} [AddCommGroup M] [Module (ZMod n) M]
    [Module.Free (ZMod n) M] [Module.Finite (ZMod n) M]
    (J : Ideal (Module.End (ZMod n) M)) (b : Module.End (ZMod n) M)
    (hb : ∀ m : M, (∀ j ∈ J, j m = 0) → b m = 0) :
    b ∈ J :=
  Module.End.DoubleAnnihilatorZMod.main J b hb

end S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod
end P2MW

-- merged from Theorems/Thm_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.lean
section
set_option autoImplicit false

theorem Module.End.mem_ideal_of_forall_apply_eq_zero_zmod
    {n : ℕ} [NeZero n] {M : Type*} [AddCommGroup M] [Module (ZMod n) M]
    [Module.Free (ZMod n) M] [Module.Finite (ZMod n) M]
    (J : Ideal (Module.End (ZMod n) M)) (b : Module.End (ZMod n) M)
    (hb : ∀ m : M, (∀ j ∈ J, j m = 0) → b m = 0) :
    b ∈ J := by p2m_exact_reverting @_root_.P2MW.S_Module_End_mem_ideal_of_forall_apply_eq_zero_zmod.solution

end
