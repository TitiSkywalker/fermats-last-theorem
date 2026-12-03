import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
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
import Mathlib.Tactic.Polynomial.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_QuasiFinite_of_flat_of_finiteType_of_moduleFinite_baseChange_fractionRing

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

universe u v w

open scoped TensorProduct nonZeroDivisors
open Polynomial

namespace Algebra
p2m_export "Algebra" "algebraMap_eq_smul_one TensorProduct.includeRight mk TensorProduct.quotIdealMapEquivTensorQuot algebraMap TensorProduct.lid FiniteType.of_restrictScalars_finiteType FiniteType.of_surjective QuasiFinite TensorProduct.comm IsIntegral.isIntegral FiniteType IsIntegral.finite smul_def TensorProduct.includeRight_apply mem_bot restrictScalars TensorProduct.cancelBaseChange"
namespace QuasiFinite
p2m_export "Algebra.QuasiFinite" "mk trans"
namespace OfFlatFiniteType
p2m_open "Algebra.QuasiFinite Algebra"

variable {R : Type u} [CommRing R] [IsDomain R]
  {K : Type v} [Field K] [Algebra R K] [IsFractionRing R K]
  {S : Type w} [CommRing S] [Algebra R S]

omit [IsDomain R] in

theorem includeRight_injective [Module.Flat R S] :
    Function.Injective (Algebra.TensorProduct.includeRight : S →ₐ[R] K ⊗[R] S) := by
  have h1 : Function.Injective ((Algebra.linearMap R K).rTensor S) :=
    Module.Flat.rTensor_preserves_injective_linearMap _ (IsFractionRing.injective R K)
  intro a b hab
  have : (Algebra.linearMap R K).rTensor S ((TensorProduct.lid R S).symm a) =
      (Algebra.linearMap R K).rTensor S ((TensorProduct.lid R S).symm b) := by
    simpa [LinearMap.rTensor_tmul] using hab
  exact (TensorProduct.lid R S).symm.injective (h1 this)

theorem exists_ne_zero_aeval_eq_zero [Module.Flat R S] [Module.Finite K (K ⊗[R] S)] (s : S) :
    ∃ f : R[X], f ≠ 0 ∧ aeval s f = 0 := by
  have hint : IsIntegral K ((1 : K) ⊗ₜ[R] s : K ⊗[R] S) := Algebra.IsIntegral.isIntegral _
  obtain ⟨g, hgmon, hg⟩ := hint
  refine ⟨IsLocalization.integerNormalization R⁰ g, ?_, ?_⟩
  · intro h0
    obtain ⟨b, hb, hbg⟩ := IsLocalization.integerNormalization_spec R⁰ g
    rw [h0, Polynomial.map_zero] at hbg
    have hb0 : algebraMap R K b ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hb
    have hc := congrArg (fun p : K[X] => p.coeff g.natDegree) hbg
    simp only [Polynomial.coeff_zero, Polynomial.coeff_smul, hgmon.coeff_natDegree] at hc
    apply hb0
    rw [Algebra.algebraMap_eq_smul_one]
    exact hc.symm
  · apply includeRight_injective (R := R) (K := K)
    rw [map_zero, ← Polynomial.aeval_algHom_apply, Algebra.TensorProduct.includeRight_apply]
    exact IsLocalization.integerNormalization_aeval_eq_zero R⁰ g hg

theorem exists_aeval_eq_zero_not_forall_coeff_mem [IsPrincipalIdealRing R] [Module.Flat R S]
    [Module.Finite K (K ⊗[R] S)] (P : Ideal R) (hP : P ≠ ⊤) (s : S) :
    ∃ f : R[X], aeval s f = 0 ∧ ∃ i, f.coeff i ∉ P := by
  classical
  letI : StrongNormalizationMonoid R := UniqueFactorizationMonoid.normalizationMonoid
  letI : NormalizedGCDMonoid R := UniqueFactorizationMonoid.toNormalizedGCDMonoid R
  obtain ⟨f, hf0, hfs⟩ := exists_ne_zero_aeval_eq_zero (R := R) (K := K) s
  refine ⟨f.primPart, ?_, ?_⟩
  ·
    have hc : f.content ≠ 0 := by rwa [Ne, Polynomial.content_eq_zero_iff]
    have h1 : f.content • aeval s f.primPart = 0 := by
      rw [← hfs]
      conv_rhs => rw [Polynomial.eq_C_content_mul_primPart f]
      rw [map_mul, Polynomial.aeval_C, Algebra.smul_def]

    apply includeRight_injective (R := R) (K := K)
    rw [map_zero]
    have h2 := congrArg (Algebra.TensorProduct.includeRight : S →ₐ[R] K ⊗[R] S) h1
    rw [map_smul, map_zero, ← IsScalarTower.algebraMap_smul K, smul_eq_zero] at h2
    rcases h2 with h2 | h2
    · exact absurd h2 (IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors
        (mem_nonZeroDivisors_of_ne_zero hc))
    · exact h2
  ·
    by_contra hall
    push Not at hall
    obtain ⟨π, hπ⟩ := (IsPrincipalIdealRing.principal P).principal
    have hdvd : C π ∣ f.primPart := by
      rw [Polynomial.C_dvd_iff_dvd_coeff]
      intro i
      have := hall i
      rw [hπ, Ideal.submodule_span_eq, Ideal.mem_span_singleton'] at this
      obtain ⟨a, ha⟩ := this
      exact ⟨a, by rw [← ha, mul_comm]⟩
    have hu : IsUnit π := (Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mp (Polynomial.isPrimitive_primPart f)) π hdvd
    apply hP
    rw [hπ, Ideal.submodule_span_eq, Ideal.span_singleton_eq_top]
    exact hu

theorem isIntegral_quotient_map [IsPrincipalIdealRing R] [Module.Flat R S] [Module.Finite K (K ⊗[R] S)]
    (P : Ideal R) [P.IsMaximal] :
    Algebra.IsIntegral (R ⧸ P) (S ⧸ P.map (algebraMap R S)) := by
  classical
  letI : Field (R ⧸ P) := Ideal.Quotient.field P
  refine ⟨fun x => ?_⟩
  obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective x
  obtain ⟨f, hfs, i, hi⟩ := exists_aeval_eq_zero_not_forall_coeff_mem (R := R) (K := K) P
    (Ideal.IsMaximal.ne_top inferInstance) s

  have hne : f.map (Ideal.Quotient.mk P) ≠ 0 := by
    intro h0
    apply hi
    have := congrArg (fun p => Polynomial.coeff p i) h0
    simp only [Polynomial.coeff_map, Polynomial.coeff_zero] at this
    exact Ideal.Quotient.eq_zero_iff_mem.mp this
  have haeval : aeval (Ideal.Quotient.mk (P.map (algebraMap R S)) s) (f.map (Ideal.Quotient.mk P)) = 0 := by
    have h1 : f.map (Ideal.Quotient.mk P) = f.map (algebraMap R (R ⧸ P)) := rfl
    rw [h1, Polynomial.aeval_map_algebraMap]
    change aeval (Ideal.Quotient.mkₐ R (P.map (algebraMap R S)) s) f = 0
    rw [Polynomial.aeval_algHom_apply, hfs, map_zero]
  exact (isAlgebraic_iff_isIntegral.mp ⟨_, hne, haeval⟩)

end Algebra.QuasiFinite.OfFlatFiniteType

open Algebra.QuasiFinite.OfFlatFiniteType in
theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (S : Type w) [CommRing S] [Algebra R S] [Algebra.FiniteType R S] [Module.Flat R S]
    [Module.Finite K (K ⊗[R] S)] :
    Algebra.QuasiFinite R S := by
  classical
  refine ⟨fun P hP => ?_⟩
  by_cases hP0 : P = ⊥
  ·
    subst hP0
    have hunit : ∀ y : R⁰, IsUnit (algebraMap R (⊥ : Ideal R).ResidueField (y : R)) := by
      intro y
      have hy : (y : R) ∈ (⊥ : Ideal R).primeCompl := by
        rw [Ideal.mem_primeCompl_iff, Ideal.mem_bot]
        exact nonZeroDivisors.ne_zero y.2
      rw [IsScalarTower.algebraMap_apply R (Localization.AtPrime (⊥ : Ideal R)) (⊥ : Ideal R).ResidueField]
      exact (IsLocalization.map_units (Localization.AtPrime (⊥ : Ideal R))
        (⟨(y : R), hy⟩ : (⊥ : Ideal R).primeCompl)).map _
    letI : Algebra K (⊥ : Ideal R).ResidueField := (IsLocalization.lift (M := R⁰) hunit).toAlgebra
    haveI : IsScalarTower R K (⊥ : Ideal R).ResidueField :=
      IsScalarTower.of_algebraMap_eq (fun r => (IsLocalization.lift_eq (M := R⁰) hunit r).symm)
    let e : (⊥ : Ideal R).ResidueField ⊗[K] (K ⊗[R] S) ≃ₐ[(⊥ : Ideal R).ResidueField]
        (⊥ : Ideal R).ResidueField ⊗[R] S :=
      Algebra.TensorProduct.cancelBaseChange R K _ _ S
    exact Module.Finite.of_surjective e.toLinearMap e.surjective
  ·
    haveI : P.IsMaximal := hP.isMaximal hP0
    letI : Field (R ⧸ P) := Ideal.Quotient.field P
    haveI : Algebra.IsIntegral (R ⧸ P) (S ⧸ P.map (algebraMap R S)) := isIntegral_quotient_map (K := K) P
    haveI : Algebra.FiniteType R (S ⧸ P.map (algebraMap R S)) :=
      Algebra.FiniteType.of_surjective (Ideal.Quotient.mkₐ R (P.map (algebraMap R S)))
        (Ideal.Quotient.mkₐ_surjective R _)
    haveI : Algebra.FiniteType (R ⧸ P) (S ⧸ P.map (algebraMap R S)) :=
      Algebra.FiniteType.of_restrictScalars_finiteType R (R ⧸ P) _
    haveI hfin : Module.Finite (R ⧸ P) (S ⧸ P.map (algebraMap R S)) := Algebra.IsIntegral.finite
    haveI : Module.Finite R (S ⧸ P.map (algebraMap R S)) := Module.Finite.trans (R ⧸ P) _

    let e₁ : (S ⧸ P.map (algebraMap R S)) ≃ₗ[R] (R ⧸ P) ⊗[R] S :=
      ((Algebra.TensorProduct.quotIdealMapEquivTensorQuot S P).toLinearEquiv.restrictScalars R).trans
        (Algebra.TensorProduct.comm R S (R ⧸ P)).toLinearEquiv
    haveI : Module.Finite R ((R ⧸ P) ⊗[R] S) := Module.Finite.of_surjective e₁.toLinearMap e₁.surjective
    haveI : Module.Finite (R ⧸ P) ((R ⧸ P) ⊗[R] S) := Module.Finite.of_restrictScalars_finite R (R ⧸ P) _

    let e₂ : P.ResidueField ⊗[R ⧸ P] ((R ⧸ P) ⊗[R] S) ≃ₐ[P.ResidueField] P.ResidueField ⊗[R] S :=
      Algebra.TensorProduct.cancelBaseChange R (R ⧸ P) _ _ S
    exact Module.Finite.of_surjective e₂.toLinearMap e₂.surjective

end S_Algebra_QuasiFinite_of_flat_of_finiteType_of_moduleFinite_baseChange_fractionRing
end P2MW

-- merged from Theorems/Thm_Algebra_QuasiFinite_of_flat_of_finiteType_of_moduleFinite_baseChange_fractionRing.lean
section
set_option autoImplicit false

universe u v w

open scoped TensorProduct

theorem Algebra.QuasiFinite.of_flat_of_finiteType_of_moduleFinite_baseChange_fractionRing
    (R : Type u) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (S : Type w) [CommRing S] [Algebra R S] [Algebra.FiniteType R S] [Module.Flat R S]
    [Module.Finite K (K ⊗[R] S)] :
    Algebra.QuasiFinite R S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_QuasiFinite_of_flat_of_finiteType_of_moduleFinite_baseChange_fractionRing.solution

end
