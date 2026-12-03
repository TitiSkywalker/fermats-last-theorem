import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm

set_option autoImplicit false

p2m_open "NumberField P2MW.S_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm.NumberField NumberField.InfinitePlace NumberField.mixedEmbedding P2MW.S_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm.NumberField.mixedEmbedding"

namespace NumberField
p2m_export "NumberField" "mixedEmbedding.norm_apply mixedEmbedding mixedEmbedding.mixedSpace InfinitePlace mixedEmbedding.norm"
namespace mixedEmbedding
p2m_export "NumberField.mixedEmbedding" "normAtPlace mixedSpace normAtPlace_apply_of_isReal normAtPlace_apply_of_isComplex"
namespace AbsNorm
p2m_open "NumberField.mixedEmbedding NumberField"

theorem norm_prod {R A B : Type*} [CommRing R] [CommRing A] [CommRing B] [Algebra R A] [Algebra R B]
    [Module.Free R A] [Module.Free R B] [Module.Finite R A] [Module.Finite R B] (x : A × B) :
    Algebra.norm R x = Algebra.norm R x.1 * Algebra.norm R x.2 := by
  rw [Algebra.norm_apply, Algebra.norm_apply, Algebra.norm_apply]
  have h : (Algebra.lmul R (A × B) x : A × B →ₗ[R] A × B) =
      LinearMap.prodMap (Algebra.lmul R A x.1) (Algebra.lmul R B x.2) := by
    apply LinearMap.ext
    intro y
    rfl
  rw [h, LinearMap.det_prodMap]

theorem norm_pi {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] [Module.Free R A] [Module.Finite R A]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (x : ι → A) :
    Algebra.norm R x = ∏ i, Algebra.norm R (x i) := by
  rw [Algebra.norm_apply]
  have h : (Algebra.lmul R (ι → A) x : (ι → A) →ₗ[R] (ι → A)) =
      LinearMap.pi fun i => (Algebra.lmul R A (x i) : A →ₗ[R] A) ∘ₗ LinearMap.proj i := by
    apply LinearMap.ext
    intro y
    funext i
    rfl
  rw [h, LinearMap.det_pi]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [Algebra.norm_apply]

theorem main (K : Type) [Field K] [NumberField K] (x : mixedSpace K) :
    |Algebra.norm ℝ x| = mixedEmbedding.norm x := by
  classical
  rw [norm_prod, norm_pi, norm_pi, abs_mul, Finset.abs_prod, Finset.abs_prod]
  have h1 : ∀ w : {w : InfinitePlace K // w.IsReal}, |Algebra.norm ℝ (x.1 w)| = ‖x.1 w‖ := by
    intro w
    rw [Algebra.norm_self]
    rfl
  have h2 : ∀ w : {w : InfinitePlace K // w.IsComplex}, |Algebra.norm ℝ (x.2 w)| = ‖x.2 w‖ ^ 2 := by
    intro w
    rw [Algebra.norm_complex_apply, Complex.normSq_eq_norm_sq, abs_of_nonneg (sq_nonneg _)]
  simp_rw [h1, h2]

  rw [mixedEmbedding.norm_apply, ← Fintype.prod_subtype_mul_prod_subtype (fun w : InfinitePlace K => w.IsReal)]
  congr 1
  · refine Finset.prod_congr rfl fun w _ => ?_
    rw [normAtPlace_apply_of_isReal w.prop, mult, if_pos w.prop, pow_one]
  · rw [← (Equiv.subtypeEquivRight (fun w : InfinitePlace K => not_isReal_iff_isComplex)).prod_comp]
    refine Finset.prod_congr rfl fun w _ => ?_
    have hw' : ¬ (w : InfinitePlace K).IsReal := w.prop
    have hw : (w : InfinitePlace K).IsComplex := not_isReal_iff_isComplex.mp hw'
    show ‖x.2 (Equiv.subtypeEquivRight (fun w : InfinitePlace K => not_isReal_iff_isComplex) w)‖ ^ 2 =
      normAtPlace (w : InfinitePlace K) x ^ mult (w : InfinitePlace K)
    rw [normAtPlace_apply_of_isComplex hw, mult, if_neg hw']
    rfl

end NumberField.mixedEmbedding.AbsNorm

theorem solution (K : Type) [Field K] [NumberField K] (x : mixedEmbedding.mixedSpace K) :
    |Algebra.norm ℝ x| = mixedEmbedding.norm x :=
  NumberField.mixedEmbedding.AbsNorm.main K x

end S_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm.lean
section
set_option autoImplicit false

open NumberField

theorem NumberField.mixedEmbedding.abs_algebraNorm_eq_norm
    (K : Type) [Field K] [NumberField K] (x : mixedEmbedding.mixedSpace K) :
    |Algebra.norm ℝ x| = mixedEmbedding.norm x := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_abs_algebraNorm_eq_norm.solution

end
