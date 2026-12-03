import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.LocalPredicate
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_relIndex_gamma1_inf_gamma0_mul_of_dvd

set_option autoImplicit false

open CongruenceSubgroup
open scoped MatrixGroups

namespace IndexDvd

variable {M : ℕ}

private theorem dvd_entry (γ : ↥(Gamma1 M)) : (M : ℤ) ∣ (γ : SL(2, ℤ)) 1 0 := by
  have h := ((Gamma1_mem M γ).mp γ.2).2.2
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h

variable (M) (q : ℕ)

private noncomputable def cHom [NeZero M] (hq : q ∣ M) : ↥(Gamma1 M) →* Multiplicative (ZMod q) where
  toFun γ := Multiplicative.ofAdd ((((γ : SL(2, ℤ)) 1 0 / (M : ℤ) : ℤ) : ZMod q))
  map_one' := by simp
  map_mul' γ δ := by
    obtain ⟨k₁, hk₁⟩ := dvd_entry γ
    obtain ⟨k₂, hk₂⟩ := dvd_entry δ
    have hM : (M : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
    have hmul : ((γ * δ : ↥(Gamma1 M)) : SL(2, ℤ)) 1 0 =
        (M : ℤ) * (k₁ * (δ : SL(2, ℤ)) 0 0 + (γ : SL(2, ℤ)) 1 1 * k₂) := by
      have h1 : ((γ * δ : ↥(Gamma1 M)) : SL(2, ℤ)) 1 0 =
          (γ : SL(2, ℤ)) 1 0 * (δ : SL(2, ℤ)) 0 0 + (γ : SL(2, ℤ)) 1 1 * (δ : SL(2, ℤ)) 1 0 := by
        simp [Matrix.mul_apply, Fin.sum_univ_two]
      rw [h1, hk₁, hk₂]; ring
    rw [← ofAdd_add]
    congr 1
    rw [hmul, hk₁, hk₂, Int.mul_ediv_cancel_left _ hM, Int.mul_ediv_cancel_left _ hM,
      Int.mul_ediv_cancel_left _ hM]
    have ha : (((δ : SL(2, ℤ)) 0 0 : ℤ) : ZMod q) = 1 := by
      have h := ((Gamma1_mem M δ).mp δ.2).1
      have h' := congrArg (ZMod.castHom hq (ZMod q)) h
      rwa [map_intCast, map_one] at h'
    have hd : (((γ : SL(2, ℤ)) 1 1 : ℤ) : ZMod q) = 1 := by
      have h := ((Gamma1_mem M γ).mp γ.2).2.1
      have h' := congrArg (ZMod.castHom hq (ZMod q)) h
      rwa [map_intCast, map_one] at h'
    push_cast
    rw [ha, hd, mul_one, one_mul]

private theorem cHom_apply [NeZero M] (hq : q ∣ M) (γ : ↥(Gamma1 M)) :
    cHom M q hq γ = Multiplicative.ofAdd ((((γ : SL(2, ℤ)) 1 0 / (M : ℤ) : ℤ) : ZMod q)) := rfl

private theorem cHom_eq_one_iff [NeZero M] (hq : q ∣ M) (γ : ↥(Gamma1 M)) :
    cHom M q hq γ = 1 ↔ (γ : SL(2, ℤ)) ∈ Gamma0 (M * q) := by
  obtain ⟨k, hk⟩ := dvd_entry γ
  have hM : (M : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
  rw [cHom_apply, ofAdd_eq_one, hk, Int.mul_ediv_cancel_left _ hM, ZMod.intCast_zmod_eq_zero_iff_dvd,
    Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd, hk, Nat.cast_mul]
  exact (mul_dvd_mul_iff_left hM).symm

private theorem cHom_surjective [NeZero M] (hq : q ∣ M) : Function.Surjective (cHom M q hq) := by
  intro x
  obtain ⟨j, hj⟩ := ZMod.intCast_surjective (Multiplicative.toAdd x)
  have hM : (M : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
  let A : SL(2, ℤ) := ⟨!![1, 0; (M : ℤ) * j, 1], by simp [Matrix.det_fin_two_of]⟩
  have hA : A ∈ Gamma1 M := by
    rw [Gamma1_mem]
    simp [A]
  refine ⟨⟨A, hA⟩, ?_⟩
  rw [cHom_apply]
  have h10 : ((⟨A, hA⟩ : ↥(Gamma1 M)) : SL(2, ℤ)) 1 0 = (M : ℤ) * j := by
    simp [A]
  rw [h10, Int.mul_ediv_cancel_left _ hM, hj]
  rfl

end IndexDvd

open IndexDvd in

theorem solution (M q : ℕ) [NeZero M] (hq : q ∣ M) :
    (CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 (M * q)).relIndex (CongruenceSubgroup.Gamma1 M) = q := by
  have hker : (Gamma1 M ⊓ Gamma0 (M * q)).subgroupOf (Gamma1 M) = (cHom M q hq).ker := by
    ext γ
    rw [Subgroup.mem_subgroupOf, MonoidHom.mem_ker, Subgroup.mem_inf, cHom_eq_one_iff]
    exact ⟨fun h => h.2, fun h => ⟨γ.2, h⟩⟩
  rw [Subgroup.relIndex, hker, Subgroup.index_ker, MonoidHom.range_eq_top.mpr (cHom_surjective M q hq),
    Subgroup.card_top, Nat.card_congr Multiplicative.toAdd, Nat.card_zmod]

end S_CongruenceSubgroup_relIndex_gamma1_inf_gamma0_mul_of_dvd
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_relIndex_gamma1_inf_gamma0_mul_of_dvd.lean
section
set_option autoImplicit false

theorem CongruenceSubgroup.relIndex_gamma1_inf_gamma0_mul_of_dvd (M q : ℕ) [NeZero M] (hq : q ∣ M) :
    (CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 (M * q)).relIndex (CongruenceSubgroup.Gamma1 M) = q := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_relIndex_gamma1_inf_gamma0_mul_of_dvd.solution

end
