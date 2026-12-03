import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Compactification.OnePoint.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_exists_linearEquiv_forall_algHom_matrix_apply_eq_mulVec_of_finrank_eq_two

set_option autoImplicit false

open Matrix in

theorem solution
    (k : Type*) [Field k] (W : Type*) [AddCommGroup W] [Module k W] [Module.Finite k W]
    (hW : Module.finrank k W = 2) (ψ : Matrix (Fin 2) (Fin 2) k →ₐ[k] (W →ₗ[k] W)) :
    ∃ e : W ≃ₗ[k] (Fin 2 → k), ∀ (m : Matrix (Fin 2) (Fin 2) k) (w : W), e (ψ m w) = m.mulVec (e w) := by
  classical

  let P : Fin 2 → Fin 2 → (W →ₗ[k] W) := fun i j => ψ (single i j (1 : k))
  have hP : ∀ i j, P i j = ψ (single i j (1 : k)) := fun _ _ => rfl
  have hmul_same : ∀ (i j l : Fin 2) (w : W), P i j (P j l w) = P i l w := by
    intro i j l w
    have h : P i j * P j l = P i l := by
      rw [hP, hP, hP, ← map_mul, single_mul_single_same, mul_one]
    have h2 : (P i j * P j l) w = P i l w := by rw [h]
    exact h2
  have hmul_ne : ∀ (i j l n : Fin 2) (w : W), j ≠ l → P i j (P l n w) = 0 := by
    intro i j l n w hjl
    have h : P i j * P l n = 0 := by
      rw [hP, hP, ← map_mul, single_mul_single_of_ne _ _ _ _ hjl, map_zero]
    have h2 : (P i j * P l n) w = 0 := by rw [h]; rfl
    exact h2
  have hone : ∀ w : W, P 0 0 w + P 1 1 w = w := by
    intro w
    have h1 : single (0 : Fin 2) (0 : Fin 2) (1 : k) + single 1 1 1 = 1 := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.single, Matrix.one_apply]
    have h : P 0 0 + P 1 1 = 1 := by rw [hP, hP, ← map_add, h1, map_one]
    have h2 : (P 0 0 + P 1 1) w = (1 : W →ₗ[k] W) w := by rw [h]
    simpa using h2

  have hex : ∃ w₀ : W, P 0 0 w₀ ≠ 0 := by
    by_contra hno
    push_neg at hno
    have hsub : ∀ w : W, w = 0 := by
      intro w
      have h11 : P 1 1 w = 0 := by
        rw [← hmul_same 1 0 1 w, ← hmul_same 0 0 1 w, hno, map_zero]
      rw [← hone w, hno, h11, add_zero]
    haveI : Subsingleton W := ⟨fun a b => by rw [hsub a, hsub b]⟩
    have h0 : Module.finrank k W = 0 := Module.finrank_zero_of_subsingleton
    omega
  obtain ⟨w₀, hw₀⟩ := hex
  let b : Fin 2 → W := fun i => P i 0 w₀
  have hb : ∀ i, b i = P i 0 w₀ := fun _ => rfl
  have hPb : ∀ i j l : Fin 2, P i j (b l) = if j = l then b i else 0 := by
    intro i j l
    by_cases hjl : j = l
    · subst hjl; rw [if_pos rfl, hb, hb, hmul_same]
    · rw [if_neg hjl, hb, hmul_ne _ _ _ _ _ hjl]
  have hb0 : b 0 ≠ 0 := hw₀

  have hli : LinearIndependent k b := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have h := congrArg (P 0 i) hg
    rw [map_zero, Fin.sum_univ_two, map_add, map_smul, map_smul, hPb, hPb] at h
    fin_cases i
    · simp only [if_true, Fin.isValue, if_false] at h
      simpa [hb0] using h
    · simp at h
      simpa [hb0] using h
  have hcard : Fintype.card (Fin 2) = Module.finrank k W := by rw [hW, Fintype.card_fin]
  let B : Module.Basis (Fin 2) k W := basisOfLinearIndependentOfCardEqFinrank hli hcard
  have hB : ∀ i, B i = b i := fun i => by
    simp [B, coe_basisOfLinearIndependentOfCardEqFinrank]

  have hact : ∀ (m : Matrix (Fin 2) (Fin 2) k) (l : Fin 2), ψ m (b l) = m 0 l • b 0 + m 1 l • b 1 := by
    intro m l
    have hm : m = ∑ i : Fin 2, ∑ j : Fin 2, m i j • single i j (1 : k) := by
      conv_lhs => rw [matrix_eq_sum_single m]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      rw [smul_single, smul_eq_mul, mul_one]
    rw [hm, map_sum]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
    rw [Fin.sum_univ_two, Fin.sum_univ_two, Fin.sum_univ_two]
    rw [← hP, ← hP, ← hP, ← hP, hPb, hPb, hPb, hPb]
    fin_cases l <;> simp
  refine ⟨B.equivFun, fun m w => ?_⟩

  suffices h : (B.equivFun.toLinearMap).comp (ψ m) = (Matrix.mulVecLin m).comp B.equivFun.toLinearMap by
    have := LinearMap.congr_fun h w
    simpa using this
  refine B.ext fun l => ?_
  simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, Matrix.mulVecLin_apply]
  rw [hB, hact, map_add, map_smul, map_smul, ← hB 0, ← hB 1, ← hB l]
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Module.Basis.equivFun_self, Matrix.mulVec, dotProduct,
    Fin.sum_univ_two, smul_eq_mul]
  fin_cases i <;> fin_cases l <;> simp

end S_Module_End_exists_linearEquiv_forall_algHom_matrix_apply_eq_mulVec_of_finrank_eq_two
end P2MW

-- merged from Theorems/Thm_Module_End_exists_linearEquiv_forall_algHom_matrix_apply_eq_mulVec_of_finrank_eq_two.lean
section
set_option autoImplicit false

theorem Module.End.exists_linearEquiv_forall_algHom_matrix_apply_eq_mulVec_of_finrank_eq_two
    (k : Type*) [Field k] (W : Type*) [AddCommGroup W] [Module k W] [Module.Finite k W]
    (hW : Module.finrank k W = 2) (ψ : Matrix (Fin 2) (Fin 2) k →ₐ[k] (W →ₗ[k] W)) :
    ∃ e : W ≃ₗ[k] (Fin 2 → k), ∀ (m : Matrix (Fin 2) (Fin 2) k) (w : W), e (ψ m w) = m.mulVec (e w) := by p2m_exact_reverting @_root_.P2MW.S_Module_End_exists_linearEquiv_forall_algHom_matrix_apply_eq_mulVec_of_finrank_eq_two.solution

end
