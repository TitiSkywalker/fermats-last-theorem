import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.CardinalEmb
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_finrank_adjoin_aeval_of_transcendental

set_option autoImplicit false

open Polynomial

namespace GaussPencil
namespace Mu

theorem finrank_map_algEquiv {F L L' : Type*} [Field F] [Field L] [Field L'] [Algebra F L] [Algebra F L']
    (e : L ≃ₐ[F] L') (S : IntermediateField F L) :
    Module.finrank ↥(S.map (e : L →ₐ[F] L')) L' = Module.finrank ↥S L := by
  refine (Algebra.finrank_eq_of_equiv_equiv (S.equivMap (e : L →ₐ[F] L')).toRingEquiv e.toRingEquiv ?_).symm
  ext x
  rfl

theorem finrank_adjoin_algebraMap_ratFunc (K : Type*) [Field K] (p : K[X]) (hp : 0 < p.natDegree) :
    Module.finrank ↥(IntermediateField.adjoin K ({algebraMap K[X] (RatFunc K) p} : Set (RatFunc K))) (RatFunc K)
      = p.natDegree := by
  rw [RatFunc.finrank_eq_max_natDegree, RatFunc.num_algebraMap, RatFunc.denom_algebraMap, natDegree_one,
    max_eq_left (Nat.zero_le _)]

theorem algEquiv_algebraMap {K L : Type*} [Field K] [Field L] [Algebra K L] (e : RatFunc K ≃ₐ[K] L) (p : K[X]) :
    e (algebraMap K[X] (RatFunc K) p) = aeval (e RatFunc.X) p := by
  rw [aeval_algHom_apply, RatFunc.aeval_X_left_eq_algebraMap]

end GaussPencil.Mu

theorem solution
    {K L : Type*} [Field K] [Field L] [Algebra K L]
    (s : L) (hs : Transcendental K s) (hgen : IntermediateField.adjoin K ({s} : Set L) = ⊤)
    (p : K[X]) (hp : 0 < p.natDegree) :
    Module.finrank ↥(IntermediateField.adjoin K ({Polynomial.aeval s p} : Set L)) L = p.natDegree := by
  obtain ⟨e, heX⟩ : ∃ e : RatFunc K ≃ₐ[K] L, e RatFunc.X = s :=
    ⟨(RatFunc.algEquivOfTranscendental s hs).trans
      ((IntermediateField.equivOfEq hgen).trans IntermediateField.topEquiv), by simp⟩
  have hmap : (IntermediateField.adjoin K ({algebraMap K[X] (RatFunc K) p} : Set (RatFunc K))).map
      (e : RatFunc K →ₐ[K] L) = IntermediateField.adjoin K ({aeval s p} : Set L) := by
    rw [IntermediateField.adjoin_map, Set.image_singleton]
    show IntermediateField.adjoin K ({e (algebraMap K[X] (RatFunc K) p)} : Set L) = _
    rw [GaussPencil.Mu.algEquiv_algebraMap, heX]
  rw [← hmap, GaussPencil.Mu.finrank_map_algEquiv, GaussPencil.Mu.finrank_adjoin_algebraMap_ratFunc K p hp]

end S_IntermediateField_finrank_adjoin_aeval_of_transcendental
end P2MW

-- merged from Theorems/Thm_IntermediateField_finrank_adjoin_aeval_of_transcendental.lean
section
set_option autoImplicit false

open Polynomial
theorem IntermediateField.finrank_adjoin_aeval_of_transcendental
    {K L : Type*} [Field K] [Field L] [Algebra K L]
    (s : L) (hs : Transcendental K s) (hgen : IntermediateField.adjoin K ({s} : Set L) = ⊤)
    (p : K[X]) (hp : 0 < p.natDegree) :
    Module.finrank ↥(IntermediateField.adjoin K ({Polynomial.aeval s p} : Set L)) L = p.natDegree := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_finrank_adjoin_aeval_of_transcendental.solution

end
