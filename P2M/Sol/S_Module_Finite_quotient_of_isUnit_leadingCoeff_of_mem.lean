import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem

set_option autoImplicit false

open Polynomial

universe u v

theorem solution
    (R : Type u) [CommRing R] (A : Type v) [CommRing A] [Algebra R A] [Algebra R[X] A]
    [IsScalarTower R R[X] A] [Module.Finite R[X] A]
    (N : R[X]) (hN : IsUnit N.leadingCoeff) (I : Ideal A) (hNI : algebraMap R[X] A N ∈ I) :
    Module.Finite R (A ⧸ I) := by

  obtain ⟨c, hc⟩ := hN
  set N' : R[X] := C (↑c⁻¹ : R) * N with hN'def
  have hN' : N'.Monic := by
    refine monic_C_mul_of_mul_leadingCoeff_eq_one ?_
    rw [← hc, Units.inv_mul]
  have hN'I : algebraMap R[X] A N' ∈ I := by
    rw [hN'def, map_mul]
    exact I.mul_mem_left _ hNI

  let P : Ideal R[X] := Ideal.span {N'}
  haveI : Module.Finite R (R[X] ⧸ P) := hN'.finite_quotient
  haveI : Module.Finite (R[X] ⧸ P) (TensorProduct R[X] (R[X] ⧸ P) A) := inferInstance
  haveI : Module.Finite R (TensorProduct R[X] (R[X] ⧸ P) A) := Module.Finite.trans (R[X] ⧸ P) _
  let J : Ideal A := P.map (algebraMap R[X] A)

  let e₁ : TensorProduct R[X] (R[X] ⧸ P) A ≃ₗ[R[X]] A ⧸ (P • (⊤ : Submodule R[X] A)) :=
    TensorProduct.quotTensorEquivQuotSMul A P
  let e₂ : (A ⧸ (P • (⊤ : Submodule R[X] A))) ≃ₗ[R[X]] A ⧸ (J.restrictScalars R[X]) :=
    Submodule.quotEquivOfEq _ _ (Ideal.smul_top_eq_map P)
  let e₃ : (A ⧸ (J.restrictScalars R[X])) ≃ₗ[R[X]] A ⧸ J := Submodule.Quotient.restrictScalarsEquiv R[X] J
  have hJ : Module.Finite R (A ⧸ J) :=
    Module.Finite.equiv ((e₁.trans (e₂.trans e₃)).restrictScalars R)

  have hJI : J ≤ I := by
    rw [Ideal.map_le_iff_le_comap, Ideal.span_singleton_le_iff_mem, Ideal.mem_comap]
    exact hN'I
  exact Module.Finite.of_surjective (Ideal.Quotient.factorₐ R hJI).toLinearMap (Ideal.Quotient.factor_surjective hJI)

end S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem
end P2MW

-- merged from Theorems/Thm_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem.lean
section
set_option autoImplicit false

open Polynomial

universe u v

theorem Module.Finite.quotient_of_isUnit_leadingCoeff_of_mem
    (R : Type u) [CommRing R] (A : Type v) [CommRing A] [Algebra R A] [Algebra R[X] A]
    [IsScalarTower R R[X] A] [Module.Finite R[X] A]
    (N : R[X]) (hN : IsUnit N.leadingCoeff) (I : Ideal A) (hNI : algebraMap R[X] A N ∈ I) :
    Module.Finite R (A ⧸ I) := by p2m_exact_reverting @_root_.P2MW.S_Module_Finite_quotient_of_isUnit_leadingCoeff_of_mem.solution

end
