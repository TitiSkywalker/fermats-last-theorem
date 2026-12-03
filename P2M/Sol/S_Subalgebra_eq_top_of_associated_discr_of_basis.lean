import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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

namespace P2MW.S_Subalgebra_eq_top_of_associated_discr_of_basis

set_option autoImplicit false

theorem solution
    {R A ι : Type} [CommRing R] [IsDomain R] [CommRing A] [Algebra R A] [Fintype ι] [DecidableEq ι]
    (b' : Module.Basis ι R A) (B : Subalgebra R A) (b : Module.Basis ι R ↥B)
    (hdiscr : Associated (Algebra.discr R (fun i => ((b i : ↥B) : A))) (Algebra.discr R b'))
    (hne : Algebra.discr R b' ≠ 0) : B = ⊤ := by
  classical
  let P : Matrix ι ι R := fun i j => b'.repr ((b i : ↥B) : A) j
  have hbP' : (fun i => ((b i : ↥B) : A)) = (P.map (algebraMap R A)).mulVec (b' : ι → A) := by
    funext i
    conv_lhs => rw [← b'.sum_repr ((b i : ↥B) : A)]
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Algebra.smul_def, P]
  have hdisc : Algebra.discr R (fun i => ((b i : ↥B) : A)) = P.det ^ 2 * Algebra.discr R b' := by
    rw [hbP', Algebra.discr_of_matrix_mulVec]
  obtain ⟨u, hu⟩ := hdiscr

  have hunit : IsUnit P.det := by
    have h1 : (P.det ^ 2 * (u : R) - 1) * Algebra.discr R b' = 0 := by
      rw [sub_mul, one_mul, mul_right_comm, ← hdisc, hu, sub_self]
    have h2 : P.det ^ 2 * (u : R) = 1 := sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_right hne)
    rw [pow_two, mul_assoc] at h2
    exact IsUnit.of_mul_eq_one _ h2

  have hb' : ∀ j, b' j ∈ B := by
    intro j
    have hinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P hunit
    have : (b' : ι → A) = ((P⁻¹).map (algebraMap R A)).mulVec (fun i => ((b i : ↥B) : A)) := by
      rw [hbP', Matrix.mulVec_mulVec, ← Matrix.map_mul, hinv,
        Matrix.map_one (algebraMap R A) (map_zero _) (map_one _), Matrix.one_mulVec]
    have hj := congrFun this j
    rw [hj]
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply]
    refine B.sum_mem fun i _ => ?_
    rw [← Algebra.smul_def]
    exact B.smul_mem (b i).2 _
  rw [eq_top_iff]
  intro a _
  rw [← b'.sum_repr a]
  exact B.sum_mem fun j _ => B.smul_mem (hb' j) _

end S_Subalgebra_eq_top_of_associated_discr_of_basis
end P2MW

-- merged from Theorems/Thm_Subalgebra_eq_top_of_associated_discr_of_basis.lean
section
set_option autoImplicit false
theorem Subalgebra.eq_top_of_associated_discr_of_basis
    {R A ι : Type} [CommRing R] [IsDomain R] [CommRing A] [Algebra R A] [Fintype ι] [DecidableEq ι]
    (b' : Module.Basis ι R A) (B : Subalgebra R A) (b : Module.Basis ι R ↥B)
    (hdiscr : Associated (Algebra.discr R (fun i => ((b i : ↥B) : A))) (Algebra.discr R b'))
    (hne : Algebra.discr R b' ≠ 0) : B = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_eq_top_of_associated_discr_of_basis.solution

end
