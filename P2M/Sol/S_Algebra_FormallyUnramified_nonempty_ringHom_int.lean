import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.RingTheory.Unramified.Dedekind
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Discriminant.Different
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_NumberField_finrank_eq_one_of_forall_isUnramifiedAt
namespace P2MW.S_Algebra_FormallyUnramified_nonempty_ringHom_int

set_option autoImplicit false

open scoped NumberField nonZeroDivisors

namespace Algebra p2m_export "Algebra" "mk algebraMap FormallyUnramified FormallyUnramified.comp algebraMapSubmonoid botEquiv formallyUnramified_iff_forall FormallyUnramified.of_equiv IsAlgebraic.extendScalars" namespace FormallyUnramified p2m_export "Algebra.FormallyUnramified" "quotient of_surjective comp of_isLocalization of_equiv mk" end Algebra.FormallyUnramified
p2m_open_scoped "Algebra Algebra.FormallyUnramified" in

private theorem Algebra.FormallyUnramified.nonempty_ringEquiv_int_of_isDomain
    (D K : Type*) [CommRing D] [IsDomain D] [CharZero D] [Module.Finite ℤ D]
    [Algebra.FormallyUnramified ℤ D] [Field K] [Algebra D K] [IsFractionRing D K] :
    Nonempty (D ≃+* ℤ) := by
  classical
  haveI : CharZero K := charZero_of_injective_algebraMap (IsFractionRing.injective D K)
  haveI : IsDedekindDomain D := isDedekindDomain.of_formallyUnramified ℤ D
  haveI : IsIntegralClosure D ℤ K := IsIntegralClosure.of_isIntegrallyClosed D ℤ K
  haveI : Algebra.IsAlgebraic ℤ K := (IsFractionRing.isAlgebraic_iff' ℤ D K).mp inferInstance
  haveI : Algebra.IsAlgebraic ℚ K :=
    Algebra.IsAlgebraic.extendScalars (R := ℤ) (algebraMap ℤ ℚ).injective_int
  haveI : IsLocalization (Algebra.algebraMapSubmonoid D ℤ⁰) K :=
    IsIntegralClosure.isLocalization ℤ ℚ K D
  haveI : Module.Finite ℚ K := Module.Finite.of_isLocalization ℤ D ℤ⁰
  haveI : NumberField K := NumberField.mk

  let e : 𝓞 K ≃+* D := NumberField.RingOfIntegers.equiv D
  haveI : Algebra.FormallyUnramified ℤ (𝓞 K) :=
    Algebra.FormallyUnramified.of_equiv (AlgEquiv.ofRingEquiv (f := e.symm) (fun n => by simp))

  have hK : Module.finrank ℚ K = 1 :=
    NumberField.finrank_eq_one_of_forall_isUnramifiedAt K (fun P _ =>
      (Algebra.formallyUnramified_iff_forall (R := ℤ) (A := 𝓞 K)).mp inferInstance
        ⟨P, inferInstance⟩)
  have hbot : (⊥ : Subalgebra ℚ K) = ⊤ := Subalgebra.bot_eq_top_iff_finrank_eq_one.mpr hK
  let gK : K ≃ₐ[ℚ] ℚ :=
    (Subalgebra.topEquiv (R := ℚ) (A := K)).symm.trans
      ((Subalgebra.equivOfEq _ _ hbot.symm).trans (Algebra.botEquiv ℚ K))
  exact ⟨e.symm.trans
    ((NumberField.RingOfIntegers.mapRingEquiv gK.toRingEquiv).trans Rat.ringOfIntegersEquiv)⟩

theorem solution
    (B : Type*) [CommRing B] [Nontrivial B] [Module.Finite ℤ B] [Module.Flat ℤ B]
    [Algebra.FormallyUnramified ℤ B] : Nonempty (B →+* ℤ) := by
  classical

  obtain ⟨Q, -, hQp, hQ⟩ :=
    Ideal.exists_ideal_over_prime_of_isIntegral (R := ℤ) (S := B) (⊥ : Ideal ℤ) (⊥ : Ideal B)
      (by rw [Ideal.comap_bot_of_injective _ (FaithfulSMul.algebraMap_injective ℤ B)])

  haveI : IsDomain (B ⧸ Q) := Ideal.Quotient.isDomain Q
  haveI : Module.Finite ℤ (B ⧸ Q) :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ ℤ Q).toLinearMap (Ideal.Quotient.mkₐ_surjective ℤ Q)

  haveI : @Algebra.FormallyUnramified ℤ (B ⧸ Q) _ _ (Ring.toIntAlgebra _) :=
    (Subsingleton.elim (Ideal.instAlgebraQuotient ℤ Q : Algebra ℤ (B ⧸ Q)) (Ring.toIntAlgebra _)) ▸
      Algebra.FormallyUnramified.comp ℤ B (B ⧸ Q)
  have hinj : Function.Injective (algebraMap ℤ (B ⧸ Q)) := by
    rw [RingHom.injective_iff_ker_eq_bot, IsScalarTower.algebraMap_eq ℤ B (B ⧸ Q),
      ← RingHom.comap_ker, Ideal.Quotient.algebraMap_eq, Ideal.mk_ker]
    exact hQ
  haveI : CharZero (B ⧸ Q) := charZero_of_injective_algebraMap hinj
  obtain ⟨e⟩ := Algebra.FormallyUnramified.nonempty_ringEquiv_int_of_isDomain (B ⧸ Q)
    (FractionRing (B ⧸ Q))
  exact ⟨e.toRingHom.comp (Ideal.Quotient.mk Q)⟩
