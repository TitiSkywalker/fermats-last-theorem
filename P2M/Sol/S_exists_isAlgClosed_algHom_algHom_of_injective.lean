import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_exists_isAlgClosed_algHom_algHom_of_injective

set_option autoImplicit false

open TensorProduct

theorem solution
    (D : Type) [CommRing D] [IsDomain D]
    (E₁ E₂ : Type) [Field E₁] [Field E₂] [Algebra D E₁] [Algebra D E₂]
    (h₁ : Function.Injective (algebraMap D E₁)) (h₂ : Function.Injective (algebraMap D E₂)) :
    ∃ (Ω' : Type) (_ : Field Ω') (_ : IsAlgClosed Ω') (_ : Algebra D Ω'),
      Nonempty (E₁ →ₐ[D] Ω') ∧ Nonempty (E₂ →ₐ[D] Ω') := by
  classical
  let F := FractionRing D

  letI alg₁ : Algebra F E₁ := (IsFractionRing.lift (K := F) h₁).toAlgebra
  letI alg₂ : Algebra F E₂ := (IsFractionRing.lift (K := F) h₂).toAlgebra
  haveI st₁ : IsScalarTower D F E₁ := IsScalarTower.of_algebraMap_eq (fun d => by
    show algebraMap D E₁ d = IsFractionRing.lift h₁ (algebraMap D F d)
    rw [IsFractionRing.lift_algebraMap])
  haveI st₂ : IsScalarTower D F E₂ := IsScalarTower.of_algebraMap_eq (fun d => by
    show algebraMap D E₂ d = IsFractionRing.lift h₂ (algebraMap D F d)
    rw [IsFractionRing.lift_algebraMap])

  let T := E₁ ⊗[F] E₂
  haveI : Nontrivial T := inferInstance
  obtain ⟨m, hm⟩ := Ideal.exists_maximal T
  let Ω₀ := T ⧸ m
  letI : Field Ω₀ := Ideal.Quotient.field m
  let Ω' := AlgebraicClosure Ω₀

  letI algT : Algebra D T := ((algebraMap F T).comp (algebraMap D F)).toAlgebra
  let toΩ : T →+* Ω' := (algebraMap Ω₀ Ω').comp (Ideal.Quotient.mk m)
  letI algΩ : Algebra D Ω' := (toΩ.comp (algebraMap D T)).toAlgebra
  refine ⟨Ω', inferInstance, inferInstance, algΩ, ⟨?_⟩, ⟨?_⟩⟩
  · refine { toRingHom := toΩ.comp (Algebra.TensorProduct.includeLeft (R := F) (S := F) (A := E₁) (B := E₂)).toRingHom,
             commutes' := fun d => ?_ }
    show toΩ (Algebra.TensorProduct.includeLeft (R := F) (S := F) (algebraMap D E₁ d)) = toΩ (algebraMap F T (algebraMap D F d))
    congr 1
    rw [IsScalarTower.algebraMap_apply D F E₁, AlgHom.commutes]
  · refine { toRingHom := toΩ.comp (Algebra.TensorProduct.includeRight (R := F) (A := E₁) (B := E₂)).toRingHom,
             commutes' := fun d => ?_ }
    show toΩ (Algebra.TensorProduct.includeRight (R := F) (A := E₁) (algebraMap D E₂ d)) = toΩ (algebraMap F T (algebraMap D F d))
    congr 1
    rw [IsScalarTower.algebraMap_apply D F E₂, AlgHom.commutes]

end S_exists_isAlgClosed_algHom_algHom_of_injective
end P2MW

-- merged from Theorems/Thm_exists_isAlgClosed_algHom_algHom_of_injective.lean
section
set_option autoImplicit false

theorem exists_isAlgClosed_algHom_algHom_of_injective
    (D : Type) [CommRing D] [IsDomain D]
    (E₁ E₂ : Type) [Field E₁] [Field E₂] [Algebra D E₁] [Algebra D E₂]
    (h₁ : Function.Injective (algebraMap D E₁)) (h₂ : Function.Injective (algebraMap D E₂)) :
    ∃ (Ω' : Type) (_ : Field Ω') (_ : IsAlgClosed Ω') (_ : Algebra D Ω'),
      Nonempty (E₁ →ₐ[D] Ω') ∧ Nonempty (E₂ →ₐ[D] Ω') := by p2m_exact_reverting @_root_.P2MW.S_exists_isAlgClosed_algHom_algHom_of_injective.solution

end
