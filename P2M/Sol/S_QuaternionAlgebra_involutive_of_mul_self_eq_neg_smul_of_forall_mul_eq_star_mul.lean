import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul

set_option autoImplicit false

p2m_open "QuaternionAlgebra P2MW.S_QuaternionAlgebra_involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul.QuaternionAlgebra"
open scoped Quaternion

universe u v

namespace QuaternionAlgebra
p2m_export "QuaternionAlgebra" "star_smul re imI_mul imJ_smul re_smul imI_one imK_mul re_one imK imK_smul imJ_one re_mul imI_smul imK_one imJ imI imJ_mul star_eq_neg"
namespace TwistedConjSol
p2m_open "QuaternionAlgebra"

variable {R : Type u} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem re_eq_zero_of_mul_self {a b : R} (t : ℍ[R, a, b]) {c : R} (hc : 0 < c)
    (ht2 : t * t = (-c) • (1 : ℍ[R, a, b])) : t.re = 0 := by
  by_contra hre
  have h1 := congrArg QuaternionAlgebra.re ht2
  have h2 := congrArg QuaternionAlgebra.imI ht2
  have h3 := congrArg QuaternionAlgebra.imJ ht2
  have h4 := congrArg QuaternionAlgebra.imK ht2
  simp only [QuaternionAlgebra.re_mul, QuaternionAlgebra.imI_mul, QuaternionAlgebra.imJ_mul, QuaternionAlgebra.imK_mul,
    QuaternionAlgebra.re_smul, QuaternionAlgebra.imI_smul, QuaternionAlgebra.imJ_smul, QuaternionAlgebra.imK_smul,
    QuaternionAlgebra.re_one, QuaternionAlgebra.imI_one, QuaternionAlgebra.imJ_one, QuaternionAlgebra.imK_one,
    zero_mul, mul_zero, add_zero, smul_eq_mul, mul_one] at h1 h2 h3 h4
  have hI : t.imI = 0 := by
    have : 2 * t.re * t.imI = 0 := by linear_combination h2
    simpa [hre] using this
  have hJ : t.imJ = 0 := by
    have : 2 * t.re * t.imJ = 0 := by linear_combination h3
    simpa [hre] using this
  have hK : t.imK = 0 := by
    have : 2 * t.re * t.imK = 0 := by linear_combination h4
    simpa [hre] using this
  rw [hI, hJ, hK] at h1
  nlinarith [mul_self_nonneg t.re]

theorem star_eq_neg_of_mul_self {a b : R} (t : ℍ[R, a, b]) {c : R} (hc : 0 < c)
    (ht2 : t * t = (-c) • (1 : ℍ[R, a, b])) : star t = -t :=
  QuaternionAlgebra.star_eq_neg.mpr (re_eq_zero_of_mul_self t hc ht2)

end QuaternionAlgebra.TwistedConjSol

open QuaternionAlgebra.TwistedConjSol in
theorem solution
    {R : Type u} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {a b c : R} (hc : 0 < c)
    (t : ℍ[R, a, b]) (ht : t * t = (-c) • (1 : ℍ[R, a, b]))
    {I : Type v} (e : I → ℍ[R, a, b]) (he : Function.Injective e)
    (σ : I → I) (hσ : ∀ d : I, t * e (σ d) = star (e d) * t) :
    Function.Involutive σ := by
  have hc0 : (c : R) ≠ 0 := hc.ne'

  set u : ℍ[R, a, b] := -((c⁻¹ : R) • t) with hu
  have htu : t * u = 1 := by
    rw [hu, mul_neg, mul_smul_comm, ht, smul_smul, mul_neg, inv_mul_cancel₀ hc0, neg_smul, neg_neg, one_smul]
  have hut : u * t = 1 := by
    rw [hu, neg_mul, smul_mul_assoc, ht, smul_smul, mul_neg, inv_mul_cancel₀ hc0, neg_smul, neg_neg, one_smul]
  have hstar_t : star t = -t := star_eq_neg_of_mul_self t hc ht
  have hstar_u : star u = -u := by
    rw [hu, star_neg, QuaternionAlgebra.star_smul, hstar_t, smul_neg]

  have hform : ∀ d : I, e (σ d) = u * star (e d) * t := by
    intro d
    have := congrArg (u * ·) (hσ d)
    simpa [← mul_assoc, hut] using this
  intro d
  apply he
  rw [hform, hform, star_mul, star_mul, hstar_u, hstar_t, star_star]
  have : u * (-t * (e d * -u)) * t = (u * t) * e d * (u * t) := by noncomm_ring
  rw [this, hut, one_mul, mul_one]

end S_QuaternionAlgebra_involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul.lean
section
set_option autoImplicit false

open QuaternionAlgebra
open scoped Quaternion

universe u v

theorem QuaternionAlgebra.involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul
    {R : Type u} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {a b c : R} (hc : 0 < c)
    (t : ℍ[R, a, b]) (ht : t * t = (-c) • (1 : ℍ[R, a, b]))
    {I : Type v} (e : I → ℍ[R, a, b]) (he : Function.Injective e)
    (σ : I → I) (hσ : ∀ d : I, t * e (σ d) = star (e d) * t) :
    Function.Involutive σ := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_involutive_of_mul_self_eq_neg_smul_of_forall_mul_eq_star_mul.solution

end
