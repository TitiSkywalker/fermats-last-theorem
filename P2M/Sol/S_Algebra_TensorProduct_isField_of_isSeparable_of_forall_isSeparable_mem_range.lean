import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.FieldTheory.PurelyInseparable.Tower
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.FieldTheory.LinearDisjoint
import Mathlib.FieldTheory.PurelyInseparable.PerfectClosure
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_isField_of_isSeparable_of_forall_isSeparable_mem_range

set_option autoImplicit false

open Polynomial
open scoped TensorProduct IntermediateField

namespace P2mSepClosedTensorField

section Minpoly

variable {k F M : Type*} [Field k] [Field F] [Field M] [Algebra k F] [Algebra F M]
  [Algebra k M] [IsScalarTower k F M]

theorem natDegree_minpoly_eq (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range)
    {β : M} (hβ : IsSeparable k β) :
    (minpoly F β).natDegree = (minpoly k β).natDegree := by
  set K₁ : IntermediateField k F := algebraicClosure k F with hK₁
  haveI : IsPurelyInseparable k K₁ := by
    rw [isPurelyInseparable_iff]
    intro x
    refine ⟨Algebra.IsIntegral.isIntegral x, fun hx => ?_⟩
    have hx' : IsSeparable k (x : F) :=
      (isSeparable_map_iff K₁.val Subtype.val_injective).mpr hx
    obtain ⟨c, hc⟩ := hsc _ hx'
    refine ⟨c, Subtype.ext ?_⟩
    rw [← hc]
    rfl
  have h1 : (minpoly k β).map (algebraMap k K₁) = minpoly K₁ β :=
    minpoly.map_eq_of_isSeparable_of_isPurelyInseparable K₁ β hβ
  have hβi : IsIntegral k β := hβ.isIntegral
  have hβ1 : IsIntegral K₁ β := hβi.tower_top
  have hPm : (minpoly k β).Monic := minpoly.monic hβi
  have hQm : (minpoly F β).Monic := minpoly.monic hβi.tower_top
  have hdvd : minpoly F β ∣ (minpoly k β).map (algebraMap k F) :=
    minpoly.dvd_map_of_isScalarTower k F β
  have hlift : minpoly F β ∈ lifts (algebraMap K₁ F) := by
    rw [lifts_iff_coeff_lifts]
    intro n
    have h1 := integralClosure.mem_lifts_of_monic_of_dvd_map F hPm hQm hdvd
    rw [lifts_iff_coeff_lifts] at h1
    obtain ⟨c, hc⟩ := h1 n
    exact ⟨⟨(c : F), c.2⟩, hc⟩
  obtain ⟨Q₁, hQ₁, hdeg, hQ₁m⟩ := lifts_and_natDegree_eq_and_monic hlift hQm
  have haeval : aeval β Q₁ = 0 := by
    rw [← aeval_map_algebraMap F β Q₁, hQ₁]
    exact minpoly.aeval F β
  have hd1 : (minpoly K₁ β).natDegree ≤ Q₁.natDegree :=
    natDegree_le_of_dvd (minpoly.dvd K₁ β haeval) hQ₁m.ne_zero
  have hd2 : (minpoly F β).natDegree ≤ (minpoly K₁ β).natDegree := by
    have := natDegree_le_of_dvd (minpoly.dvd_map_of_isScalarTower K₁ F β)
      ((minpoly.monic hβ1).map _).ne_zero
    rwa [natDegree_map] at this
  have h3 : (minpoly K₁ β).natDegree = (minpoly k β).natDegree := by
    rw [← h1, natDegree_map]
  omega

end Minpoly

section Overfield

variable {k F K Ω : Type*} [Field k] [Field F] [Field K] [Field Ω]
  [Algebra k F] [Algebra k K] [Algebra k Ω] (fa : F →ₐ[k] Ω) (fb : K →ₐ[k] Ω)

theorem hsc_range (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range)
    (y : fa.fieldRange) (hy : IsSeparable k y) : y ∈ (algebraMap k fa.fieldRange).range := by
  have h0 : IsSeparable k (fa.fieldRange.val y) :=
    (isSeparable_map_iff fa.fieldRange.val Subtype.val_injective).mpr hy
  obtain ⟨y, z, rfl⟩ := y
  have hz : IsSeparable k z := (isSeparable_map_iff fa fa.injective).mp h0
  obtain ⟨c, hc⟩ := hsc z hz
  refine ⟨c, Subtype.ext ?_⟩
  change algebraMap k Ω c = fa z
  rw [← hc, fa.commutes]

theorem linearDisjoint_adjoin_singleton
    (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range)
    {x : Ω} (hx : IsSeparable k x) :
    fa.fieldRange.toSubalgebra.LinearDisjoint (Algebra.adjoin k {x}) := by
  have hxi : IsIntegral k x := hx.isIntegral
  let pb := Algebra.adjoin.powerBasis hxi
  refine Subalgebra.LinearDisjoint.of_basis_right _ _ pb.basis ?_
  have hfam : ((Algebra.adjoin k {x}).val ∘ pb.basis : Fin pb.dim → Ω) =
      fun i : Fin pb.dim => x ^ (i : ℕ) := by
    funext i
    simp only [Function.comp_apply, PowerBasis.coe_basis]
    rw [map_pow]
    congr 1
  rw [hfam]
  have hdim : pb.dim = (minpoly fa.fieldRange x).natDegree := by
    rw [Algebra.adjoin.powerBasis_dim hxi,
      natDegree_minpoly_eq (k := k) (F := fa.fieldRange) (M := Ω) (hsc_range fa hsc) hx]
  have hli : LinearIndependent fa.fieldRange fun i : Fin (minpoly fa.fieldRange x).natDegree =>
      x ^ (i : ℕ) := linearIndependent_pow (K := fa.fieldRange) x
  rw [← hdim] at hli
  exact hli

theorem exists_le_adjoin_singleton [Algebra.IsSeparable k K]
    (B' : Subalgebra k Ω) (hB' : B' ≤ fb.range) [Module.Finite k B'] :
    ∃ β : K, B' ≤ Algebra.adjoin k {fb β} := by
  obtain ⟨n, s, hs⟩ := Module.Finite.exists_fin (R := k) (M := B')
  have hpre : ∀ i, ∃ y : K, fb y = (s i : Ω) := fun i => hB' (s i).2
  choose y hy using hpre
  let S : Set K := Set.range y
  let K₀ : IntermediateField k K := IntermediateField.adjoin k S
  haveI : FiniteDimensional k K₀ :=
    IntermediateField.finiteDimensional_adjoin fun x _ => Algebra.IsIntegral.isIntegral x
  haveI : Algebra.IsSeparable k K₀ := Algebra.isSeparable_tower_bot_of_isSeparable k K₀ K
  obtain ⟨α, hα⟩ := Field.exists_primitive_element k K₀
  refine ⟨(α : K), ?_⟩
  have hK₀ : K₀ = k⟮(α : K)⟯ := by
    rw [← IntermediateField.lift_adjoin_simple k K₀ α, hα, IntermediateField.lift_top]
  have hβint : IsIntegral k (α : K) := Algebra.IsIntegral.isIntegral _
  have hmem : ∀ i, (s i : Ω) ∈ Algebra.adjoin k {fb (α : K)} := by
    intro i
    have hyi : y i ∈ K₀ := IntermediateField.subset_adjoin k S ⟨i, rfl⟩
    rw [hK₀, ← IntermediateField.mem_toSubalgebra,
      IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hβint.isAlgebraic] at hyi
    rw [← hy i, ← Set.image_singleton, Algebra.adjoin_image]
    exact Subalgebra.mem_map.mpr ⟨y i, hyi, rfl⟩
  intro t ht
  have ht' : (⟨t, ht⟩ : B') ∈ Submodule.span k (Set.range s) := by rw [hs]; exact Submodule.mem_top
  have himg : t ∈ (Submodule.span k (Set.range s)).map B'.val.toLinearMap :=
    ⟨⟨t, ht⟩, ht', rfl⟩
  rw [Submodule.map_span] at himg
  refine (Submodule.span_le.mpr ?_ : Submodule.span k _ ≤
    Subalgebra.toSubmodule (Algebra.adjoin k {fb (α : K)})) himg
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  exact hmem i

theorem linearDisjoint_range [Algebra.IsSeparable k K]
    (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range) :
    fa.fieldRange.toSubalgebra.LinearDisjoint fb.range := by
  haveI : Algebra.IsIntegral k fb.range := by
    refine ⟨fun x => ?_⟩
    obtain ⟨_, y, rfl⟩ := x
    exact (isIntegral_algHom_iff fb.range.val Subtype.val_injective).mp
      ((Algebra.IsIntegral.isIntegral (R := k) y).map fb)
  refine Subalgebra.LinearDisjoint.of_linearDisjoint_finite_right _ _ fun B' hB' _ => ?_
  obtain ⟨β, hβ⟩ := exists_le_adjoin_singleton fb B' hB'
  exact (linearDisjoint_adjoin_singleton fa hsc
    ((Algebra.IsSeparable.isSeparable k β).map fb fb.injective)).of_le_right_of_flat hβ

end Overfield

end P2mSepClosedTensorField

universe u v w

open P2mSepClosedTensorField in

theorem solution
    (k : Type u) (F : Type v) (K : Type w) [Field k] [Field F] [Field K] [Algebra k F]
    [Algebra k K] [Algebra.IsSeparable k K]
    (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range) :
    IsField (F ⊗[k] K) := by
  apply IntermediateField.LinearDisjoint.isField_of_forall
  intro Ω _ _ fa fb
  rw [IntermediateField.linearDisjoint_iff]
  have hr : (IsScalarTower.toAlgHom k (↥fb.fieldRange) Ω).range = fb.range := by
    ext x
    constructor
    · rintro ⟨⟨_, z, rfl⟩, rfl⟩
      exact ⟨z, rfl⟩
    · rintro ⟨z, rfl⟩
      exact ⟨⟨fb z, z, rfl⟩, rfl⟩
  rw [hr]
  exact linearDisjoint_range fa fb hsc

end S_Algebra_TensorProduct_isField_of_isSeparable_of_forall_isSeparable_mem_range
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_isField_of_isSeparable_of_forall_isSeparable_mem_range.lean
section
set_option autoImplicit false

universe u v w

open scoped TensorProduct

theorem Algebra.TensorProduct.isField_of_isSeparable_of_forall_isSeparable_mem_range
    (k : Type u) (F : Type v) (K : Type w) [Field k] [Field F] [Field K] [Algebra k F]
    [Algebra k K] [Algebra.IsSeparable k K]
    (hsc : ∀ y : F, IsSeparable k y → y ∈ (algebraMap k F).range) :
    IsField (F ⊗[k] K) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_isField_of_isSeparable_of_forall_isSeparable_mem_range.solution

end
