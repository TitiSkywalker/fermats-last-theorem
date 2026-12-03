import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.FixedPoints
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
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

namespace P2MW.S_CongruenceSubgroup_eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq

set_option autoImplicit false

open scoped MatrixGroups
open UpperHalfPlane

namespace CongruenceSubgroup
p2m_export "CongruenceSubgroup" "Gamma1_mem Gamma1"
p2m_open "CongruenceSubgroup"

theorem sq_trace_lt_four_or_eq_of_smul_eq (γ : SL(2, ℤ)) (τ : ℍ) (hτ : γ • τ = τ) :
    (γ 0 0 + γ 1 1) ^ 2 < 4 ∨ γ = 1 ∨ γ = -1 := by

  set g : GL (Fin 2) ℝ := Matrix.SpecialLinearGroup.mapGL ℝ γ with hg
  have hgij : ∀ i j, g i j = ((γ i j : ℤ) : ℝ) := fun i j => by
    simp [hg, Matrix.SpecialLinearGroup.mapGL, Matrix.SpecialLinearGroup.toGL]
  have hfix : g • τ = τ := hτ
  have hdet : g.val.det = 1 := by
    rw [Matrix.det_fin_two]
    simp only [hgij]
    have h := γ.2
    rw [Matrix.det_fin_two] at h
    exact_mod_cast h
  have hdetpos : 0 < g.val.det := by rw [hdet]; exact one_pos
  by_cases hgc : g ∈ Subgroup.center (GL (Fin 2) ℝ)
  ·
    right
    rw [Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar] at hgc
    obtain ⟨r, hr⟩ := hgc
    have h00 : ((γ 0 0 : ℤ) : ℝ) = r := by rw [← hgij]; simp [← hr]
    have h11 : ((γ 1 1 : ℤ) : ℝ) = r := by rw [← hgij]; simp [← hr]
    have h01 : ((γ 0 1 : ℤ) : ℝ) = 0 := by rw [← hgij]; simp [← hr]
    have h10 : ((γ 1 0 : ℤ) : ℝ) = 0 := by rw [← hgij]; simp [← hr]
    have e01 : γ 0 1 = 0 := by exact_mod_cast h01
    have e10 : γ 1 0 = 0 := by exact_mod_cast h10
    have e0011 : γ 0 0 = γ 1 1 := by exact_mod_cast h00.trans h11.symm
    have hd := γ.2
    rw [Matrix.det_fin_two, e01, e10, ← e0011, mul_zero, sub_zero] at hd

    have hsq : γ 0 0 = 1 ∨ γ 0 0 = -1 := by
      rcases Int.eq_one_or_neg_one_of_mul_eq_one hd with h | h
      · exact Or.inl h
      · exact Or.inr h
    rcases hsq with h1 | h1
    · left
      ext i j
      fin_cases i <;> fin_cases j <;> simp [h1, e01, e10, ← e0011]
    · right
      ext i j
      fin_cases i <;> fin_cases j <;> simp [h1, e01, e10, ← e0011]
  · left
    have hell := UpperHalfPlane.isElliptic_of_exists_smul_eq_self hdetpos hgc ⟨τ, hfix⟩

    have h' : g.val.discr < 0 := hell
    rw [Matrix.discr_fin_two, Matrix.trace_fin_two, hdet] at h'
    have h'' : (((γ 0 0 + γ 1 1 : ℤ) : ℝ)) ^ 2 < 4 := by
      push_cast
      rw [← hgij 0 0, ← hgij 1 1]
      linarith
    exact_mod_cast h''

theorem eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq (M : ℕ) (hM : 4 ≤ M) (γ : SL(2, ℤ))
    (hγ : γ ∈ Gamma1 M ∨ -γ ∈ Gamma1 M) (τ : ℍ) (hτ : γ • τ = τ) : γ = 1 ∨ γ = -1 := by
  rcases sq_trace_lt_four_or_eq_of_smul_eq γ τ hτ with hlt | h | h
  · exfalso

    set t : ℤ := γ 0 0 + γ 1 1 with ht
    have ht1 : -1 ≤ t ∧ t ≤ 1 := by constructor <;> nlinarith

    have hdvd : (M : ℤ) ∣ t - 2 ∨ (M : ℤ) ∣ t + 2 := by
      rcases hγ with h | h
      · left
        rw [Gamma1_mem] at h
        rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ht]
        push_cast
        rw [h.1, h.2.1]
        norm_num
      · right
        rw [Gamma1_mem] at h
        have h0 : (((-γ) 0 0 : ℤ) : ZMod M) = 1 := h.1
        have h1 : (((-γ) 1 1 : ℤ) : ZMod M) = 1 := h.2.1
        rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply, Int.cast_neg, neg_eq_iff_eq_neg] at h0 h1
        rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ht]
        push_cast
        rw [h0, h1]
        norm_num
    have hM' : (4 : ℤ) ≤ M := by exact_mod_cast hM
    rcases hdvd with hd | hd
    ·
      have hne : t - 2 ≠ 0 := by omega
      have hle := Int.le_of_dvd (by omega : 0 < -(t - 2)) ((dvd_neg).mpr hd)
      omega
    · have hle := Int.le_of_dvd (by omega : 0 < t + 2) hd
      omega
  · exact Or.inl h
  · exact Or.inr h

end CongruenceSubgroup

theorem solution (M : ℕ) (hM : 4 ≤ M)
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma1 M ∨ -γ ∈ CongruenceSubgroup.Gamma1 M)
    (τ : UpperHalfPlane) (hτ : γ • τ = τ) : γ = 1 ∨ γ = -1 :=
  CongruenceSubgroup.eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq M hM γ hγ τ hτ

end S_CongruenceSubgroup_eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq (M : ℕ) (hM : 4 ≤ M)
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma1 M ∨ -γ ∈ CongruenceSubgroup.Gamma1 M)
    (τ : UpperHalfPlane) (hτ : γ • τ = τ) : γ = 1 ∨ γ = -1 := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_eq_one_or_eq_neg_one_of_mem_Gamma1_of_smul_eq.solution

end
