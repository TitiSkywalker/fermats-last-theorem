import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_ramificationIdx_under_eq_one_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer

set_option autoImplicit false

universe u

open scoped Pointwise

theorem solution
    {A : Type u} {B : Type u} {C : Type u}
    [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B] [CommRing C] [IsDedekindDomain C]
    [Algebra A C] [Module.Finite A C] [Module.IsTorsionFree A C]
    [Algebra A B] [Algebra B C] [IsScalarTower A B C] [Module.Finite B C] [Module.IsTorsionFree B C]
    (G : Type u) [Group G] [Finite G] [MulSemiringAction G C] [IsGaloisGroup G A C]
    (p : Ideal A) [p.IsMaximal] (hp : p ≠ ⊥) (P : Ideal C) [P.IsMaximal] [P.LiesOver p]
    [IsGaloisGroup ↥(MulAction.stabilizer G P) B C] :
    Ideal.ramificationIdx' p (P.under B) = 1 ∧ Ideal.inertiaDeg' p (P.under B) = 1 := by
  classical
  set q : Ideal B := P.under B with hq
  have hinjAC : Function.Injective (algebraMap A C) := FaithfulSMul.algebraMap_injective A C
  have hinjBC : Function.Injective (algebraMap B C) := FaithfulSMul.algebraMap_injective B C
  have hinjAB : Function.Injective (algebraMap A B) := by
    intro a b h
    apply hinjAC
    rw [IsScalarTower.algebraMap_apply A B C, IsScalarTower.algebraMap_apply A B C, h]

  haveI : Algebra.IsIntegral B C := Algebra.IsIntegral.of_finite B C
  haveI hqmax : q.IsMaximal := Ideal.IsMaximal.under B P
  haveI : P.LiesOver q := ⟨rfl⟩
  haveI : q.LiesOver p := by
    constructor
    rw [hq, Ideal.under_under]
    exact Ideal.LiesOver.over
  have hq0 : q ≠ ⊥ := by
    intro h0
    apply hp
    have : q.under A = p := (Ideal.LiesOver.over (p := p) (P := q)).symm
    rw [← this, h0]
    exact Ideal.comap_bot_of_injective _ hinjAB

  have h1 := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn p C G
  rw [Ideal.ramificationIdxIn_eq_ramificationIdx p P G, Ideal.inertiaDegIn_eq_inertiaDeg p P G,
    ← Algebra.IsInvariant.orbit_eq_primesOver A C G p P, ← MulAction.index_stabilizer] at h1
  rw [← Ideal.ramificationIdx'_eq_ramificationIdx (p := p) (q := P) hp,
    ← Ideal.inertiaDeg'_eq_inertiaDeg (p := p) (q := P)] at h1
  have hD1 : Ideal.ramificationIdx' p P * Ideal.inertiaDeg' p P = Nat.card ↥(MulAction.stabilizer G P) := by
    have hidx := (MulAction.stabilizer G P).index_mul_card
    have hne : (MulAction.stabilizer G P).index ≠ 0 := Subgroup.index_ne_zero_of_finite
    apply Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hne)
    rw [h1, hidx]

  have hPO : q.primesOver C = {P} := by
    apply Set.eq_singleton_iff_unique_mem.mpr
    refine ⟨⟨inferInstance, inferInstance⟩, ?_⟩
    intro Q hQ
    haveI := hQ.1
    haveI := hQ.2
    obtain ⟨σ, hσ⟩ := Ideal.exists_smul_eq_of_isGaloisGroup q P Q ↥(MulAction.stabilizer G P)
    rw [← hσ]
    show ((σ : G) • P) = P
    exact σ.2
  have h2 := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn q C ↥(MulAction.stabilizer G P)
  rw [Ideal.ramificationIdxIn_eq_ramificationIdx q P ↥(MulAction.stabilizer G P),
    Ideal.inertiaDegIn_eq_inertiaDeg q P ↥(MulAction.stabilizer G P), hPO, Set.ncard_singleton, one_mul] at h2
  rw [← Ideal.ramificationIdx'_eq_ramificationIdx (p := q) (q := P) hq0,
    ← Ideal.inertiaDeg'_eq_inertiaDeg (p := q) (q := P)] at h2

  have he := Ideal.ramificationIdx_algebra_tower (p := p) (P := q) (Q := P)
    (by rw [Ne, Ideal.map_eq_bot_iff_of_injective hinjBC]; exact hq0)
    (by rw [Ne, Ideal.map_eq_bot_iff_of_injective hinjAC]; exact hp)
    (Ideal.map_le_iff_le_comap.mpr le_rfl)
  have hf := Ideal.inertiaDeg_algebra_tower p q P

  have hne : Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P ≠ 0 := by
    rw [h2]; exact Nat.card_pos.ne'
  have h3 : Ideal.ramificationIdx' p P * Ideal.inertiaDeg' p P =
      Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P := hD1.trans h2.symm
  rw [he, hf] at h3
  have hprod : (Ideal.ramificationIdx' p q * Ideal.inertiaDeg' p q) *
      (Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P) =
      1 * (Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P) := by
    calc (Ideal.ramificationIdx' p q * Ideal.inertiaDeg' p q) * (Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P)
        = (Ideal.ramificationIdx' p q * Ideal.ramificationIdx' q P) * (Ideal.inertiaDeg' p q * Ideal.inertiaDeg' q P) := by ring
      _ = 1 * (Ideal.ramificationIdx' q P * Ideal.inertiaDeg' q P) := by rw [h3, one_mul]
  have h11 := Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hne) hprod
  exact ⟨Nat.eq_one_of_mul_eq_one_right h11, Nat.eq_one_of_mul_eq_one_left h11⟩

end S_Ideal_ramificationIdx_under_eq_one_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer
end P2MW

-- merged from Theorems/Thm_Ideal_ramificationIdx_under_eq_one_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer.lean
section
set_option autoImplicit false

universe u

open scoped Pointwise

theorem Ideal.ramificationIdx_under_eq_one_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer
    {A : Type u} {B : Type u} {C : Type u}
    [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B] [CommRing C] [IsDedekindDomain C]
    [Algebra A C] [Module.Finite A C] [Module.IsTorsionFree A C]
    [Algebra A B] [Algebra B C] [IsScalarTower A B C] [Module.Finite B C] [Module.IsTorsionFree B C]
    (G : Type u) [Group G] [Finite G] [MulSemiringAction G C] [IsGaloisGroup G A C]
    (p : Ideal A) [p.IsMaximal] (hp : p ≠ ⊥) (P : Ideal C) [P.IsMaximal] [P.LiesOver p]
    [IsGaloisGroup ↥(MulAction.stabilizer G P) B C] :
    Ideal.ramificationIdx' p (P.under B) = 1 ∧ Ideal.inertiaDeg' p (P.under B) = 1 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_ramificationIdx_under_eq_one_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer.solution

end
