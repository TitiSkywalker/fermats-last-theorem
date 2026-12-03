import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_Subalgebra_exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq

set_option autoImplicit false

namespace LocalisationPinSol

open IsLocalRing

universe u v

variable {A : Type u} {K : Type v} [CommRing A] [Field K] [Algebra A K]

theorem coe_mem (R : Subalgebra A K) (P : Ideal ↥R) (hP : P ≠ ⊤) (O : Subring K)
    (hO : ∀ f : K, f ∈ O ↔ ∃ g h : ↥R, h ∉ P ∧ f * (h : K) = (g : K)) (r : ↥R) :
    (r : K) ∈ O :=
  (hO r).2 ⟨r, 1, fun h1 => hP ((Ideal.eq_top_iff_one P).2 h1), by simp⟩

def incl (R : Subalgebra A K) (O : Subring K) (h : ∀ r : ↥R, (r : K) ∈ O) : ↥R →+* ↥O where
  toFun r := ⟨r, h r⟩
  map_one' := Subtype.ext (by simp)
  map_mul' x y := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' x y := Subtype.ext (by simp)

@[scoped simp] theorem coe_incl (R : Subalgebra A K) (O : Subring K) (h : ∀ r : ↥R, (r : K) ∈ O) (r : ↥R) :
    ((incl R O h r : ↥O) : K) = (r : K) := rfl

theorem incl_injective (R : Subalgebra A K) (O : Subring K) (h : ∀ r : ↥R, (r : K) ∈ O) :
    Function.Injective (incl R O h) := by
  intro x y hxy
  have := congrArg (fun z : ↥O => (z : K)) hxy
  simpa using this

theorem isLocalization (R : Subalgebra A K) (P : Ideal ↥R) [P.IsPrime] (O : Subring K)
    (hO : ∀ f : K, f ∈ O ↔ ∃ g h : ↥R, h ∉ P ∧ f * (h : K) = (g : K))
    (h : ∀ r : ↥R, (r : K) ∈ O) :
    @IsLocalization.AtPrime ↥R _ ↥O _ (incl R O h).toAlgebra P _ := by
  letI : Algebra ↥R ↥O := (incl R O h).toAlgebra
  have halg : ∀ r : ↥R, algebraMap ↥R ↥O r = incl R O h r := fun r => rfl
  rw [IsLocalization.AtPrime, isLocalization_iff]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨y, hy⟩
    have hy0 : (y : K) ≠ 0 := by
      intro h0
      apply hy
      have : y = 0 := by exact_mod_cast h0
      rw [this]; exact P.zero_mem
    have hinv : (y : K)⁻¹ ∈ O := (hO _).2 ⟨1, y, hy, by simp [inv_mul_cancel₀ hy0]⟩
    refine isUnit_iff_exists_inv.2 ⟨⟨(y : K)⁻¹, hinv⟩, Subtype.ext ?_⟩
    change (y : K) * (y : K)⁻¹ = 1
    exact mul_inv_cancel₀ hy0
  · intro z
    obtain ⟨g, k, hk, hz⟩ := (hO z).1 z.2
    refine ⟨(g, ⟨k, hk⟩), Subtype.ext ?_⟩
    simpa [halg] using hz
  · intro x y hxy
    refine ⟨1, ?_⟩
    have := incl_injective R O h (by simpa [halg] using hxy)
    simp [this]

end LocalisationPinSol
p2m_reactivate "P2MW.S_Subalgebra_exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq.LocalisationPinSol"

open IsLocalRing in

theorem solution
    {A : Type*} {K : Type*} [CommRing A] [Field K] [Algebra A K]
    (R : Subalgebra A K) (P : Ideal ↥R) (hP : P.IsMaximal) (O : Subring K)
    (hO : ∀ f : K, f ∈ O ↔ ∃ g h : ↥R, h ∉ P ∧ f * (h : K) = (g : K)) :
    ∃ (hRO : ∀ r : ↥R, (r : K) ∈ O)
      (e : Localization.AtPrime P ≃+* ↥O),
      (∀ r : ↥R, e (algebraMap ↥R (Localization.AtPrime P) r) = ⟨(r : K), hRO r⟩) ∧
      ∃ _ : IsLocalRing ↥O,
        (∀ (f : K) (hf : f ∈ O), (⟨f, hf⟩ : ↥O) ∈ maximalIdeal ↥O ↔
            ∃ g h : ↥R, g ∈ P ∧ h ∉ P ∧ f * (h : K) = (g : K)) ∧
        (∀ r : ↥R, (⟨(r : K), hRO r⟩ : ↥O) ∈ maximalIdeal ↥O ↔ r ∈ P) ∧
        (IsNoetherianRing ↥R → IsNoetherianRing ↥O) ∧
        ((∀ r : ↥R, ∃ a : A, r - algebraMap A ↥R a ∈ P) →
          ∀ (f : K) (hf : f ∈ O), ∃ (a : A) (ha : algebraMap A K a ∈ O),
            ¬ IsUnit ((⟨f, hf⟩ : ↥O) - ⟨algebraMap A K a, ha⟩)) := by
  classical
  haveI : P.IsPrime := hP.isPrime
  have hRO : ∀ r : ↥R, (r : K) ∈ O :=
    LocalisationPinSol.coe_mem R P hP.ne_top O hO
  letI : Algebra ↥R ↥O := (LocalisationPinSol.incl R O hRO).toAlgebra
  have halg : ∀ r : ↥R, algebraMap ↥R ↥O r = ⟨(r : K), hRO r⟩ := fun r => rfl
  haveI hloc : IsLocalization.AtPrime ↥O P := LocalisationPinSol.isLocalization R P O hO hRO
  haveI hlr : IsLocalRing ↥O := IsLocalization.AtPrime.isLocalRing ↥O P
  have hmax : ∀ r : ↥R, algebraMap ↥R ↥O r ∈ maximalIdeal ↥O ↔ r ∈ P :=
    fun r => IsLocalization.AtPrime.to_map_mem_maximal_iff ↥O P r
  refine ⟨hRO, (IsLocalization.algEquiv P.primeCompl (Localization.AtPrime P) ↥O).toRingEquiv, ?_, hlr,
    ?_, ?_, ?_, ?_⟩
  · intro r
    change (IsLocalization.algEquiv P.primeCompl (Localization.AtPrime P) ↥O)
      (algebraMap ↥R (Localization.AtPrime P) r) = _
    rw [AlgEquiv.commutes, halg]
  · intro f hf
    constructor
    · intro hfm
      obtain ⟨g, k, hk, hfk⟩ := (hO f).1 hf
      refine ⟨g, k, ?_, hk, hfk⟩
      have hprod : (⟨f, hf⟩ : ↥O) * algebraMap ↥R ↥O k = algebraMap ↥R ↥O g := by
        apply Subtype.ext
        simpa [halg] using hfk
      have : algebraMap ↥R ↥O g ∈ maximalIdeal ↥O := by
        rw [← hprod]; exact Ideal.mul_mem_right _ _ hfm
      exact (hmax g).1 this
    · rintro ⟨g, k, hg, hk, hfk⟩
      have hprod : (⟨f, hf⟩ : ↥O) * algebraMap ↥R ↥O k = algebraMap ↥R ↥O g := by
        apply Subtype.ext
        simpa [halg] using hfk
      have hku : IsUnit (algebraMap ↥R ↥O k) := IsLocalization.map_units ↥O (⟨k, hk⟩ : P.primeCompl)
      have hgm : algebraMap ↥R ↥O g ∈ maximalIdeal ↥O := (hmax g).2 hg
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
      intro hfu
      have : IsUnit (algebraMap ↥R ↥O g) := by rw [← hprod]; exact hfu.mul hku
      exact (IsLocalRing.mem_maximalIdeal _ |>.1 hgm) this
  · intro r
    exact hmax r
  · intro hR
    exact IsLocalization.isNoetherianRing P.primeCompl ↥O hR
  · intro hres f hf
    obtain ⟨g, k, hk, hfk⟩ := (hO f).1 hf

    obtain ⟨k', i, hi, hkk'⟩ := hP.exists_inv hk
    obtain ⟨a, ha⟩ := hres (g * k')
    refine ⟨a, hRO (algebraMap A ↥R a), ?_⟩
    have hprod : (⟨f, hf⟩ : ↥O) * algebraMap ↥R ↥O k = algebraMap ↥R ↥O g := by
      apply Subtype.ext
      simpa [halg] using hfk

    have hmem : (⟨f, hf⟩ : ↥O) - ⟨algebraMap A K a, hRO (algebraMap A ↥R a)⟩ ∈ maximalIdeal ↥O := by
      have h1 : algebraMap ↥R ↥O (g * k' - algebraMap A ↥R a) ∈ maximalIdeal ↥O := (hmax _).2 ha
      have h2 : algebraMap ↥R ↥O i ∈ maximalIdeal ↥O := (hmax _).2 hi
      have hkey : (⟨f, hf⟩ : ↥O) - ⟨algebraMap A K a, hRO (algebraMap A ↥R a)⟩ =
          algebraMap ↥R ↥O (g * k' - algebraMap A ↥R a) + (⟨f, hf⟩ : ↥O) * algebraMap ↥R ↥O i := by
        have hi' : algebraMap ↥R ↥O i = 1 - algebraMap ↥R ↥O k' * algebraMap ↥R ↥O k := by
          have := congrArg (algebraMap ↥R ↥O) hkk'
          rw [map_add, map_mul, map_one] at this
          rw [← this]; ring
        have haO : (⟨algebraMap A K a, hRO (algebraMap A ↥R a)⟩ : ↥O) =
            algebraMap ↥R ↥O (algebraMap A ↥R a) := by
          rw [halg]
          exact Subtype.ext (by simp)
        rw [haO, map_sub, map_mul, hi']
        have : (⟨f, hf⟩ : ↥O) * (1 - algebraMap ↥R ↥O k' * algebraMap ↥R ↥O k) =
            (⟨f, hf⟩ : ↥O) - algebraMap ↥R ↥O k' * ((⟨f, hf⟩ : ↥O) * algebraMap ↥R ↥O k) := by ring
        rw [this, hprod]; ring
      rw [hkey]
      exact Ideal.add_mem _ h1 (Ideal.mul_mem_left _ _ h2)
    exact (IsLocalRing.mem_maximalIdeal _).1 hmem

end S_Subalgebra_exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq.lean
section
set_option autoImplicit false

open IsLocalRing

theorem Subalgebra.exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq
    {A : Type*} {K : Type*} [CommRing A] [Field K] [Algebra A K]
    (R : Subalgebra A K) (P : Ideal ↥R) (hP : P.IsMaximal) (O : Subring K)
    (hO : ∀ f : K, f ∈ O ↔ ∃ g h : ↥R, h ∉ P ∧ f * (h : K) = (g : K)) :
    ∃ (hRO : ∀ r : ↥R, (r : K) ∈ O)
      (e : Localization.AtPrime P ≃+* ↥O),
      (∀ r : ↥R, e (algebraMap ↥R (Localization.AtPrime P) r) = ⟨(r : K), hRO r⟩) ∧
      ∃ _ : IsLocalRing ↥O,
        (∀ (f : K) (hf : f ∈ O), (⟨f, hf⟩ : ↥O) ∈ maximalIdeal ↥O ↔
            ∃ g h : ↥R, g ∈ P ∧ h ∉ P ∧ f * (h : K) = (g : K)) ∧
        (∀ r : ↥R, (⟨(r : K), hRO r⟩ : ↥O) ∈ maximalIdeal ↥O ↔ r ∈ P) ∧
        (IsNoetherianRing ↥R → IsNoetherianRing ↥O) ∧
        ((∀ r : ↥R, ∃ a : A, r - algebraMap A ↥R a ∈ P) →
          ∀ (f : K) (hf : f ∈ O), ∃ (a : A) (ha : algebraMap A K a ∈ O),
            ¬ IsUnit ((⟨f, hf⟩ : ↥O) - ⟨algebraMap A K a, ha⟩)) := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_ringEquiv_localizationAtPrime_of_forall_mem_iff_exists_mul_eq.solution

end
