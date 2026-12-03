import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_ringKrullDim_le_ringKrullDim_comap_add_trdeg

namespace AbhSol

open ValuationSubring

section General

variable {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]

lemma zpow_eq_one_imp {γ : Γ₀} (h1 : γ < 1) {m : ℤ} (hm : γ ^ m = 1) : m = 0 := by
  have key : ∀ n : ℕ, γ ^ (n : ℤ) = 1 → n = 0 := by
    intro n hn
    by_contra hne
    rw [zpow_natCast] at hn
    exact absurd hn (pow_lt_one₀ (zero_le') h1 hne).ne
  rcases le_or_gt 0 m with hpos | hneg
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hpos
    have := key n hm
    simp [this]
  · have hm' : γ ^ (-m) = 1 := by rw [zpow_neg, hm, inv_one]
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.mpr hneg.le)
    rw [hn] at hm'
    have := key n hm'
    omega

lemma exists_ne_map_eq_of_sum_eq_zero {R : Type*} [CommRing R] (v : Valuation R Γ₀)
    {ι : Type*} (s : Finset ι) (t : ι → R) (hs : s.Nonempty) (ht : ∀ i ∈ s, v (t i) ≠ 0)
    (hsum : ∑ i ∈ s, t i = 0) : ∃ i ∈ s, ∃ j ∈ s, i ≠ j ∧ v (t i) = v (t j) := by
  classical
  by_contra hcon
  push Not at hcon
  obtain ⟨i₀, hi₀, hmax⟩ := s.exists_max_image (fun i => v (t i)) hs
  have hlt : ∀ j ∈ s.erase i₀, v (t j) < v (t i₀) := by
    intro j hj
    obtain ⟨hji, hjs⟩ := Finset.mem_erase.mp hj
    exact lt_of_le_of_ne (hmax j hjs) (hcon j hjs i₀ hi₀ hji)
  have hrest : v (∑ j ∈ s.erase i₀, t j) < v (t i₀) := v.map_sum_lt (ht i₀ hi₀) hlt
  have hsplit : ∑ i ∈ s, t i = t i₀ + ∑ j ∈ s.erase i₀, t j := (Finset.add_sum_erase s t hi₀).symm
  have h : v (∑ i ∈ s, t i) = v (t i₀) := by rw [hsplit, v.map_add_eq_of_lt_left hrest]
  rw [hsum, map_zero] at h
  exact ht i₀ hi₀ h.symm

end General

section Main

variable (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L)

def resHom : A.comap (algebraMap K L) →+* A :=
  (algebraMap K L).restrict (A.comap (algebraMap K L)).toSubring A.toSubring (fun _ hx => hx)

@[scoped simp] lemma coe_resHom_apply (c : A.comap (algebraMap K L)) :
    ((resHom K A c : A) : L) = algebraMap K L c := rfl

def ValIndep {b : ℕ} (x : Fin b → L) : Prop :=
  ∀ (c : K) (m : Fin b → ℤ), A.valuation (algebraMap K L c * ∏ k, x k ^ m k) = 1 → m = 0

variable {K A}

lemma valuation_eq_one_of_le {S : ValuationSubring L} (h : A ≤ S) {y : L}
    (hy : A.valuation y = 1) : S.valuation y = 1 := by
  rw [← mapOfLE_valuation_apply A S h, hy, map_one]

lemma dagger {P Q : Ideal A} [P.IsPrime] [Q.IsPrime]
    (hinv : Ideal.comap (resHom K A) P = Ideal.comap (resHom K A) Q) (c : K)
    (h0 : (ofPrime A P).valuation (algebraMap K L c) = 1) :
    (ofPrime A Q).valuation (algebraMap K L c) = 1 := by
  have key : ∀ c : K, ∀ hc : algebraMap K L c ∈ A,
      (ofPrime A P).valuation (algebraMap K L c) = 1 →
      (ofPrime A Q).valuation (algebraMap K L c) = 1 := by
    intro c hc hP
    have hP' : (⟨algebraMap K L c, hc⟩ : A) ∈ P.primeCompl :=
      (ofPrime_valuation_eq_one_iff_mem_primeCompl A P ⟨_, hc⟩).mp hP
    have hQ' : (⟨algebraMap K L c, hc⟩ : A) ∈ Q.primeCompl := by
      rw [Ideal.mem_primeCompl_iff] at hP' ⊢
      intro hQ
      apply hP'
      have h1 : (⟨c, hc⟩ : A.comap (algebraMap K L)) ∈ Ideal.comap (resHom K A) Q := hQ
      rw [← hinv] at h1
      exact h1
    exact (ofPrime_valuation_eq_one_iff_mem_primeCompl A Q ⟨_, hc⟩).mpr hQ'
  rcases A.mem_or_inv_mem (algebraMap K L c) with hc | hc
  · exact key c hc h0
  · have hc' : algebraMap K L c⁻¹ ∈ A := by rwa [map_inv₀]
    have h0' : (ofPrime A P).valuation (algebraMap K L c⁻¹) = 1 := by
      rw [map_inv₀, map_inv₀, h0, inv_one]
    have h1 := key c⁻¹ hc' h0'
    rwa [map_inv₀, map_inv₀, inv_eq_one] at h1

lemma valIndep_cons {P Q : Ideal A} [P.IsPrime] [Q.IsPrime] (hPQ : P ≤ Q)
    (hinv : Ideal.comap (resHom K A) P = Ideal.comap (resHom K A) Q)
    (f : A) (hfQ : f ∈ Q) (hfP : f ∉ P) {b : ℕ} (x : Fin b → A) (hx : ∀ k, x k ∉ Q)
    (hVI : ValIndep K A (fun k => (x k : L))) :
    ValIndep K A (Fin.cons (f : L) (fun k => (x k : L)) : Fin (b + 1) → L) := by
  intro c m hm
  set O₀ := ofPrime A P
  set O₁ := ofPrime A Q
  have hA0 : A ≤ O₀ := le_ofPrime A P
  have hA1 : A ≤ O₁ := le_ofPrime A Q
  rw [Fin.prod_univ_succ] at hm
  simp only [Fin.cons_zero, Fin.cons_succ] at hm
  have hf0 : O₀.valuation (f : L) = 1 :=
    (ofPrime_valuation_eq_one_iff_mem_primeCompl A P f).mpr hfP
  have hx0 : ∀ k, O₀.valuation (x k : L) = 1 := fun k =>
    (ofPrime_valuation_eq_one_iff_mem_primeCompl A P (x k)).mpr (fun h => hx k (hPQ h))
  have hx1 : ∀ k, O₁.valuation (x k : L) = 1 := fun k =>
    (ofPrime_valuation_eq_one_iff_mem_primeCompl A Q (x k)).mpr (hx k)
  have hf1 : O₁.valuation (f : L) < 1 := by
    have hle : O₁.valuation (f : L) ≤ 1 := (O₁.valuation_le_one_iff _).mpr (hA1 f.2)
    have hne : O₁.valuation (f : L) ≠ 1 := fun h =>
      (Ideal.mem_primeCompl_iff.mp
        ((ofPrime_valuation_eq_one_iff_mem_primeCompl A Q f).mp h)) hfQ
    exact lt_of_le_of_ne hle hne

  have h0 : O₀.valuation (algebraMap K L c) = 1 := by
    have h := valuation_eq_one_of_le hA0 hm
    rw [map_mul, map_mul, map_prod, map_zpow₀, hf0, one_zpow, one_mul] at h
    simp_rw [map_zpow₀, hx0, one_zpow, Finset.prod_const_one, mul_one] at h
    exact h

  have h1 : O₁.valuation (algebraMap K L c) = 1 := dagger hinv c h0

  have hm0 : m 0 = 0 := by
    have h := valuation_eq_one_of_le hA1 hm
    rw [map_mul, map_mul, map_prod, map_zpow₀, h1, one_mul] at h
    simp_rw [map_zpow₀, hx1, one_zpow, Finset.prod_const_one, mul_one] at h
    exact zpow_eq_one_imp hf1 h

  have hrest : (fun k : Fin b => m k.succ) = 0 := by
    apply hVI c
    rw [hm0, zpow_zero, one_mul] at hm
    exact hm
  funext i
  refine Fin.cases ?_ ?_ i
  · exact hm0
  · intro j; exact congr_fun hrest j

variable (K A)

lemma extraction (s : LTSeries (PrimeSpectrum A)) :
    ∃ (s₀ : LTSeries (PrimeSpectrum (A.comap (algebraMap K L)))) (b : ℕ) (x : Fin b → A),
      s₀.head = PrimeSpectrum.comap (resHom K A) s.head ∧
      (∀ k, x k ∉ s.head.asIdeal) ∧
      ValIndep K A (fun k => (x k : L)) ∧
      s.length ≤ s₀.length + b := by
  induction s using RelSeries.inductionOn with
  | singleton P =>
    refine ⟨RelSeries.singleton _ (PrimeSpectrum.comap (resHom K A) P), 0, Fin.elim0, ?_, ?_, ?_, ?_⟩
    · simp
    · intro k; exact k.elim0
    · intro c m _; funext k; exact k.elim0
    · simp
  | cons p P hP ih =>
    obtain ⟨s₀, b, x, hhead, hx, hVI, hlen⟩ := ih
    have hlt : P < p.head := hP
    have hle : P.asIdeal ≤ p.head.asIdeal := (PrimeSpectrum.asIdeal_le_asIdeal _ _).mpr hlt.le
    have hcomap_le :
        PrimeSpectrum.comap (resHom K A) P ≤ PrimeSpectrum.comap (resHom K A) p.head :=
      (PrimeSpectrum.asIdeal_le_asIdeal _ _).mp (Ideal.comap_mono hle)
    by_cases hvis : PrimeSpectrum.comap (resHom K A) P < PrimeSpectrum.comap (resHom K A) p.head
    ·
      have hrel : PrimeSpectrum.comap (resHom K A) P < s₀.head := by rwa [hhead]
      refine ⟨s₀.cons _ hrel, b, x, ?_, ?_, hVI, ?_⟩
      · simp only [RelSeries.head_cons]
      · intro k hk
        rw [RelSeries.head_cons] at hk
        exact hx k (hle hk)
      · simp only [RelSeries.cons_length]; omega
    ·
      have heq : PrimeSpectrum.comap (resHom K A) P = PrimeSpectrum.comap (resHom K A) p.head :=
        eq_of_le_of_not_lt hcomap_le hvis
      have hne : P.asIdeal ≠ p.head.asIdeal := fun h => hlt.ne (PrimeSpectrum.ext h)
      obtain ⟨f, hfQ, hfP⟩ : ∃ f, f ∈ p.head.asIdeal ∧ f ∉ P.asIdeal :=
        SetLike.exists_of_lt (hle.lt_of_ne hne)
      have hinv : Ideal.comap (resHom K A) P.asIdeal = Ideal.comap (resHom K A) p.head.asIdeal := by
        have h := congrArg PrimeSpectrum.asIdeal heq
        simpa using h
      refine ⟨s₀, b + 1, Fin.cons f x, ?_, ?_, ?_, ?_⟩
      · rw [RelSeries.head_cons, heq]; exact hhead
      · intro k
        rw [RelSeries.head_cons]
        refine Fin.cases ?_ ?_ k
        · simpa using hfP
        · intro j; simp only [Fin.cons_succ]; exact fun h => hx j (hle h)
      · have h := valIndep_cons hle hinv f hfQ hfP x hx hVI
        have hfun : (fun k => ((Fin.cons f x : Fin (b + 1) → A) k : L)) =
            (Fin.cons (f : L) (fun k => (x k : L)) : Fin (b + 1) → L) := by
          funext k
          refine Fin.cases ?_ ?_ k
          · simp
          · intro j; simp
        rw [hfun]; exact h
      · simp only [RelSeries.cons_length]; omega

variable {K A}

lemma algebraicIndependent_of_valIndep {b : ℕ} (x : Fin b → L) (hx0 : ∀ k, x k ≠ 0)
    (hVI : ValIndep K A x) : AlgebraicIndependent K x := by
  classical
  rw [algebraicIndependent_iff]
  intro p hp
  by_contra hp0
  set t : (Fin b →₀ ℕ) → L := fun μ => algebraMap K L (p.coeff μ) * ∏ k, x k ^ (μ k) with ht
  have hsum : ∑ μ ∈ p.support, t μ = 0 := by
    have h := hp
    rw [p.as_sum, map_sum] at h
    simp_rw [MvPolynomial.aeval_monomial, Finsupp.prod_fintype _ _ (fun i => pow_zero (x i))] at h
    exact h
  have hsupp : p.support.Nonempty := MvPolynomial.support_nonempty.mpr hp0
  have htne : ∀ μ ∈ p.support, A.valuation (t μ) ≠ 0 := by
    intro μ hμ
    rw [Valuation.ne_zero_iff]
    refine mul_ne_zero ?_ ?_
    · exact (map_ne_zero (algebraMap K L)).mpr (MvPolynomial.mem_support_iff.mp hμ)
    · exact Finset.prod_ne_zero_iff.mpr (fun k _ => pow_ne_zero _ (hx0 k))
  obtain ⟨μ, hμ, ν, hν, hμν, hval⟩ :=
    exists_ne_map_eq_of_sum_eq_zero A.valuation p.support t hsupp htne hsum
  have htν : t ν ≠ 0 := (Valuation.ne_zero_iff _).mp (htne ν hν)
  set c : K := p.coeff μ / p.coeff ν with hc
  set m : Fin b → ℤ := fun k => (μ k : ℤ) - (ν k : ℤ) with hm_def
  have hquot : algebraMap K L c * ∏ k, x k ^ m k = t μ / t ν := by
    simp only [ht, hc, hm_def, map_div₀]
    rw [Finset.prod_congr rfl (fun k _ => zpow_sub₀ (hx0 k) _ _), Finset.prod_div_distrib]
    simp_rw [zpow_natCast]
    rw [div_mul_div_comm]
  have hone : A.valuation (algebraMap K L c * ∏ k, x k ^ m k) = 1 := by
    rw [hquot, map_div₀, hval, div_self (htne ν hν)]
  have hm := hVI c m hone
  apply hμν
  ext k
  have h := congr_fun hm k
  simp only [hm_def, Pi.zero_apply, sub_eq_zero, Nat.cast_inj] at h
  exact h

end Main

end AbhSol
p2m_reactivate "P2MW.S_ValuationSubring_ringKrullDim_le_ringKrullDim_comap_add_trdeg.AbhSol"

open AbhSol in
theorem solution
    {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L) :
    ringKrullDim A ≤ ringKrullDim (A.comap (algebraMap K L)) +
      (Cardinal.toENat (Algebra.trdeg K L) : WithBot ℕ∞) := by
  classical
  change Order.krullDim (PrimeSpectrum A) ≤
    Order.krullDim (PrimeSpectrum (A.comap (algebraMap K L))) + _
  refine iSup_le fun s => ?_
  obtain ⟨s₀, b, x, -, hx, hVI, hlen⟩ := extraction K A s
  have hx0 : ∀ k, ((x k : A) : L) ≠ 0 := by
    intro k h
    apply hx k
    have h' : x k = 0 := Subtype.ext h
    rw [h']; exact Ideal.zero_mem _
  have hind : AlgebraicIndependent K (fun k => (x k : L)) :=
    algebraicIndependent_of_valIndep _ hx0 hVI
  have hcard : (b : ℕ∞) ≤ Cardinal.toENat (Algebra.trdeg K L) := by
    have h := OrderHomClass.mono Cardinal.toENat hind.lift_cardinalMk_le_trdeg
    simpa using h
  have h1 : (s₀.length : WithBot ℕ∞) ≤ Order.krullDim (PrimeSpectrum (A.comap (algebraMap K L))) :=
    Order.LTSeries.length_le_krullDim s₀
  have h2 : ((b : ℕ∞) : WithBot ℕ∞) ≤ (Cardinal.toENat (Algebra.trdeg K L) : WithBot ℕ∞) := by
    exact_mod_cast hcard
  calc (s.length : WithBot ℕ∞) ≤ ((s₀.length + b : ℕ) : WithBot ℕ∞) := by exact_mod_cast hlen
    _ = (s₀.length : WithBot ℕ∞) + ((b : ℕ∞) : WithBot ℕ∞) := by push_cast; rfl
    _ ≤ _ := add_le_add h1 h2

end S_ValuationSubring_ringKrullDim_le_ringKrullDim_comap_add_trdeg
end P2MW

-- merged from Theorems/Thm_ValuationSubring_ringKrullDim_le_ringKrullDim_comap_add_trdeg.lean
section
theorem ValuationSubring.ringKrullDim_le_ringKrullDim_comap_add_trdeg
    {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L) :
    ringKrullDim A ≤ ringKrullDim (A.comap (algebraMap K L)) +
      (Cardinal.toENat (Algebra.trdeg K L) : WithBot ℕ∞) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_ringKrullDim_le_ringKrullDim_comap_add_trdeg.solution

end
