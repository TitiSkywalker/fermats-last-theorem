import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.AdicCompletion.Exactness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.Equiv
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_aeval_eq_zero_sub_algebraMap_mem_adicCompletion_of_eval_derivative_ne_zero

set_option autoImplicit false

open IsLocalRing Polynomial

theorem solution
    (A : Type) [CommRing A] [IsLocalRing A] [IsNoetherianRing A]
    (P : Polynomial A) (hP : P.Monic) (r : ResidueField A)
    (hr : (P.map (residue A)).eval r = 0) (hr' : (P.map (residue A)).derivative.eval r ≠ 0) :
    ∃ (t : AdicCompletion (IsLocalRing.maximalIdeal A) A) (a : A), aeval t P = 0 ∧ residue A a = r ∧
      t - algebraMap A (AdicCompletion (IsLocalRing.maximalIdeal A) A) a ∈
        (IsLocalRing.maximalIdeal A).map (algebraMap A (AdicCompletion (IsLocalRing.maximalIdeal A) A)) := by
  classical
  haveI : IsNoetherianRing A := inferInstance
  have h𝔪fg : (maximalIdeal A).FG := IsNoetherian.noetherian _
  let ι : A →+* AdicCompletion (maximalIdeal A) A := algebraMap A (AdicCompletion (maximalIdeal A) A)
  let I : Ideal (AdicCompletion (maximalIdeal A) A) := (maximalIdeal A).map ι
  haveI hI : IsAdicComplete I (AdicCompletion (maximalIdeal A) A) :=
    (IsAdicComplete.map_algebraMap_iff (maximalIdeal A) (AdicCompletion (maximalIdeal A) A)).mpr
      (AdicCompletion.isAdicComplete h𝔪fg)

  obtain ⟨a₀, ha₀⟩ := residue_surjective r

  have hres_eval : ∀ Q : Polynomial A, residue A (Q.eval a₀) = (Q.map (residue A)).eval r := by
    intro Q; rw [eval_map, ← ha₀, eval₂_at_apply]
  have h1 : P.eval a₀ ∈ maximalIdeal A := by
    rw [← residue_eq_zero_iff, hres_eval, hr]
  have h2 : IsUnit (P.derivative.eval a₀) := by
    by_contra h
    apply hr'
    rw [derivative_map, ← hres_eval, residue_eq_zero_iff]
    exact (mem_maximalIdeal _).mpr (mem_nonunits_iff.mpr h)

  have hmonic : (P.map ι).Monic := hP.map ι
  have heval : (P.map ι).eval (ι a₀) ∈ I := by
    rw [eval_map, eval₂_at_apply]; exact Ideal.mem_map_of_mem ι h1
  have hunit : IsUnit (Ideal.Quotient.mk I ((P.map ι).derivative.eval (ι a₀))) := by
    rw [derivative_map, eval_map, eval₂_at_apply]
    exact (h2.map ι).map _
  obtain ⟨t, ht, hta⟩ := HenselianRing.is_henselian (I := I) (P.map ι) hmonic (ι a₀) heval hunit
  refine ⟨t, a₀, ?_, ha₀, hta⟩
  rw [aeval_def, ← eval_map]; exact ht

end S_IsLocalRing_exists_aeval_eq_zero_sub_algebraMap_mem_adicCompletion_of_eval_derivative_ne_zero
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_aeval_eq_zero_sub_algebraMap_mem_adicCompletion_of_eval_derivative_ne_zero.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

theorem IsLocalRing.exists_aeval_eq_zero_sub_algebraMap_mem_adicCompletion_of_eval_derivative_ne_zero
    (A : Type) [CommRing A] [IsLocalRing A] [IsNoetherianRing A]
    (P : Polynomial A) (hP : P.Monic) (r : ResidueField A)
    (hr : (P.map (residue A)).eval r = 0) (hr' : (P.map (residue A)).derivative.eval r ≠ 0) :
    ∃ (t : AdicCompletion (IsLocalRing.maximalIdeal A) A) (a : A), aeval t P = 0 ∧ residue A a = r ∧
      t - algebraMap A (AdicCompletion (IsLocalRing.maximalIdeal A) A) a ∈
        (IsLocalRing.maximalIdeal A).map (algebraMap A (AdicCompletion (IsLocalRing.maximalIdeal A) A)) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_aeval_eq_zero_sub_algebraMap_mem_adicCompletion_of_eval_derivative_ne_zero.solution

end
