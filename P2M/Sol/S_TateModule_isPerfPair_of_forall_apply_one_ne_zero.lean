import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_EllipticCurve_TateModule
import Theorems.Thm_TateModule_nonempty_basis_of_card_torsionBy
namespace P2MW.S_TateModule_isPerfPair_of_forall_apply_one_ne_zero

set_option autoImplicit false

open Module

namespace TatePerf

variable {p : ℕ} [Fact p.Prime]

theorem dvd_iff_toZMod_eq_zero (x : ℤ_[p]) : (p : ℤ_[p]) ∣ x ↔ PadicInt.toZMod x = 0 := by
  rw [← RingHom.mem_ker, PadicInt.ker_toZMod, PadicInt.maximalIdeal_eq_span_p, Ideal.mem_span_singleton]

theorem isUnit_of_toZMod_ne_zero {x : ℤ_[p]} (h : PadicInt.toZMod x ≠ 0) : IsUnit x := by
  by_contra hu
  apply h
  rw [← RingHom.mem_ker, PadicInt.ker_toZMod]
  exact (IsLocalRing.mem_maximalIdeal _).2 hu

theorem bijective_of_nondeg {T : Type} [AddCommGroup T] [Module ℤ_[p] T] {r : ℕ}
    (v : Basis (Fin r) ℤ_[p] T) (e : T →ₗ[ℤ_[p]] T →ₗ[ℤ_[p]] ℤ_[p])
    (hleft : ∀ a : T, (∃ i, ¬ (p : ℤ_[p]) ∣ v.repr a i) → ∃ b : T, ¬ (p : ℤ_[p]) ∣ e a b) :
    Function.Bijective e := by
  classical

  set G : Matrix (Fin r) (Fin r) ℤ_[p] := LinearMap.toMatrix v v.dualBasis e with hG
  have hGij : ∀ i j, G i j = e (v j) (v i) := by
    intro i j; rw [hG, LinearMap.toMatrix_apply, Basis.dualBasis_repr]

  set Gb : Matrix (Fin r) (Fin r) (ZMod p) := G.map PadicInt.toZMod with hGb
  have hker : ∀ w : Fin r → ZMod p, Gb.mulVec w = 0 → w = 0 := by
    intro w hw
    by_contra hw0

    let c : Fin r → ℤ_[p] := fun i => ((w i).val : ℕ)
    have hc : ∀ i, PadicInt.toZMod (c i) = w i := by intro i; simp [c]
    let a : T := v.equivFun.symm c
    have ha_def : a = ∑ i, c i • v i := v.equivFun_symm_apply c
    have hrepr : ∀ i, v.repr a i = c i := by
      intro i; rw [← v.equivFun_apply, LinearEquiv.apply_symm_apply]
    have ha : ∃ i, ¬ (p : ℤ_[p]) ∣ v.repr a i := by
      by_contra hall
      push Not at hall
      apply hw0; funext i
      have := hall i
      rw [hrepr, dvd_iff_toZMod_eq_zero, hc] at this
      exact this
    obtain ⟨b, hb⟩ := hleft a ha
    apply hb

    have hcol : ∀ j, (p : ℤ_[p]) ∣ e a (v j) := by
      intro j
      rw [dvd_iff_toZMod_eq_zero]
      have hwj := congrFun hw j
      rw [Matrix.mulVec, Pi.zero_apply] at hwj
      change (∑ i, Gb j i * w i) = 0 at hwj
      have : e a (v j) = ∑ i, c i * G j i := by
        simp only [ha_def, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, hGij, smul_eq_mul]
      rw [this, map_sum]
      rw [← hwj]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_mul, hc, hGb, Matrix.map_apply, mul_comm]

    rw [← v.sum_repr b, map_sum]
    refine Finset.dvd_sum fun j _ => ?_
    rw [map_smul, smul_eq_mul]
    exact Dvd.dvd.mul_left (hcol j) _
  have hdet : Gb.det ≠ 0 := by
    intro h0
    obtain ⟨w, hw0, hw⟩ := Matrix.exists_mulVec_eq_zero_iff.2 h0
    exact hw0 (hker w hw)
  have hunit : IsUnit G.det := by
    apply isUnit_of_toZMod_ne_zero
    rw [RingHom.map_det, RingHom.mapMatrix_apply, ← hGb]; exact hdet
  have hunit' : IsUnit (LinearMap.toMatrix v v.dualBasis e).det := by rw [← hG]; exact hunit
  have hb : Function.Bijective
      ((LinearEquiv.ofIsUnitDet (f := e) (v := v) (v' := v.dualBasis) hunit' : T →ₗ[ℤ_[p]] Dual ℤ_[p] T)) :=
    (LinearEquiv.ofIsUnitDet hunit').bijective
  rwa [LinearEquiv.coe_ofIsUnitDet] at hb

end TatePerf

open TatePerf in
theorem solution
    (p : ℕ) [Fact p.Prime] (M : Type) [AddCommGroup M] (r : ℕ)
    (hcard : ∀ n : ℕ, Nat.card (Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ)) = (p ^ n) ^ r)
    (e : TateModule p M →ₗ[ℤ_[p]] TateModule p M →ₗ[ℤ_[p]] ℤ_[p])
    (hleft : ∀ a : TateModule p M, (a : ℕ → M) 1 ≠ 0 → ∃ b : TateModule p M, ¬ (p : ℤ_[p]) ∣ e a b)
    (hright : ∀ b : TateModule p M, (b : ℕ → M) 1 ≠ 0 → ∃ a : TateModule p M, ¬ (p : ℤ_[p]) ∣ e a b) :
    e.IsPerfPair := by
  obtain ⟨v⟩ := TateModule.nonempty_basis_of_card_torsionBy p r hcard
  have hrev : ∀ a : TateModule p M, (∃ i, ¬ (p : ℤ_[p]) ∣ v.repr a i) → (a : ℕ → M) 1 ≠ 0 := by
    intro a ⟨i, hi⟩ h0
    apply hi
    have : TateModule.proj p M 1 a = 0 := by simpa using h0
    rw [TateModule.proj_eq_zero_iff, pow_one, PadicInt.maximalIdeal_eq_span_p] at this

    refine Submodule.smul_induction_on this (fun c hc y _ => ?_) (fun y z hy hz => ?_)
    · obtain ⟨c', rfl⟩ := Ideal.mem_span_singleton.1 hc
      rw [map_smul, Finsupp.smul_apply, smul_eq_mul, mul_assoc]
      exact Dvd.intro _ rfl
    · rw [map_add, Finsupp.add_apply]; exact dvd_add hy hz
  refine ⟨bijective_of_nondeg v e (fun a ha => hleft a (hrev a ha)), ?_⟩
  exact bijective_of_nondeg v e.flip (fun b hb => by
    obtain ⟨a, ha⟩ := hright b (hrev b hb)
    exact ⟨a, by rw [LinearMap.flip_apply]; exact ha⟩)
