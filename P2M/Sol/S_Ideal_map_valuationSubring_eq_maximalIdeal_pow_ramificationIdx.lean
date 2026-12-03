import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_map_valuationSubring_eq_maximalIdeal_pow_ramificationIdx

set_option autoImplicit false

open IsLocalRing

theorem solution
    {R S F : Type*} [CommRing R] [IsDedekindDomain R] [CommRing S] [IsDedekindDomain S] [Field F]
    [Algebra R S] [Module.IsTorsionFree R S] [Algebra S F] [IsFractionRing S F]
    (p : Ideal R) (hp : p ≠ ⊥) (𝔓 : Ideal S) [𝔓.IsMaximal] [𝔓.LiesOver p]
    (P : ValuationSubring F)
    (hSP : ∀ s : S, algebraMap S F s ∈ P)
    (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    (hfrac : ∀ e : ↥P, ∃ s t : S, t ∉ 𝔓 ∧ (e : F) * algebraMap S F t = algebraMap S F s)
    (φ : R →+* ↥P) (hφ : ∀ r : R, ((φ r : ↥P) : F) = algebraMap S F (algebraMap R S r)) :
    Ideal.map φ p = IsLocalRing.maximalIdeal ↥P ^ Ideal.ramificationIdx' p 𝔓 := by
  classical

  let ψ : S →+* ↥P := (algebraMap S F).codRestrict P hSP
  have hψ : ∀ s : S, ((ψ s : ↥P) : F) = algebraMap S F s := fun s => rfl
  letI algSP : Algebra S ↥P := ψ.toAlgebra
  letI algRP : Algebra R ↥P := φ.toAlgebra
  haveI : IsScalarTower R S ↥P := IsScalarTower.of_algebraMap_eq fun r => by
    apply Subtype.ext
    change ((φ r : ↥P) : F) = ((ψ (algebraMap R S r) : ↥P) : F)
    rw [hψ, hφ]

  have hunit : ∀ {t : S}, t ∉ 𝔓 → IsUnit (ψ t) := by
    intro t ht
    by_contra h
    have : (ψ t : ↥P) ∈ maximalIdeal ↥P := h
    rw [← P.coe_mem_nonunits_iff, hψ] at this
    exact ht ((hcent t).mp this)

  haveI : IsLocalization.AtPrime ↥P 𝔓 := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨t, ht⟩
      exact hunit ht
    · intro e
      obtain ⟨s, t, ht, hst⟩ := hfrac e
      refine ⟨⟨s, ⟨t, ht⟩⟩, Subtype.ext ?_⟩
      change (e : F) * ((ψ t : ↥P) : F) = ((ψ s : ↥P) : F)
      rw [hψ, hψ]; exact hst
    · intro s₁ s₂ h
      have h' : algebraMap S F s₁ = algebraMap S F s₂ := congrArg (fun x : ↥P => (x : F)) h
      exact ⟨1, by simpa using IsFractionRing.injective S F h'⟩
  have h𝔓0 : 𝔓 ≠ ⊥ := Ideal.ne_bot_of_liesOver_of_ne_bot hp 𝔓
  haveI : IsDiscreteValuationRing ↥P :=
    IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain S h𝔓0 ↥P

  have hmap𝔓 : Ideal.map (algebraMap S ↥P) 𝔓 = maximalIdeal ↥P :=
    IsLocalization.AtPrime.map_eq_maximalIdeal 𝔓 ↥P
  have hm0 : maximalIdeal ↥P ≠ ⊥ := IsDiscreteValuationRing.not_a_field ↥P
  have he1 : Ideal.ramificationIdx' 𝔓 (maximalIdeal ↥P) = 1 := by
    apply Ideal.ramificationIdx_spec
    · rw [pow_one, hmap𝔓]
    · rw [hmap𝔓]
      intro hle
      have hlt := Ideal.pow_succ_lt_pow hm0 1
      rw [pow_one] at hlt
      exact (lt_irrefl _) (lt_of_le_of_lt hle hlt)

  have hψinj : Function.Injective (algebraMap S ↥P) := by
    intro a b h
    exact IsFractionRing.injective S F (congrArg (fun x : ↥P => (x : F)) h)
  have hpS : Ideal.map (algebraMap R S) p ≠ ⊥ := Ideal.map_ne_bot_of_ne_bot hp
  have hfg : Ideal.map (algebraMap R ↥P) p ≠ ⊥ := by
    rw [IsScalarTower.algebraMap_eq R S ↥P, ← Ideal.map_map]
    exact fun h => hpS ((Ideal.map_eq_bot_iff_of_injective hψinj).mp h)
  have hg0 : Ideal.map (algebraMap S ↥P) 𝔓 ≠ ⊥ := by rw [hmap𝔓]; exact hm0
  have hg : Ideal.map (algebraMap S ↥P) 𝔓 ≤ maximalIdeal ↥P := hmap𝔓.le
  have htower := Ideal.ramificationIdx_algebra_tower (p := p) (P := 𝔓) (Q := maximalIdeal ↥P) hg0 hfg hg
  rw [he1, mul_one] at htower

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible ↥P
  obtain ⟨n, hn⟩ := IsDiscreteValuationRing.ideal_eq_span_pow_irreducible hfg hϖ
  have hmax : maximalIdeal ↥P = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  have hn' : Ideal.map (algebraMap R ↥P) p = maximalIdeal ↥P ^ n := by
    rw [hn, hmax, Ideal.span_singleton_pow]
  have hidx : Ideal.ramificationIdx' p (maximalIdeal ↥P) = n := by
    apply Ideal.ramificationIdx_spec
    · exact hn'.le
    · rw [hn']
      intro hle
      exact (lt_irrefl _) (lt_of_le_of_lt hle (Ideal.pow_succ_lt_pow hm0 n))
  change Ideal.map (algebraMap R ↥P) p = _
  rw [hn', ← htower, hidx]

end S_Ideal_map_valuationSubring_eq_maximalIdeal_pow_ramificationIdx
end P2MW

-- merged from Theorems/Thm_Ideal_map_valuationSubring_eq_maximalIdeal_pow_ramificationIdx.lean
section
set_option autoImplicit false

theorem Ideal.map_valuationSubring_eq_maximalIdeal_pow_ramificationIdx
    {R S F : Type*} [CommRing R] [IsDedekindDomain R] [CommRing S] [IsDedekindDomain S] [Field F]
    [Algebra R S] [Module.IsTorsionFree R S] [Algebra S F] [IsFractionRing S F]
    (p : Ideal R) (hp : p ≠ ⊥) (𝔓 : Ideal S) [𝔓.IsMaximal] [𝔓.LiesOver p]
    (P : ValuationSubring F)
    (hSP : ∀ s : S, algebraMap S F s ∈ P)
    (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    (hfrac : ∀ e : ↥P, ∃ s t : S, t ∉ 𝔓 ∧ (e : F) * algebraMap S F t = algebraMap S F s)
    (φ : R →+* ↥P) (hφ : ∀ r : R, ((φ r : ↥P) : F) = algebraMap S F (algebraMap R S r)) :
    Ideal.map φ p = IsLocalRing.maximalIdeal ↥P ^ Ideal.ramificationIdx' p 𝔓 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_map_valuationSubring_eq_maximalIdeal_pow_ramificationIdx.solution

end
