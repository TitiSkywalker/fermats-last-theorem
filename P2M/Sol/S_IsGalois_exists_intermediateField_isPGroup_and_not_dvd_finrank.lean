import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.RatFunc.Valuation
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
import Mathlib.RingTheory.Adjoin.Polynomial.Bivariate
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsGalois_exists_intermediateField_isPGroup_and_not_dvd_finrank

set_option autoImplicit false

theorem solution
    (k K : Type*) [Field k] [Field K] [Algebra k K] [FiniteDimensional k K] [IsGalois k K]
    (p : ℕ) [Fact p.Prime] :
    ∃ E : IntermediateField k K, IsPGroup p (K ≃ₐ[↥E] K) ∧ ¬ p ∣ Module.finrank k ↥E := by

  obtain ⟨P⟩ := (Sylow.nonempty : Nonempty (Sylow p (K ≃ₐ[k] K)))
  refine ⟨IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K)), ?_, ?_⟩
  ·
    have hfix : (IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))).fixingSubgroup = (P : Subgroup (K ≃ₐ[k] K)) :=
      IntermediateField.fixingSubgroup_fixedField (P : Subgroup (K ≃ₐ[k] K))
    let e : ↥(P : Subgroup (K ≃ₐ[k] K)) ≃* (K ≃ₐ[↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K)))] K) :=
      (MulEquiv.subgroupCongr hfix.symm).trans
        (IntermediateField.fixingSubgroupEquiv (IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))))
    exact IsPGroup.of_surjective P.isPGroup' e.toMonoidHom e.surjective
  ·
    have hEK : Module.finrank ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))) K = Nat.card ↥(P : Subgroup (K ≃ₐ[k] K)) :=
      IntermediateField.finrank_fixedField_eq_card (P : Subgroup (K ≃ₐ[k] K))
    have htower := Module.finrank_mul_finrank k ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))) K
    have hG : Nat.card (K ≃ₐ[k] K) = Module.finrank k K := IsGalois.card_aut_eq_finrank k K
    have hPi := (P : Subgroup (K ≃ₐ[k] K)).card_mul_index
    have hcard : 0 < Nat.card ↥(P : Subgroup (K ≃ₐ[k] K)) := Nat.card_pos
    have hidx : Module.finrank k ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))) = (P : Subgroup (K ≃ₐ[k] K)).index := by
      apply Nat.eq_of_mul_eq_mul_left hcard
      calc Nat.card ↥(P : Subgroup (K ≃ₐ[k] K)) * Module.finrank k ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K)))
          = Module.finrank k ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))) *
              Module.finrank ↥(IntermediateField.fixedField (P : Subgroup (K ≃ₐ[k] K))) K := by rw [mul_comm, hEK]
        _ = Module.finrank k K := htower
        _ = Nat.card (K ≃ₐ[k] K) := hG.symm
        _ = Nat.card ↥(P : Subgroup (K ≃ₐ[k] K)) * (P : Subgroup (K ≃ₐ[k] K)).index := hPi.symm
    rw [hidx]
    exact P.not_dvd_index

end S_IsGalois_exists_intermediateField_isPGroup_and_not_dvd_finrank
end P2MW

-- merged from Theorems/Thm_IsGalois_exists_intermediateField_isPGroup_and_not_dvd_finrank.lean
section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

theorem IsGalois.exists_intermediateField_isPGroup_and_not_dvd_finrank
    (k K : Type*) [Field k] [Field K] [Algebra k K] [FiniteDimensional k K] [IsGalois k K]
    (p : ℕ) [Fact p.Prime] :
    ∃ E : IntermediateField k K, IsPGroup p (K ≃ₐ[↥E] K) ∧ ¬ p ∣ Module.finrank k ↥E := by p2m_exact_reverting @_root_.P2MW.S_IsGalois_exists_intermediateField_isPGroup_and_not_dvd_finrank.solution

end
