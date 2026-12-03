import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.FinPartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_IsCurveOver
import P2M.Sol.S_AlgebraicCurve_finiteDimensional_adjoin_of_transcendental
namespace P2MW.S_AlgebraicCurve_IsCurveOver_finiteDimensional_adjoin_simple_of_transcendental_of_essFiniteType

set_option autoImplicit false

open AlgebraicCurve IntermediateField

namespace R1AF8KappaFinChild

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem subsingleton_kaehler_adjoin (x : F)
    (hspan : Submodule.span F {KaehlerDifferential.D K F x} = ⊤) :
    Subsingleton Ω[F⁄K⟮x⟯] := by

  have hx : (x : F) ∈ K⟮x⟯ := mem_adjoin_simple_self K x
  have hDx : KaehlerDifferential.map K K⟮x⟯ F F (KaehlerDifferential.D K F x) = 0 := by
    rw [KaehlerDifferential.map_D]
    have : (algebraMap F F x) = algebraMap K⟮x⟯ F ⟨x, hx⟩ := rfl
    rw [this, Derivation.map_algebraMap]
  have hmap0 : KaehlerDifferential.map K K⟮x⟯ F F = 0 := by
    apply LinearMap.ext
    intro ω
    have hω : ω ∈ Submodule.span F {KaehlerDifferential.D K F x} := by rw [hspan]; trivial
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hω
    rw [LinearMap.map_smul, hDx, smul_zero, LinearMap.zero_apply]
  refine ⟨fun a b => ?_⟩
  obtain ⟨a', rfl⟩ := KaehlerDifferential.map_surjective K K⟮x⟯ F a
  obtain ⟨b', rfl⟩ := KaehlerDifferential.map_surjective K K⟮x⟯ F b
  rw [hmap0, LinearMap.zero_apply, LinearMap.zero_apply]

theorem exists_finiteDimensional_adjoin [IsCurveOver K F] [Algebra.EssFiniteType K F] :
    ∃ x : F, FiniteDimensional K⟮x⟯ F := by
  obtain ⟨hfree, hrank⟩ := (IsCurveOver.kaehler_free_rank_one (K := K) (F := F))
  haveI := hfree
  haveI : Module.Finite F Ω[F⁄K] := Module.finite_of_finrank_eq_succ hrank

  obtain ⟨x, hx⟩ : ∃ x : F, KaehlerDifferential.D K F x ≠ 0 := by
    by_contra! h
    have htop := KaehlerDifferential.span_range_derivation (R := K) (S := F)
    have hbot : Submodule.span F (Set.range (KaehlerDifferential.D K F)) = ⊥ := by
      rw [Submodule.span_eq_bot]
      rintro _ ⟨y, rfl⟩
      exact h y
    rw [hbot] at htop
    have hsub : Subsingleton Ω[F⁄K] := (Submodule.subsingleton_iff F).mp (subsingleton_of_bot_eq_top htop)
    have : Module.finrank F Ω[F⁄K] = 0 := Module.finrank_zero_of_subsingleton
    omega

  have hspan : Submodule.span F {KaehlerDifferential.D K F x} = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    rw [hrank, finrank_span_singleton hx]
  refine ⟨x, ?_⟩
  haveI : Subsingleton Ω[F⁄K⟮x⟯] := subsingleton_kaehler_adjoin x hspan
  haveI : Algebra.FormallyUnramified K⟮x⟯ F := ⟨inferInstance⟩
  haveI : Algebra.EssFiniteType K⟮x⟯ F := Algebra.EssFiniteType.of_comp K K⟮x⟯ F
  exact Algebra.FormallyUnramified.finite_of_free (R := K⟮x⟯) (S := F)

end R1AF8KappaFinChild

theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F] [IsCurveOver K F] [Algebra.EssFiniteType K F]
    {t : F} (ht : Transcendental K t) :
    FiniteDimensional K⟮t⟯ F := by
  obtain ⟨x, hx⟩ := R1AF8KappaFinChild.exists_finiteDimensional_adjoin (K := K) (F := F)
  haveI := hx
  exact AlgebraicCurve.finiteDimensional_adjoin_of_transcendental x ht
