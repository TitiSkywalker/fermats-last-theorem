import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsGaloisGroup_finrank_eq_index_of_isFractionRing_fixedPoints

set_option autoImplicit false

open Module

namespace FracDegFixedAux

theorem finrank_eq_index_core
    (A B C : Type*) [CommRing A] [CommRing B] [CommRing C]
    [Algebra A B] [Algebra C B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
    (H : Subgroup G) [IsGaloisGroup H C B]
    (K E L : Type*) [Field K] [Field E] [Field L]
    [Algebra A K] [IsFractionRing A K] [Algebra C E] [IsFractionRing C E]
    [Algebra B L] [IsFractionRing B L]
    [Algebra K L] [Algebra E L] [Algebra K E] [IsScalarTower K E L]
    [Algebra A L] [IsScalarTower A K L] [IsScalarTower A B L]
    [Algebra C L] [IsScalarTower C E L] [IsScalarTower C B L]
    [MulSemiringAction G L] [SMulDistribClass G B L] :
    finrank K E = H.index := by
  haveI : IsGaloisGroup G K L := IsGaloisGroup.to_isFractionRing G A B K L
  haveI : SMulDistribClass H B L :=
    ⟨fun h b l => SMulDistribClass.smul_distrib_smul (h : G) b l⟩
  haveI : IsGaloisGroup H E L := IsGaloisGroup.to_isFractionRing H C B E L
  have hG := IsGaloisGroup.card_eq_finrank G K L
  have hH := IsGaloisGroup.card_eq_finrank H E L
  have htower := Module.finrank_mul_finrank K E L
  have hidx := H.card_mul_index
  have hpos : 0 < Nat.card H := Nat.card_pos
  have key : finrank K E * Nat.card H = H.index * Nat.card H := by
    rw [mul_comm H.index, hidx, hG, ← htower, hH]
  exact Nat.eq_of_mul_eq_mul_right hpos key

end FracDegFixedAux

theorem solution
    {A B : Type*} [CommRing A] [CommRing B] [IsDomain B] [Algebra A B] [FaithfulSMul A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
    (H : Subgroup G)
    (K E : Type*) [Field K] [Field E] [Algebra A K] [IsFractionRing A K]
    [Algebra (FixedPoints.subalgebra A B H) E] [IsFractionRing (FixedPoints.subalgebra A B H) E]
    [Algebra K E] [Algebra A E] [IsScalarTower A K E]
    [IsScalarTower A (FixedPoints.subalgebra A B H) E] :
    Module.finrank K E = H.index := by
  haveI hGB : FaithfulSMul G B := IsGaloisGroup.faithful A
  haveI : IsGaloisGroup H (FixedPoints.subalgebra A B H) B :=
    { faithful := inferInstance
      commutes := ⟨fun h c b => by
        rw [Algebra.smul_def, Algebra.smul_def, smul_mul',
          show h • algebraMap (FixedPoints.subalgebra A B H) B c
            = algebraMap (FixedPoints.subalgebra A B H) B c from c.2 h]⟩
      isInvariant := ⟨fun b hb => ⟨⟨b, hb⟩, rfl⟩⟩ }
  have hAL : Function.Injective (algebraMap A (FractionRing B)) := by
    rw [IsScalarTower.algebraMap_eq A B (FractionRing B)]
    exact (IsFractionRing.injective B (FractionRing B)).comp
      (FaithfulSMul.algebraMap_injective A B)
  have hCL : Function.Injective
      (algebraMap (FixedPoints.subalgebra A B H) (FractionRing B)) := by
    rw [IsScalarTower.algebraMap_eq (FixedPoints.subalgebra A B H) B (FractionRing B)]
    exact (IsFractionRing.injective B (FractionRing B)).comp Subtype.val_injective
  letI : Algebra K (FractionRing B) := (IsFractionRing.lift hAL).toAlgebra
  haveI : IsScalarTower A K (FractionRing B) :=
    IsScalarTower.of_algebraMap_eq fun a => (IsFractionRing.lift_algebraMap hAL a).symm
  letI : Algebra E (FractionRing B) := (IsFractionRing.lift hCL).toAlgebra
  haveI : IsScalarTower (FixedPoints.subalgebra A B H) E (FractionRing B) :=
    IsScalarTower.of_algebraMap_eq fun c => (IsFractionRing.lift_algebraMap hCL c).symm
  haveI : IsScalarTower K E (FractionRing B) := by
    refine IsScalarTower.of_algebraMap_eq' (IsFractionRing.ringHom_ext (A := A) fun a => ?_)
    change IsFractionRing.lift hAL (algebraMap A K a)
      = IsFractionRing.lift hCL (algebraMap K E (algebraMap A K a))
    rw [IsFractionRing.lift_algebraMap, ← IsScalarTower.algebraMap_apply A K E,
      IsScalarTower.algebraMap_apply A (FixedPoints.subalgebra A B H) E,
      IsFractionRing.lift_algebraMap, IsScalarTower.algebraMap_apply A B (FractionRing B),
      IsScalarTower.algebraMap_apply (FixedPoints.subalgebra A B H) B (FractionRing B),
      ← IsScalarTower.algebraMap_apply A (FixedPoints.subalgebra A B H) B]
  letI : MulSemiringAction G (FractionRing B) :=
    IsFractionRing.mulSemiringAction G B (FractionRing B)
  haveI : SMulDistribClass G B (FractionRing B) :=
    IsFractionRing.smulDistribClass G B (FractionRing B)
  exact FracDegFixedAux.finrank_eq_index_core A B (FixedPoints.subalgebra A B H) G H K E
    (FractionRing B)

end S_IsGaloisGroup_finrank_eq_index_of_isFractionRing_fixedPoints
end P2MW

-- merged from Theorems/Thm_IsGaloisGroup_finrank_eq_index_of_isFractionRing_fixedPoints.lean
section
set_option autoImplicit false

theorem IsGaloisGroup.finrank_eq_index_of_isFractionRing_fixedPoints
    {A B : Type*} [CommRing A] [CommRing B] [IsDomain B] [Algebra A B] [FaithfulSMul A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
    (H : Subgroup G)
    (K E : Type*) [Field K] [Field E] [Algebra A K] [IsFractionRing A K]
    [Algebra (FixedPoints.subalgebra A B H) E] [IsFractionRing (FixedPoints.subalgebra A B H) E]
    [Algebra K E] [Algebra A E] [IsScalarTower A K E]
    [IsScalarTower A (FixedPoints.subalgebra A B H) E] :
    Module.finrank K E = H.index := by p2m_exact_reverting @_root_.P2MW.S_IsGaloisGroup_finrank_eq_index_of_isFractionRing_fixedPoints.solution

end
