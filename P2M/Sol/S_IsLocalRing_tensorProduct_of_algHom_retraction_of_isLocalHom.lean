import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Quotient.Index
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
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

namespace P2MW.S_IsLocalRing_tensorProduct_of_algHom_retraction_of_isLocalHom

open scoped TensorProduct
open IsLocalRing

theorem solution
    (R : Type*) [CommRing R] [IsLocalRing R]
    (A : Type*) [CommRing A] [Algebra R A] [IsLocalRing A] [Module.Finite R A]
    (ε : A →ₐ[R] R)
    (O : Type*) [CommRing O] [Algebra R O] [IsLocalRing O] [IsLocalHom (algebraMap R O)] :
    IsLocalRing (O ⊗[R] A) := by
  classical

  let φ : O ⊗[R] A →ₐ[O] O := Algebra.TensorProduct.lift (AlgHom.id O O)
      ((Algebra.ofId R O).comp ε) (fun _ _ => Commute.all _ _)
  haveI : Nontrivial (O ⊗[R] A) := φ.toRingHom.domain_nontrivial

  have h1 : ∀ N : Ideal (O ⊗[R] A), N.IsMaximal →
      (maximalIdeal O).map (algebraMap O (O ⊗[R] A)) ≤ N := by
    intro N hN
    rw [Ideal.map_le_iff_le_comap]
    haveI := hN
    exact (eq_maximalIdeal
      (Ideal.isMaximal_comap_of_isIntegral_of_isMaximal (R := O) N)).symm.le

  have hεloc : ∀ a : A, ε a = 0 → a ∈ maximalIdeal A := by
    intro a ha hu
    exact not_isUnit_zero (ha ▸ hu.map ε)
  let I : Ideal A := (maximalIdeal R).map (algebraMap R A)
  haveI : IsArtinianRing (A ⧸ I) :=
    letI : Field (R ⧸ maximalIdeal R) := Ideal.Quotient.field (maximalIdeal R)
    haveI : Module.Finite (R ⧸ maximalIdeal R) (A ⧸ I) :=
      Module.Finite.of_restrictScalars_finite R _ _
    IsArtinianRing.of_finite (R ⧸ maximalIdeal R) (A ⧸ I)
  obtain ⟨n, hn⟩ := exists_maximalIdeal_pow_le_of_isArtinianRing_quotient I

  have hRO : (algebraMap R (O ⊗[R] A)) = (algebraMap O (O ⊗[R] A)).comp (algebraMap R O) :=
    IsScalarTower.algebraMap_eq R O (O ⊗[R] A)
  have h2 : ∀ a : A, ε a = 0 → (1 : O) ⊗ₜ[R] a ∈ (⊥ : Ideal (O ⊗[R] A)).jacobson := by
    intro a ha
    rw [Ideal.jacobson, Submodule.mem_sInf]
    rintro N ⟨-, hN⟩
    have han : a ^ n ∈ I := hn (Ideal.pow_mem_pow (hεloc a ha) n)
    have hmem : (Algebra.TensorProduct.includeRight : A →ₐ[R] O ⊗[R] A) (a ^ n) ∈
        I.map (Algebra.TensorProduct.includeRight : A →ₐ[R] O ⊗[R] A) :=
      Ideal.mem_map_of_mem _ han
    have hle : I.map (Algebra.TensorProduct.includeRight : A →ₐ[R] O ⊗[R] A) ≤
        (maximalIdeal O).map (algebraMap O (O ⊗[R] A)) := by
      rw [← Ideal.map_coe Algebra.TensorProduct.includeRight, Ideal.map_map,
        AlgHom.comp_algebraMap, hRO, ← Ideal.map_map]
      exact Ideal.map_mono (map_maximalIdeal_le _)
    have : ((1 : O) ⊗ₜ[R] a) ^ n ∈ N := by
      rw [Algebra.TensorProduct.tmul_pow, one_pow]
      exact h1 N hN (hle hmem)
    exact hN.isPrime.mem_of_pow_mem n this
  have h3 : ∀ o ∈ maximalIdeal O,
      algebraMap O (O ⊗[R] A) o ∈ (⊥ : Ideal (O ⊗[R] A)).jacobson := by
    intro o ho
    rw [Ideal.jacobson, Submodule.mem_sInf]
    rintro N ⟨-, hN⟩
    exact h1 N hN (Ideal.mem_map_of_mem _ ho)

  have e1 : ∀ o : O, algebraMap O (O ⊗[R] A) o = o ⊗ₜ[R] 1 := fun o => by
    simp [Algebra.TensorProduct.algebraMap_apply]
  have h4 : ∀ x : O ⊗[R] A, ∃ o : O,
      x - algebraMap O (O ⊗[R] A) o ∈ (⊥ : Ideal (O ⊗[R] A)).jacobson := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => exact ⟨0, by simp⟩
    | tmul o a =>
      refine ⟨ε a • o, ?_⟩
      have : o ⊗ₜ[R] a - algebraMap O (O ⊗[R] A) (ε a • o) =
          (o ⊗ₜ[R] (1 : A)) * ((1 : O) ⊗ₜ[R] (a - ε a • (1 : A))) := by
        rw [e1, TensorProduct.smul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
          TensorProduct.tmul_sub]
      rw [this]
      exact Ideal.mul_mem_left _ _ (h2 _ (by simp))
    | add x y hx hy =>
      obtain ⟨o₁, h₁⟩ := hx
      obtain ⟨o₂, h₂⟩ := hy
      refine ⟨o₁ + o₂, ?_⟩
      rw [map_add, ← sub_add_sub_comm]
      exact add_mem h₁ h₂

  have key : ∀ (c j : O ⊗[R] A), IsUnit c → j ∈ (⊥ : Ideal (O ⊗[R] A)).jacobson →
      IsUnit (c + j) := by
    intro c j hc hj
    obtain ⟨w, hw⟩ := hc.exists_right_inv
    have hu := Ideal.mem_jacobson_bot.mp hj w
    have : c + j = c * (j * w + 1) := by
      calc c + j = c + j * (c * w) := by rw [hw, mul_one]
        _ = c * (j * w + 1) := by ring
    rw [this]
    exact hc.mul hu
  refine of_isUnit_or_isUnit_one_sub_self fun x => ?_
  obtain ⟨o, hj⟩ := h4 x
  rcases isUnit_or_isUnit_one_sub_self o with ho | ho
  · left
    have : x = algebraMap O (O ⊗[R] A) o + (x - algebraMap O (O ⊗[R] A) o) := by ring
    rw [this]
    exact key _ _ (ho.map _) hj
  · right
    have : 1 - x = algebraMap O (O ⊗[R] A) (1 - o) + -(x - algebraMap O (O ⊗[R] A) o) := by
      rw [map_sub, map_one]; ring
    rw [this]
    exact key _ _ (ho.map _) (neg_mem hj)

end S_IsLocalRing_tensorProduct_of_algHom_retraction_of_isLocalHom
end P2MW

-- merged from Theorems/Thm_IsLocalRing_tensorProduct_of_algHom_retraction_of_isLocalHom.lean
section
open scoped TensorProduct

theorem IsLocalRing.tensorProduct_of_algHom_retraction_of_isLocalHom
    (R : Type*) [CommRing R] [IsLocalRing R]
    (A : Type*) [CommRing A] [Algebra R A] [IsLocalRing A] [Module.Finite R A]
    (ε : A →ₐ[R] R)
    (O : Type*) [CommRing O] [Algebra R O] [IsLocalRing O] [IsLocalHom (algebraMap R O)] :
    IsLocalRing (O ⊗[R] A) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_tensorProduct_of_algHom_retraction_of_isLocalHom.solution

end
