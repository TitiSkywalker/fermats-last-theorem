import Mathlib.RingTheory.Jacobson.Ring
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.RingTheory.Finiteness.Quotient
import P2M.Util
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Lie.OfAssociative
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
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup

namespace P2MW.S_IsLocalRing_exists_algHom_residueField_ker_eq_of_isMaximal_of_finiteType

set_option autoImplicit false

universe u v

open IsLocalRing

theorem solution
    {A : Type u} [CommRing A] [IsLocalRing A] [IsAlgClosed (ResidueField A)]
    {C : Type v} [CommRing C] [Algebra A C] [Algebra.FiniteType A C]
    (y : Ideal C) [y.IsMaximal] (hy : (maximalIdeal A).map (algebraMap A C) ≤ y) :
    ∃ ψ : C →ₐ[A] ResidueField A, RingHom.ker ψ.toRingHom = y := by
  classical
  letI : Field (C ⧸ y) := Ideal.Quotient.field y

  have hker : ∀ a ∈ maximalIdeal A, ((Ideal.Quotient.mk y).comp (algebraMap A C)) a = 0 := by
    intro a ha
    rw [RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]
    exact hy (Ideal.mem_map_of_mem _ ha)
  let f : ResidueField A →+* C ⧸ y := Ideal.Quotient.lift (maximalIdeal A) ((Ideal.Quotient.mk y).comp (algebraMap A C)) hker
  have hf : ∀ a : A, f (residue A a) = Ideal.Quotient.mk y (algebraMap A C a) := fun a => rfl
  letI : Algebra (ResidueField A) (C ⧸ y) := f.toAlgebra
  haveI : IsScalarTower A (ResidueField A) (C ⧸ y) :=
    IsScalarTower.of_algebraMap_eq (fun a => (hf a).symm)

  haveI : Algebra.FiniteType A (C ⧸ y) :=
    (‹Algebra.FiniteType A C›).of_surjective (Ideal.Quotient.mkₐ A y) (Ideal.Quotient.mkₐ_surjective A y)
  haveI : Algebra.FiniteType (ResidueField A) (C ⧸ y) :=
    Algebra.FiniteType.of_restrictScalars_finiteType A (ResidueField A) (C ⧸ y)
  haveI : Module.Finite (ResidueField A) (C ⧸ y) := finite_of_finite_type_of_isJacobsonRing (ResidueField A) (C ⧸ y)
  haveI : Algebra.IsIntegral (ResidueField A) (C ⧸ y) := Algebra.IsIntegral.of_finite (ResidueField A) (C ⧸ y)

  have hbij : Function.Bijective (algebraMap (ResidueField A) (C ⧸ y)) :=
    IsAlgClosed.algebraMap_bijective_of_isIntegral (k := ResidueField A) (K := C ⧸ y)
  let e : ResidueField A ≃+* C ⧸ y := RingEquiv.ofBijective (algebraMap (ResidueField A) (C ⧸ y)) hbij
  have he : ∀ k : ResidueField A, e k = algebraMap (ResidueField A) (C ⧸ y) k := fun _ => rfl

  let ψ₀ : C →+* ResidueField A := e.symm.toRingHom.comp (Ideal.Quotient.mk y)
  have hψ₀ : ∀ c : C, e (ψ₀ c) = Ideal.Quotient.mk y c := fun c => e.apply_symm_apply _
  have hcomm : ∀ a : A, ψ₀ (algebraMap A C a) = algebraMap A (ResidueField A) a := by
    intro a
    apply e.injective
    rw [hψ₀, he]
    show Ideal.Quotient.mk y (algebraMap A C a) = f (algebraMap A (ResidueField A) a)
    exact (hf a).symm
  refine ⟨⟨ψ₀, hcomm⟩, ?_⟩
  ext c
  rw [RingHom.mem_ker]
  show ψ₀ c = 0 ↔ c ∈ y
  rw [← Ideal.Quotient.eq_zero_iff_mem, ← hψ₀, map_eq_zero_iff _ e.injective]

end S_IsLocalRing_exists_algHom_residueField_ker_eq_of_isMaximal_of_finiteType
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_algHom_residueField_ker_eq_of_isMaximal_of_finiteType.lean
section
set_option autoImplicit false

universe u v

open IsLocalRing

theorem IsLocalRing.exists_algHom_residueField_ker_eq_of_isMaximal_of_finiteType
    {A : Type u} [CommRing A] [IsLocalRing A] [IsAlgClosed (ResidueField A)]
    {C : Type v} [CommRing C] [Algebra A C] [Algebra.FiniteType A C]
    (y : Ideal C) [y.IsMaximal] (hy : (maximalIdeal A).map (algebraMap A C) ≤ y) :
    ∃ ψ : C →ₐ[A] ResidueField A, RingHom.ker ψ.toRingHom = y := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_algHom_residueField_ker_eq_of_isMaximal_of_finiteType.solution

end
