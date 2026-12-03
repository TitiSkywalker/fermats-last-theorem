import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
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
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic

set_option autoImplicit false

open IsLocalRing Polynomial

namespace WittVector
p2m_export "WittVector" "coeff map constantCoeff_apply eval constantCoeff_surjective ext ker_constantCoeff constantCoeff mk map_eq_zero_iff irreducible"
namespace WittBase
p2m_open "WittVector"

section General

theorem mem_range_of_eval₂_eq_zero {k K' : Type*} [Field k] [IsAlgClosed k] [Field K']
    (f : k →+* K') {q : k[X]} (hq : q ≠ 0) {z : K'} (hz : q.eval₂ f z = 0) : z ∈ Set.range f := by
  letI : Algebra k K' := f.toAlgebra
  have hint : IsIntegral k z := isAlgebraic_iff_isIntegral.mp ⟨q, hq, hz⟩
  haveI : FiniteDimensional k (IntermediateField.adjoin k {z}) :=
    IntermediateField.adjoin.finiteDimensional hint
  have hbot : IntermediateField.adjoin k {z} = ⊥ :=
    IntermediateField.eq_bot_of_isAlgClosed_of_isAlgebraic _
  have hz' : z ∈ (⊥ : IntermediateField k K') := hbot ▸ IntermediateField.mem_adjoin_simple_self k z
  rwa [IntermediateField.mem_bot] at hz'

theorem exists_eq_C_mul_and_isUnit_coeff {R : Type*} [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] {g : R[X]} (hg : g ≠ 0) :
    ∃ (c : R) (g₁ : R[X]) (i : ℕ), c ≠ 0 ∧ g = C c * g₁ ∧ IsUnit (g₁.coeff i) := by
  classical
  letI : NormalizationMonoid R := UniqueFactorizationMonoid.strongNormalizationMonoid.toNormalizationMonoid
  letI : NormalizedGCDMonoid R := UniqueFactorizationMonoid.toNormalizedGCDMonoid R
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
  have hmax := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  by_contra hall
  push Not at hall
  have hmem : ∀ j, g.primPart.coeff j ∈ maximalIdeal R := fun j =>
    (mem_maximalIdeal _).mpr
      (hall _ _ j (content_eq_zero_iff.not.mpr hg) g.eq_C_content_mul_primPart)
  have hdvd : C ϖ ∣ g.primPart := (C_dvd_iff_dvd_coeff ϖ _).mpr fun j => by
    have h := hmem j
    rw [hmax, Ideal.mem_span_singleton] at h
    exact h
  exact hϖ.not_isUnit (g.isPrimitive_primPart ϖ hdvd)

end General

variable (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [IsAlgClosed k] [CharP k p]

theorem maximalIdeal_eq : maximalIdeal (WittVector p k) = Ideal.span {(p : WittVector p k)} :=
  (IsDiscreteValuationRing.irreducible_iff_uniformizer _).mp (WittVector.irreducible (p := p))

theorem maximalIdeal_eq_ker :
    maximalIdeal (WittVector p k) = RingHom.ker (WittVector.constantCoeff : WittVector p k →+* k) := by
  rw [maximalIdeal_eq, WittVector.ker_constantCoeff]

noncomputable def resEquivInv : ResidueField (WittVector p k) ≃+* k :=
  (Ideal.quotEquivOfEq (maximalIdeal_eq_ker p k)).trans
    (RingHom.quotientKerEquivOfSurjective
      (f := (WittVector.constantCoeff : WittVector p k →+* k)) (WittVector.constantCoeff_surjective p))

theorem resEquivInv_residue (a : WittVector p k) :
    resEquivInv p k (residue (WittVector p k) a) = a.coeff 0 := by
  show RingHom.quotientKerEquivOfSurjective (f := (WittVector.constantCoeff : WittVector p k →+* k))
      (WittVector.constantCoeff_surjective p)
      (Ideal.quotEquivOfEq (maximalIdeal_eq_ker p k) (Ideal.Quotient.mk _ a)) = _
  rw [Ideal.quotEquivOfEq_mk, RingHom.quotientKerEquivOfSurjective_apply_mk,
    WittVector.constantCoeff_apply]

noncomputable def residueEquiv : k ≃+* ResidueField (WittVector p k) := (resEquivInv p k).symm

theorem residueEquiv_coeff_zero (a : WittVector p k) :
    residueEquiv p k (a.coeff 0) = residue (WittVector p k) a := by
  rw [residueEquiv, ← resEquivInv_residue p k a, RingEquiv.symm_apply_apply]

variable (Ω : Type*) [Field Ω] [Algebra (WittVector p k) Ω] [FaithfulSMul (WittVector p k) Ω]
  [Algebra.IsAlgebraic (WittVector p k) Ω]

theorem main :
    ∃ (V : ValuationSubring Ω) (hV : ∀ a : WittVector p k, algebraMap (WittVector p k) Ω a ∈ V)
      (φ : k ≃+* ResidueField V),
      (∀ a ∈ maximalIdeal (WittVector p k), algebraMap (WittVector p k) Ω a ∈ V.nonunits) ∧
      ∀ a : WittVector p k, φ (a.coeff 0) = residue V ⟨algebraMap (WittVector p k) Ω a, hV a⟩ := by
  classical
  have hinj : Function.Injective (algebraMap (WittVector p k) Ω) := FaithfulSMul.algebraMap_injective _ _
  obtain ⟨V, hV, hloc⟩ := IsLocalRing.exists_factor_valuationRing (algebraMap (WittVector p k) Ω)

  set f : WittVector p k →+* V := (algebraMap (WittVector p k) Ω).codRestrict V.toSubring hV with hf
  haveI : IsLocalHom f := hloc
  have hfval : ∀ a : WittVector p k, ((f a : V) : Ω) = algebraMap (WittVector p k) Ω a := fun a => rfl

  have hdom : ∀ a ∈ maximalIdeal (WittVector p k), algebraMap (WittVector p k) Ω a ∈ V.nonunits := by
    intro a ha
    rw [← hfval, ValuationSubring.coe_mem_nonunits_iff]
    exact map_nonunit f a ha

  set φ₀ : k →+* ResidueField V := (ResidueField.map f).comp (residueEquiv p k).toRingHom with hφ₀
  have hφ₀a : ∀ a : WittVector p k, φ₀ (a.coeff 0) = residue V (f a) := by
    intro a
    simp only [hφ₀, RingHom.coe_comp, Function.comp_apply, RingEquiv.toRingHom_eq_coe,
      RingEquiv.coe_toRingHom, residueEquiv_coeff_zero]
    rfl

  have hsurj : Function.Surjective φ₀ := by
    intro y
    obtain ⟨v, rfl⟩ := IsLocalRing.residue_surjective y
    have halg : IsAlgebraic (WittVector p k) (v : Ω) := Algebra.IsAlgebraic.isAlgebraic _
    obtain ⟨g, hg0, hgv⟩ := halg
    obtain ⟨c, g₁, i, hc, hgc, hunit⟩ := exists_eq_C_mul_and_isUnit_coeff hg0

    have hg₁v : aeval (v : Ω) g₁ = 0 := by
      rw [hgc, map_mul, aeval_C, mul_eq_zero] at hgv
      exact hgv.resolve_left ((map_ne_zero_iff _ hinj).mpr hc)
    have hcomp : V.subtype.comp f = algebraMap (WittVector p k) Ω := RingHom.ext fun a => rfl
    have hg₁V : (g₁.map f).eval v = 0 := by
      apply Subtype.val_injective
      rw [eval_map, show (((g₁.eval₂ f v : V)) : Ω) = V.subtype (g₁.eval₂ f v) from rfl,
        hom_eval₂ g₁ f V.subtype v, hcomp]
      rw [aeval_def] at hg₁v
      simpa using hg₁v

    set q : k[X] := (g₁.map (residue (WittVector p k))).map (residueEquiv p k).symm.toRingHom with hq
    have hqi : q.coeff i ≠ 0 := by
      rw [hq, coeff_map, coeff_map]
      simp only [RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, ne_eq,
        EmbeddingLike.map_eq_zero_iff, residue_eq_zero_iff]
      exact fun hmem => (mem_maximalIdeal _).mp hmem hunit
    have hq0 : q ≠ 0 := fun h => hqi (by rw [h, coeff_zero])
    have hqeval : q.eval₂ φ₀ (residue V v) = 0 := by
      have e1 : q.eval₂ φ₀ (residue V v) = (g₁.map (residue (WittVector p k))).eval₂ (ResidueField.map f)
          (residue V v) := by
        rw [hq, eval₂_map]
        congr 1
        ext x
        simp [hφ₀]
      have e2 : (g₁.map (residue (WittVector p k))).eval₂ (ResidueField.map f) (residue V v) =
          (g₁.map f).eval₂ (residue V) (residue V v) := by
        rw [eval₂_map, eval₂_map]
        congr 1
      have h3 := Polynomial.hom_eval₂ (g₁.map f) (RingHom.id V) (residue V) v
      rw [RingHom.comp_id] at h3
      rw [e1, e2, ← h3]
      change residue V ((g₁.map f).eval v) = 0
      rw [hg₁V, map_zero]
    obtain ⟨x, hx⟩ := mem_range_of_eval₂_eq_zero φ₀ hq0 hqeval
    exact ⟨x, hx⟩
  refine ⟨V, hV, RingEquiv.ofBijective φ₀ ⟨φ₀.injective, hsurj⟩, hdom, fun a => ?_⟩
  rw [RingEquiv.ofBijective_apply, hφ₀a]
  rfl

end WittVector.WittBase

theorem solution (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [IsAlgClosed k] [CharP k p] (Ω : Type*) [Field Ω] [Algebra (WittVector p k) Ω] [FaithfulSMul (WittVector p k) Ω] [Algebra.IsAlgebraic (WittVector p k) Ω] : ∃ (V : ValuationSubring Ω) (hV : ∀ a : WittVector p k, algebraMap (WittVector p k) Ω a ∈ V) (φ : k ≃+* IsLocalRing.ResidueField V), (∀ a ∈ IsLocalRing.maximalIdeal (WittVector p k), algebraMap (WittVector p k) Ω a ∈ V.nonunits) ∧ ∀ a : WittVector p k, φ (a.coeff 0) = IsLocalRing.residue V ⟨algebraMap (WittVector p k) Ω a, hV a⟩ :=
  WittVector.WittBase.main p k Ω

end S_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic
end P2MW

-- merged from Theorems/Thm_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic.lean
section
theorem WittVector.exists_valuationSubring_residueField_equiv_of_isAlgebraic (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [IsAlgClosed k] [CharP k p] (Ω : Type*) [Field Ω] [Algebra (WittVector p k) Ω] [FaithfulSMul (WittVector p k) Ω] [Algebra.IsAlgebraic (WittVector p k) Ω] : ∃ (V : ValuationSubring Ω) (hV : ∀ a : WittVector p k, algebraMap (WittVector p k) Ω a ∈ V) (φ : k ≃+* IsLocalRing.ResidueField V), (∀ a ∈ IsLocalRing.maximalIdeal (WittVector p k), algebraMap (WittVector p k) Ω a ∈ V.nonunits) ∧ ∀ a : WittVector p k, φ (a.coeff 0) = IsLocalRing.residue V ⟨algebraMap (WittVector p k) Ω a, hV a⟩ := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic.solution

end
