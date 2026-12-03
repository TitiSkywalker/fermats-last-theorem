import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_ValuationSubring_isDiscreteValuationRing_comap_of_mem_of_not_isUnit

set_option autoImplicit false

namespace ValuationSubring
p2m_export "ValuationSubring" "comap ext valuation"
p2m_open "ValuationSubring"

open IsDiscreteValuationRing

universe u v

theorem DC_isDiscreteValuationRing_of_ringHom_of_dvd {R : Type u} {S : Type v} [CommRing R] [IsDomain R]
    [CommRing S] [IsDomain S] [IsDiscreteValuationRing S] (φ : R →+* S) (hinj : Function.Injective φ)
    (hdvd : ∀ a b : R, φ a ∣ φ b → a ∣ b) (t : R) (ht0 : t ≠ 0) (ht : ¬ IsUnit t) :
    IsDiscreteValuationRing R := by
  classical

  have hval : ∀ x : R, x ≠ 0 → ∃ n : ℕ, addVal S (φ x) = n := by
    intro x hx
    have hne : addVal S (φ x) ≠ ⊤ := by
      rw [Ne, addVal_eq_top_iff]
      exact (map_ne_zero_iff φ hinj).mpr hx
    exact ⟨_, (ENat.coe_toNat hne).symm⟩

  have hunit : ∀ x : R, addVal S (φ x) = 0 → IsUnit x := by
    intro x hx
    apply isUnit_of_dvd_one
    apply hdvd
    rw [map_one, ← addVal_le_iff_dvd, hx]
    exact zero_le
  have hunit' : ∀ x : R, IsUnit x → addVal S (φ x) = 0 := by
    intro x hx
    have h : addVal S (φ x) ≤ addVal S 1 := addVal_le_iff_dvd.mpr (hx.map φ).dvd
    rw [(addVal S).map_one] at h
    exact le_antisymm h zero_le

  have hex : ∃ n : ℕ, 0 < n ∧ ∃ x : R, addVal S (φ x) = n := by
    obtain ⟨n, hn⟩ := hval t ht0
    refine ⟨n, ?_, t, hn⟩
    rcases Nat.eq_zero_or_pos n with h | h
    · exact absurd (hunit t (by rw [hn, h, Nat.cast_zero])) ht
    · exact h
  obtain ⟨d, ⟨hd0, s, hs⟩, hmin⟩ : ∃ d : ℕ, (0 < d ∧ ∃ x : R, addVal S (φ x) = d) ∧
      ∀ m : ℕ, (0 < m ∧ ∃ x : R, addVal S (φ x) = m) → d ≤ m :=
    ⟨Nat.find hex, Nat.find_spec hex, fun m hm => Nat.find_min' hex hm⟩
  have hs0 : s ≠ 0 := by
    intro h
    rw [h, map_zero, (addVal S).map_zero] at hs
    exact (ENat.top_ne_coe d) hs

  have key : ∀ (a : ℕ) (x : R), addVal S (φ x) = a → ∃ (q : ℕ) (u : Rˣ), x = u * s ^ q := by
    intro a
    induction a using Nat.strong_induction_on with
    | _ a ih =>
      intro x hx
      by_cases ha : a = 0
      · obtain ⟨u, hu⟩ := hunit x (by rw [hx, ha, Nat.cast_zero])
        exact ⟨0, u, by rw [pow_zero, mul_one, hu]⟩
      · have had : d ≤ a := hmin a ⟨Nat.pos_of_ne_zero ha, x, hx⟩
        have hsx : s ∣ x := by
          apply hdvd
          rw [← addVal_le_iff_dvd, hs, hx]
          exact_mod_cast had
        obtain ⟨y, rfl⟩ := hsx
        have hy0 : y ≠ 0 := by
          intro h
          rw [h, mul_zero, map_zero, (addVal S).map_zero] at hx
          exact (ENat.top_ne_coe a) hx
        obtain ⟨n, hn⟩ := hval y hy0
        have hnat : d + n = a := by
          rw [map_mul, (addVal S).map_mul, hs, hn] at hx
          exact_mod_cast hx
        obtain ⟨q, u, rfl⟩ := ih n (by omega) y hn
        exact ⟨q + 1, u, by ring⟩

  have hirr : Irreducible s := by
    refine irreducible_iff.mpr ⟨fun hsu => ?_, fun a b hab => ?_⟩
    · have := hunit' s hsu
      rw [hs] at this
      have : d = 0 := by exact_mod_cast this
      omega
    · have ha0 : a ≠ 0 := by
        intro h; exact hs0 (by rw [hab, h, zero_mul])
      have hb0 : b ≠ 0 := by
        intro h; exact hs0 (by rw [hab, h, mul_zero])
      obtain ⟨na, hna⟩ := hval a ha0
      obtain ⟨nb, hnb⟩ := hval b hb0
      have hsum : na + nb = d := by
        rw [hab, map_mul, (addVal S).map_mul, hna, hnb] at hs
        exact_mod_cast hs
      by_cases hna0 : na = 0
      · exact Or.inl (hunit a (by rw [hna, hna0, Nat.cast_zero]))
      · have := hmin na ⟨Nat.pos_of_ne_zero hna0, a, hna⟩
        exact Or.inr (hunit b (by rw [hnb]; exact_mod_cast (by omega : nb = 0)))
  refine IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization ⟨s, hirr, ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := hval x hx
  obtain ⟨q, u, hxq⟩ := key n x hn
  exact ⟨q, u, by rw [hxq, mul_comm]⟩

end ValuationSubring

p2m_open "IsDiscreteValuationRing ValuationSubring P2MW.S_ValuationSubring_isDiscreteValuationRing_comap_of_mem_of_not_isUnit.ValuationSubring"

theorem solution
    (K F : Type) [Field K] [Field F] (W : ValuationSubring K) [IsDiscreteValuationRing ↥W]
    (ι : F →+* K) (t : F) (ht : ι t ∈ W) (ht' : ¬ IsUnit (⟨ι t, ht⟩ : ↥W)) (ht0 : t ≠ 0) :
    IsDiscreteValuationRing ↥(W.comap ι) := by
  classical
  have hmem : ∀ x : F, x ∈ W.comap ι ↔ ι x ∈ W := fun x => Iff.rfl
  obtain ⟨φ, hφ⟩ : ∃ φ : ↥(W.comap ι) →+* ↥W, ∀ x : ↥(W.comap ι), (φ x : K) = ι (x : F) :=
    ⟨{ toFun := fun x => ⟨ι (x : F), (hmem x).mp x.2⟩
       map_one' := Subtype.ext (by simp)
       map_mul' := fun a b => Subtype.ext (by simp)
       map_zero' := Subtype.ext (by simp)
       map_add' := fun a b => Subtype.ext (by simp) }, fun _ => rfl⟩
  have hιinj : Function.Injective ι := ι.injective
  have hinj : Function.Injective φ := by
    intro a b hab
    have h := congrArg (fun w : ↥W => (w : K)) hab
    simp only [hφ] at h
    exact Subtype.ext (hιinj h)
  have hdvd : ∀ a b : ↥(W.comap ι), φ a ∣ φ b → a ∣ b := by
    intro a b ⟨w, hw⟩
    by_cases ha : a = 0
    · subst ha
      have hb : (φ b : K) = 0 := by
        rw [hw, map_zero]
        simp
      rw [hφ, map_eq_zero] at hb
      have : b = 0 := Subtype.ext hb
      rw [this]
    · have ha' : (a : F) ≠ 0 := fun h => ha (Subtype.ext h)
      have hwK : (w : K) = ι ((b : F) / (a : F)) := by
        have h := congrArg (fun z : ↥W => (z : K)) hw
        have h' : ι (b : F) = ι (a : F) * (w : K) := by simpa [hφ] using h
        rw [map_div₀, h', mul_div_cancel_left₀ _ ((map_ne_zero_iff ι hιinj).mpr ha')]
      have hc : (b : F) / (a : F) ∈ W.comap ι := by
        rw [hmem, ← hwK]
        exact w.2
      refine ⟨⟨(b : F) / (a : F), hc⟩, Subtype.ext ?_⟩
      show (b : F) = (a : F) * ((b : F) / (a : F))
      rw [mul_div_assoc', mul_div_cancel_left₀ _ ha']
  have htmem : t ∈ W.comap ι := (hmem t).mpr ht
  refine DC_isDiscreteValuationRing_of_ringHom_of_dvd φ hinj hdvd ⟨t, htmem⟩
    (fun h => ht0 (congrArg Subtype.val h)) (fun hu => ht' ?_)
  have hφt : φ ⟨t, htmem⟩ = ⟨ι t, ht⟩ := Subtype.ext (hφ _)
  exact hφt ▸ hu.map φ

end S_ValuationSubring_isDiscreteValuationRing_comap_of_mem_of_not_isUnit
end P2MW

-- merged from Theorems/Thm_ValuationSubring_isDiscreteValuationRing_comap_of_mem_of_not_isUnit.lean
section
set_option autoImplicit false

theorem ValuationSubring.isDiscreteValuationRing_comap_of_mem_of_not_isUnit
    (K F : Type) [Field K] [Field F] (W : ValuationSubring K) [IsDiscreteValuationRing ↥W]
    (ι : F →+* K) (t : F) (ht : ι t ∈ W) (ht' : ¬ IsUnit (⟨ι t, ht⟩ : ↥W)) (ht0 : t ≠ 0) :
    IsDiscreteValuationRing ↥(W.comap ι) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_isDiscreteValuationRing_comap_of_mem_of_not_isUnit.solution

end
