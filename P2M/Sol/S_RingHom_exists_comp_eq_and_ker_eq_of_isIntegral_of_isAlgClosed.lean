import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_exists_comp_eq_and_ker_eq_of_isIntegral_of_isAlgClosed

set_option autoImplicit false

theorem solution
    {B₁ B Ω : Type*} [CommRing B₁] [CommRing B] [Field Ω] [IsAlgClosed Ω]
    (f : B₁ →+* B) (hf : f.IsIntegral)
    (φ₁ : B₁ →+* Ω) (y : Ideal B) [y.IsPrime]
    (hy : y.comap f = RingHom.ker φ₁) :
    ∃ φ : B →+* Ω, φ.comp f = φ₁ ∧ RingHom.ker φ = y := by
  letI : Algebra B₁ B := f.toAlgebra
  haveI : Algebra.IsIntegral B₁ B := ⟨hf⟩

  set P : Ideal B₁ := y.comap (algebraMap B₁ B) with hPdef
  have hPy : P = RingHom.ker φ₁ := hy
  haveI : IsDomain (B ⧸ y) := Ideal.Quotient.isDomain y
  haveI : IsDomain (B₁ ⧸ P) := Ideal.Quotient.isDomain P
  haveI : Algebra.IsIntegral (B₁ ⧸ P) (B ⧸ y) := Algebra.IsIntegral.quotient
  haveI : Module.IsTorsionFree (B₁ ⧸ P) (B ⧸ y) :=
    Module.isTorsionFree_iff_algebraMap_injective.mpr Ideal.algebraMap_quotient_injective

  have hP : ∀ a : B₁, a ∈ P → φ₁ a = 0 := fun a ha => by
    rw [hPy] at ha
    exact RingHom.mem_ker.mp ha
  let ψ : B₁ ⧸ P →+* Ω := Ideal.Quotient.lift P φ₁ hP
  have hψinj : Function.Injective ψ := by
    rw [RingHom.injective_iff_ker_eq_bot, Ideal.ker_quotient_lift, ← hPy]
    exact Ideal.map_quotient_self P
  letI : Algebra (B₁ ⧸ P) Ω := ψ.toAlgebra
  haveI : Module.IsTorsionFree (B₁ ⧸ P) Ω := Module.isTorsionFree_iff_algebraMap_injective.mpr hψinj

  let Φ : (B ⧸ y) →ₐ[B₁ ⧸ P] Ω := IsAlgClosed.lift

  have hΦinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    have hker : RingHom.ker (Φ : (B ⧸ y) →+* Ω) = ⊥ := by
      refine Ideal.eq_bot_of_comap_eq_bot (R := B₁ ⧸ P) ?_
      ext r
      rw [Ideal.mem_comap, RingHom.mem_ker, Ideal.mem_bot]
      show Φ (algebraMap (B₁ ⧸ P) (B ⧸ y) r) = 0 ↔ r = 0
      rw [Φ.commutes, RingHom.algebraMap_toAlgebra, map_eq_zero_iff ψ hψinj]
    have : x ∈ RingHom.ker (Φ : (B ⧸ y) →+* Ω) := (RingHom.mem_ker).mpr hx
    rw [hker] at this
    exact (Submodule.mem_bot _).mp this
  refine ⟨(Φ : (B ⧸ y) →+* Ω).comp (Ideal.Quotient.mk y), ?_, ?_⟩
  · ext b
    show Φ (Ideal.Quotient.mk y (f b)) = φ₁ b
    have : Ideal.Quotient.mk y (f b) = algebraMap (B₁ ⧸ P) (B ⧸ y) (Ideal.Quotient.mk P b) := rfl
    rw [this, Φ.commutes]
    show ψ (Ideal.Quotient.mk P b) = φ₁ b
    exact Ideal.Quotient.lift_mk P φ₁ hP
  · ext b
    rw [RingHom.mem_ker, RingHom.comp_apply]
    show Φ (Ideal.Quotient.mk y b) = 0 ↔ b ∈ y
    rw [map_eq_zero_iff _ hΦinj, Ideal.Quotient.eq_zero_iff_mem]

end S_RingHom_exists_comp_eq_and_ker_eq_of_isIntegral_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_RingHom_exists_comp_eq_and_ker_eq_of_isIntegral_of_isAlgClosed.lean
section
set_option autoImplicit false

theorem RingHom.exists_comp_eq_and_ker_eq_of_isIntegral_of_isAlgClosed
    {B₁ B Ω : Type*} [CommRing B₁] [CommRing B] [Field Ω] [IsAlgClosed Ω]
    (f : B₁ →+* B) (hf : f.IsIntegral)
    (φ₁ : B₁ →+* Ω) (y : Ideal B) [y.IsPrime]
    (hy : y.comap f = RingHom.ker φ₁) :
    ∃ φ : B →+* Ω, φ.comp f = φ₁ ∧ RingHom.ker φ = y := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_comp_eq_and_ker_eq_of_isIntegral_of_isAlgClosed.solution

end
