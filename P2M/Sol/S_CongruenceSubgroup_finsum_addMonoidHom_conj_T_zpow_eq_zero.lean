import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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
import Definitions.Def_Gamma0HeckeOperatorHom
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_finsum_addMonoidHom_conj_T_zpow_eq_zero

set_option autoImplicit false

open scoped MatrixGroups

namespace A2TRF

open CongruenceSubgroup Matrix.SpecialLinearGroup ModularGroup

section Abelianisation

variable {A : Type*} [AddCommGroup A] [IsAddTorsionFree A]

theorem S_pow_four : (S : SL(2, ℤ)) ^ 4 = 1 := by
  refine Subtype.ext ?_
  rw [show (4 : ℕ) = 2 + 2 from rfl, pow_add, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_pow,
    pow_two, S_mul_S_eq]
  simp

theorem S_mul_T_pow_six : ((S : SL(2, ℤ)) * T) ^ 6 = 1 := by
  have h3 : ((S : SL(2, ℤ)) * T) ^ 3 = -1 := by
    refine Subtype.ext ?_
    rw [Matrix.SpecialLinearGroup.coe_pow, Matrix.SpecialLinearGroup.coe_mul, coe_S, coe_T,
      Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_one]
    rw [show (3 : ℕ) = 1 + 1 + 1 from rfl, pow_add, pow_add, pow_one]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  rw [show (6 : ℕ) = 3 + 3 from rfl, pow_add, h3]
  simp

theorem addMonoidHom_SL2Z_eq_zero (ψ : Additive SL(2, ℤ) →+ A) : ψ = 0 := by
  have hS : ψ (Additive.ofMul S) = 0 := by
    have h : (4 : ℕ) • ψ (Additive.ofMul S) = 0 := by
      rw [← map_nsmul, ← ofMul_pow, S_pow_four, ofMul_one, map_zero]
    exact (nsmul_eq_zero_iff_right (by norm_num)).mp h
  have hT : ψ (Additive.ofMul T) = 0 := by
    have h : (6 : ℕ) • (ψ (Additive.ofMul S) + ψ (Additive.ofMul T)) = 0 := by
      rw [← map_add, ← ofMul_mul, ← map_nsmul, ← ofMul_pow, S_mul_T_pow_six, ofMul_one, map_zero]
    have h' := (nsmul_eq_zero_iff_right (by norm_num)).mp h
    rwa [hS, zero_add] at h'

  have hker : ∀ g : SL(2, ℤ), ψ (Additive.ofMul g) = 0 := by
    intro g
    have hg : g ∈ Subgroup.closure ({S, T} : Set SL(2, ℤ)) := by
      rw [SpecialLinearGroup.SL2Z_generators]; exact Subgroup.mem_top g
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
      rcases hx with rfl | hx
      · exact hS
      · rw [Set.mem_singleton_iff] at hx; subst hx; exact hT
    | one => rw [ofMul_one, map_zero]
    | mul x y _ _ hx hy => rw [ofMul_mul, map_add, hx, hy, add_zero]
    | inv x _ hx => rw [ofMul_inv, map_neg, hx, neg_zero]
  ext g
  exact hker (Additive.toMul g)

end Abelianisation

section Transfer

variable (N : ℕ)

theorem T_zpow_mem_Gamma : ModularGroup.T ^ (N : ℤ) ∈ Gamma N := by
  have h : ((ModularGroup.T ^ (N : ℤ) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, (N : ℤ); 0, 1] :=
    ModularGroup.coe_T_zpow _
  rw [Gamma_mem, h]
  simp

theorem conj_T_zpow_mem_Gamma0 (σ : SL(2, ℤ)) : σ⁻¹ * ModularGroup.T ^ (N : ℤ) * σ ∈ Gamma0 N := by
  have h : σ⁻¹ * ModularGroup.T ^ (N : ℤ) * σ⁻¹⁻¹ ∈ Gamma N := (Gamma_normal N).conj_mem _ (T_zpow_mem_Gamma N) σ⁻¹
  rw [inv_inv, Gamma_mem] at h
  rw [Gamma0_mem]
  exact h.2.2.1

theorem T_zpow_smul_eq (q : SL(2, ℤ) ⧸ Gamma0 N) : (ModularGroup.T ^ (N : ℤ)) • q = q := by
  induction q using QuotientGroup.induction_on with
  | H σ =>
    change (QuotientGroup.mk (ModularGroup.T ^ (N : ℤ) * σ) : SL(2, ℤ) ⧸ Gamma0 N) = QuotientGroup.mk σ
    rw [QuotientGroup.eq]
    have : (ModularGroup.T ^ (N : ℤ) * σ)⁻¹ * σ = (σ⁻¹ * ModularGroup.T ^ (N : ℤ) * σ)⁻¹ := by group
    rw [this]
    exact Subgroup.inv_mem _ (conj_T_zpow_mem_Gamma0 N σ)

variable [NeZero N]

theorem main {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] (φ : Additive ↥(Gamma0 N) →+ A)
    (u : SL(2, ℤ) ⧸ Gamma0 N → ↥(Gamma0 N))
    (hu : ∀ q : SL(2, ℤ) ⧸ Gamma0 N, ((u q : ↥(Gamma0 N)) : SL(2, ℤ)) = q.out⁻¹ * ModularGroup.T ^ (N : ℤ) * q.out) :
    ∑ᶠ q : SL(2, ℤ) ⧸ Gamma0 N, φ (Additive.ofMul (u q)) = 0 := by
  letI := (Gamma0 N).fintypeQuotientOfFiniteIndex
  have hψ := addMonoidHom_SL2Z_eq_zero (HeckeEis.coresHom (Gamma0 N) φ)
  have h1 := HeckeEis.coresHom_apply (Gamma0 N) φ (ModularGroup.T ^ (N : ℤ))
  have h2 : ∀ q : SL(2, ℤ) ⧸ Gamma0 N, HeckeEis.transferAux (Gamma0 N) (ModularGroup.T ^ (N : ℤ)) q = u q := by
    intro q
    apply Subtype.ext
    rw [HeckeEis.coe_transferAux, T_zpow_smul_eq, hu, mul_assoc]
  rw [finsum_eq_sum_of_fintype]
  calc ∑ q : SL(2, ℤ) ⧸ Gamma0 N, φ (Additive.ofMul (u q))
      = ∑ q : SL(2, ℤ) ⧸ Gamma0 N, φ (Additive.ofMul (HeckeEis.transferAux (Gamma0 N) (ModularGroup.T ^ (N : ℤ)) q)) :=
          Finset.sum_congr rfl fun q _ => by rw [h2]
    _ = HeckeEis.coresHom (Gamma0 N) φ (Additive.ofMul (ModularGroup.T ^ (N : ℤ))) := h1.symm
    _ = 0 := by rw [hψ]; rfl

end Transfer

end A2TRF

theorem solution (N : ℕ) [NeZero N] {A : Type*} [AddCommGroup A]
    [IsAddTorsionFree A] (φ : Additive ↥(CongruenceSubgroup.Gamma0 N) →+ A)
    (u : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N → ↥(CongruenceSubgroup.Gamma0 N))
    (hu : ∀ q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N,
      ((u q : ↥(CongruenceSubgroup.Gamma0 N)) : SL(2, ℤ)) = q.out⁻¹ * ModularGroup.T ^ (N : ℤ) * q.out) :
    ∑ᶠ q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N, φ (Additive.ofMul (u q)) = 0 :=
  A2TRF.main N φ u hu

end S_CongruenceSubgroup_finsum_addMonoidHom_conj_T_zpow_eq_zero
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_finsum_addMonoidHom_conj_T_zpow_eq_zero.lean
section
attribute [-instance] HeckeEis.instFiniteIndexHeckeUpper
attribute [-simp] HeckeEis.heckeConjMat_apply_one_one HeckeEis.coe_heckeConjSL HeckeEis.mem_heckeUpperSL HeckeEis.resHom_apply HeckeEis.heckeConjMat_apply_zero_one HeckeEis.coe_transferAux HeckeEis.coe_heckeConj HeckeEis.alphaMat_apply_one_one HeckeEis.heckeConjMat_apply_one_zero HeckeEis.alphaMat_apply_zero_one HeckeEis.pullbackHom_apply HeckeEis.alphaMat_apply_one_zero HeckeEis.alphaMat_apply_zero_zero HeckeEis.heckeConjMat_apply_zero_zero

set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.finsum_addMonoidHom_conj_T_zpow_eq_zero (N : ℕ) [NeZero N] {A : Type*} [AddCommGroup A]
    [IsAddTorsionFree A] (φ : Additive ↥(CongruenceSubgroup.Gamma0 N) →+ A)
    (u : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N → ↥(CongruenceSubgroup.Gamma0 N))
    (hu : ∀ q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N,
      ((u q : ↥(CongruenceSubgroup.Gamma0 N)) : SL(2, ℤ)) = q.out⁻¹ * ModularGroup.T ^ (N : ℤ) * q.out) :
    ∑ᶠ q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N, φ (Additive.ofMul (u q)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_finsum_addMonoidHom_conj_T_zpow_eq_zero.solution

end
