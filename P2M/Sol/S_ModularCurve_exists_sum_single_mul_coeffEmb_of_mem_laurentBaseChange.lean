import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
import P2M.Util
namespace P2MW.S_ModularCurve_exists_sum_single_mul_coeffEmb_of_mem_laurentBaseChange

set_option autoImplicit false

p2m_open "ModularCurve P2MW.S_ModularCurve_exists_sum_single_mul_coeffEmb_of_mem_laurentBaseChange.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap_single algebraMap_laurentSeries_eq_single coeffEmb laurentBaseChange mem_laurentBaseChange_iff"
namespace LaurentBaseChangeSpanAux
p2m_open "ModularCurve"

variable (L : Type) [Field L] [CharZero L] (F₀ : IntermediateField ℚ (LaurentSeries ℚ))

noncomputable def algF₀ : Algebra ↥F₀ (LaurentSeries L) :=
  ((coeffEmb L).comp (algebraMap ↥F₀ (LaurentSeries ℚ))).toAlgebra

attribute [local instance] algF₀

theorem algebraMap_F₀_apply (f : ↥F₀) :
    algebraMap ↥F₀ (LaurentSeries L) f = coeffEmb L (f : LaurentSeries ℚ) := rfl

noncomputable def ratConst (r : ℚ) : ↥F₀ :=
  ⟨HahnSeries.single 0 r, by
    rw [← ModularCurve.algebraMap_laurentSeries_eq_single ℚ r]
    exact IntermediateField.algebraMap_mem F₀ r⟩

theorem C_ratCast (r : ℚ) :
    (HahnSeries.C (algebraMap ℚ L r) : LaurentSeries L) =
      algebraMap ↥F₀ (LaurentSeries L) (ratConst F₀ r) := by
  rw [algebraMap_F₀_apply, HahnSeries.C_apply]
  change _ = coeffEmb L (HahnSeries.single 0 r)
  rw [coeffEmb, coeffMap_single]

variable {ι : Type} [Fintype ι] (b : Module.Basis ι ℚ L)

noncomputable def M : Submodule ↥F₀ (LaurentSeries L) :=
  Submodule.span ↥F₀ (Set.range fun i => (HahnSeries.C (b i) : LaurentSeries L))

theorem C_mem_M (c : L) : (HahnSeries.C c : LaurentSeries L) ∈ M L F₀ b := by
  have hc : c = ∑ i, (b.repr c i) • b i := (b.sum_repr c).symm
  rw [hc, map_sum]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [Algebra.smul_def, map_mul, C_ratCast L F₀, ← Algebra.smul_def]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

theorem one_mem_M : (1 : LaurentSeries L) ∈ M L F₀ b := by
  simpa using C_mem_M L F₀ b 1

theorem mul_mem_M (x y : LaurentSeries L) (hx : x ∈ M L F₀ b) (hy : y ∈ M L F₀ b) :
    x * y ∈ M L F₀ b := by

  refine Submodule.span_induction (p := fun x _ => ∀ y, y ∈ M L F₀ b → x * y ∈ M L F₀ b) ?_ ?_ ?_ ?_ hx y hy
  · rintro _ ⟨i, rfl⟩ y hy
    refine Submodule.span_induction (p := fun y _ => HahnSeries.C (b i) * y ∈ M L F₀ b) ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨j, rfl⟩
      rw [← map_mul]
      exact C_mem_M L F₀ b _
    · simp
    · intro u v _ _ hu hv
      rw [mul_add]; exact add_mem hu hv
    · intro f u _ hu
      rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hu
  · intro y _; simp
  · intro u v _ _ hu hv y hy
    rw [add_mul]; exact add_mem (hu y hy) (hv y hy)
  · intro f u _ hu y hy
    rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ (hu y hy)

noncomputable def D : Subalgebra ↥F₀ (LaurentSeries L) :=
  (M L F₀ b).toSubalgebra (one_mem_M L F₀ b) (mul_mem_M L F₀ b)

theorem isField_D : IsField ↥(D L F₀ b) := by
  haveI : Module.Finite ↥F₀ ↥(D L F₀ b) := by
    change Module.Finite ↥F₀ ↥(M L F₀ b)
    exact Module.Finite.span_of_finite _ (Set.finite_range _)
  haveI : Algebra.IsIntegral ↥F₀ ↥(D L F₀ b) := Algebra.IsIntegral.of_finite _ _
  exact isField_of_isIntegral_of_isField' (Field.toIsField ↥F₀)

noncomputable def Dfield : Subfield (LaurentSeries L) :=
  { (D L F₀ b).toSubring with
    inv_mem' := by
      intro x hx
      rcases eq_or_ne x 0 with rfl | hx0
      · simpa using (D L F₀ b).zero_mem
      · obtain ⟨y, hy⟩ := (isField_D L F₀ b).mul_inv_cancel
          (show (⟨x, hx⟩ : ↥(D L F₀ b)) ≠ 0 from fun h => hx0 (congrArg Subtype.val h))
        have hxy : x * (y : LaurentSeries L) = 1 := congrArg Subtype.val hy
        have : x⁻¹ = y := by
          rw [inv_eq_of_mul_eq_one_right hxy]
        rw [this]; exact y.2 }

theorem laurentBaseChange_le_D : ∀ y, y ∈ laurentBaseChange L F₀ → y ∈ D L F₀ b := by
  intro y hy
  rw [mem_laurentBaseChange_iff] at hy
  have h : Subfield.closure (Set.range (algebraMap L (LaurentSeries L)) ∪
      (⇑(coeffEmb L) '' (F₀ : Set (LaurentSeries ℚ)))) ≤ Dfield L F₀ b := by
    rw [Subfield.closure_le]
    rintro z (⟨c, rfl⟩ | ⟨f, hf, rfl⟩)
    · change algebraMap L (LaurentSeries L) c ∈ M L F₀ b
      rw [ModularCurve.algebraMap_laurentSeries_eq_single, ← HahnSeries.C_apply]
      exact C_mem_M L F₀ b c
    · change coeffEmb L f ∈ M L F₀ b
      have : coeffEmb L f = algebraMap ↥F₀ (LaurentSeries L) ⟨f, hf⟩ := rfl
      rw [this]
      exact Subalgebra.algebraMap_mem (D L F₀ b) _
  exact h hy

end ModularCurve.LaurentBaseChangeSpanAux

open ModularCurve.LaurentBaseChangeSpanAux in
theorem solution
    (L : Type) [Field L] [CharZero L] [FiniteDimensional ℚ L]
    (F₀ : IntermediateField ℚ (LaurentSeries ℚ))
    (y : LaurentSeries L) (hy : y ∈ ModularCurve.laurentBaseChange L F₀) :
    ∃ (n : ℕ) (c : Fin n → L) (f : Fin n → LaurentSeries ℚ), (∀ i, f i ∈ F₀) ∧
      y = ∑ i, HahnSeries.single 0 (c i) * ModularCurve.coeffEmb L (f i) := by
  letI := algF₀ L F₀
  let b := Module.finBasis ℚ L
  have hyM : y ∈ M L F₀ b := laurentBaseChange_le_D L F₀ b y hy
  obtain ⟨g, hg⟩ := (Submodule.mem_span_range_iff_exists_fun ↥F₀).mp hyM
  refine ⟨Module.finrank ℚ L, fun i => b i, fun i => ((g i : ↥F₀) : LaurentSeries ℚ), fun i => (g i).2, ?_⟩
  rw [← hg]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Algebra.smul_def, algebraMap_F₀_apply, mul_comm, HahnSeries.C_apply]
