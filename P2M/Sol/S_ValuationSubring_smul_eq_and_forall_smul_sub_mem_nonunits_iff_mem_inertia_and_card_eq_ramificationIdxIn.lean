import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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
import Definitions.Def_Compat_Mathlib430
import P2M.Util

namespace P2MW.S_ValuationSubring_smul_eq_and_forall_smul_sub_mem_nonunits_iff_mem_inertia_and_card_eq_ramificationIdxIn

set_option autoImplicit false

open scoped Pointwise

namespace InertiaDict


variable {S F : Type*} [CommRing S] [Field F] [Algebra S F]
  {G : Type*} [Group G] [MulSemiringAction G S] [MulSemiringAction G F]

theorem mem_iff_smul_mem {𝔓 : Ideal S} {g : G} (hg : g ∈ 𝔓.inertia G) (t : S) : g • t ∈ 𝔓 ↔ t ∈ 𝔓 := by
  have h := hg t
  constructor
  · intro ht; simpa using 𝔓.sub_mem ht h
  · intro ht; simpa using 𝔓.add_mem h ht

theorem isUnit_of_not_mem (P : ValuationSubring F) (𝔓 : Ideal S)
    (hSP : ∀ s : S, algebraMap S F s ∈ P) (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    {t : S} (ht : t ∉ 𝔓) : IsUnit (⟨algebraMap S F t, hSP t⟩ : ↥P) := by
  by_contra h
  have : (⟨algebraMap S F t, hSP t⟩ : ↥P) ∈ IsLocalRing.maximalIdeal ↥P := h
  rw [← P.coe_mem_nonunits_iff] at this
  exact ht ((hcent t).mp this)

theorem smul_mem_of_mem_inertia (hGSF : ∀ (g : G) (s : S), g • algebraMap S F s = algebraMap S F (g • s))
    (𝔓 : Ideal S) (P : ValuationSubring F)
    (hSP : ∀ s : S, algebraMap S F s ∈ P) (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    (hfrac : ∀ e : ↥P, ∃ s t : S, t ∉ 𝔓 ∧ (e : F) * algebraMap S F t = algebraMap S F s)
    {g : G} (hg : g ∈ 𝔓.inertia G) (e : ↥P) : g • (e : F) ∈ P := by
  obtain ⟨s, t, ht, hst⟩ := hfrac e
  have hgt : g • t ∉ 𝔓 := fun h => ht ((mem_iff_smul_mem hg t).mp h)
  have hu := isUnit_of_not_mem P 𝔓 hSP hcent hgt

  have hne : algebraMap S F (g • t) ≠ 0 := by
    intro h0
    apply hu.ne_zero
    exact Subtype.ext h0
  have hinv : (algebraMap S F (g • t))⁻¹ ∈ P := by
    have hn : (algebraMap S F (g • t)) ∉ P.nonunits := fun hn => hgt ((hcent _).mp hn)
    rw [ValuationSubring.mem_nonunits_iff_or, not_or, not_not] at hn
    exact hn.2

  have heq : g • (e : F) = algebraMap S F (g • s) * (algebraMap S F (g • t))⁻¹ := by
    have h1 : g • ((e : F) * algebraMap S F t) = g • algebraMap S F s := by rw [hst]
    rw [smul_mul', hGSF, hGSF] at h1
    field_simp
    exact h1
  rw [heq]
  exact P.mul_mem _ _ (hSP _) hinv

end InertiaDict

open InertiaDict in
theorem solution
    {R S F : Type*} [CommRing R] [CommRing S] [Field F] [Algebra R S] [Algebra S F] [IsFractionRing S F]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G S] [MulSemiringAction G F]
    (hGSF : ∀ (g : G) (s : S), g • algebraMap S F s = algebraMap S F (g • s))
    (𝔓 : Ideal S) (P : ValuationSubring F)
    (hSP : ∀ s : S, algebraMap S F s ∈ P)
    (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    (hfrac : ∀ e : ↥P, ∃ s t : S, t ∉ 𝔓 ∧ (e : F) * algebraMap S F t = algebraMap S F s) :
    (∀ g : G, (g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits) ↔ g ∈ 𝔓.inertia G) ∧
    (∀ [IsGaloisGroup G R S] [IsDedekindDomain R] [IsDedekindDomain S] [Module.Finite R S]
        [Module.IsTorsionFree R S] (p : Ideal R) [𝔓.LiesOver p] [𝔓.IsMaximal]
        [Algebra.IsSeparable (R ⧸ p) (S ⧸ 𝔓)], p ≠ ⊥ →
      Nat.card {g : G // g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits} = p.ramificationIdxIn S) := by

  have key : ∀ g : G, g ∈ 𝔓.inertia G → (g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits) := by
    intro g hg
    have hgi : g⁻¹ ∈ 𝔓.inertia G := inv_mem hg
    have hstab : g • P = P := by
      apply le_antisymm
      · intro x hx
        rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem] at hx
        have := smul_mem_of_mem_inertia hGSF 𝔓 P hSP hcent hfrac hg ⟨g⁻¹ • x, hx⟩
        simpa using this
      · intro x hx
        rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem]
        exact smul_mem_of_mem_inertia hGSF 𝔓 P hSP hcent hfrac hgi ⟨x, hx⟩
    refine ⟨hstab, fun e => ?_⟩
    obtain ⟨s, t, ht, hst⟩ := hfrac e
    have hgt : g • t ∉ 𝔓 := fun h => ht ((mem_iff_smul_mem hg t).mp h)
    have hge : g • (e : F) ∈ P := smul_mem_of_mem_inertia hGSF 𝔓 P hSP hcent hfrac hg e

    set d : ↥P := ⟨g • (e : F) - e, P.sub_mem hge e.2⟩ with hd
    set T : ↥P := ⟨algebraMap S F t, hSP t⟩ with hT
    set T' : ↥P := ⟨algebraMap S F (g • t), hSP (g • t)⟩ with hT'
    have huT : IsUnit T := isUnit_of_not_mem P 𝔓 hSP hcent ht
    have huT' : IsUnit T' := isUnit_of_not_mem P 𝔓 hSP hcent hgt

    have hnum : (g • s - s) * t - s * (g • t - t) ∈ 𝔓 :=
      𝔓.sub_mem (𝔓.mul_mem_right _ (hg s)) (𝔓.mul_mem_left _ (hg t))
    have hprod : d * (T' * T) = ⟨algebraMap S F ((g • s - s) * t - s * (g • t - t)), hSP _⟩ := by
      apply Subtype.ext
      change (g • (e : F) - e) * (algebraMap S F (g • t) * algebraMap S F t) = algebraMap S F _
      have h1 : g • ((e : F) * algebraMap S F t) = g • algebraMap S F s := by rw [hst]
      rw [smul_mul', hGSF, hGSF] at h1
      simp only [map_sub, map_mul]
      linear_combination (algebraMap S F t) * h1 - (algebraMap S F (g • t)) * hst
    have hmax : d * (T' * T) ∈ IsLocalRing.maximalIdeal ↥P := by
      rw [hprod, ← P.coe_mem_nonunits_iff]
      exact (hcent _).mpr hnum
    have hdmax : d ∈ IsLocalRing.maximalIdeal ↥P :=
      (Ideal.mul_unit_mem_iff_mem _ (huT'.mul huT)).mp hmax
    have := (P.coe_mem_nonunits_iff).mpr hdmax
    simpa [hd] using this
  have h1 : ∀ g : G, (g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits) ↔ g ∈ 𝔓.inertia G := by
    intro g
    refine ⟨fun ⟨_, hres⟩ => ?_, key g⟩
    intro s
    have h := hres ⟨algebraMap S F s, hSP s⟩
    change g • algebraMap S F s - algebraMap S F s ∈ P.nonunits at h
    rw [hGSF, ← map_sub] at h
    exact (hcent _).mp h
  refine ⟨h1, ?_⟩
  intro _ _ _ _ _ p _ _ _ hp
  have hc : Nat.card {g : G // g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits} = Nat.card ↥(𝔓.inertia G) :=
    Nat.card_congr (Equiv.subtypeEquivRight fun g => h1 g)
  rw [hc]
  exact Ideal.card_inertia_eq_ramificationIdxIn' p hp 𝔓

end S_ValuationSubring_smul_eq_and_forall_smul_sub_mem_nonunits_iff_mem_inertia_and_card_eq_ramificationIdxIn
end P2MW

-- merged from Theorems/Thm_ValuationSubring_smul_eq_and_forall_smul_sub_mem_nonunits_iff_mem_inertia_and_card_eq_ramificationIdxIn.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem ValuationSubring.smul_eq_and_forall_smul_sub_mem_nonunits_iff_mem_inertia_and_card_eq_ramificationIdxIn
    {R S F : Type*} [CommRing R] [CommRing S] [Field F] [Algebra R S] [Algebra S F] [IsFractionRing S F]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G S] [MulSemiringAction G F]
    (hGSF : ∀ (g : G) (s : S), g • algebraMap S F s = algebraMap S F (g • s))
    (𝔓 : Ideal S) (P : ValuationSubring F)
    (hSP : ∀ s : S, algebraMap S F s ∈ P)
    (hcent : ∀ s : S, algebraMap S F s ∈ P.nonunits ↔ s ∈ 𝔓)
    (hfrac : ∀ e : ↥P, ∃ s t : S, t ∉ 𝔓 ∧ (e : F) * algebraMap S F t = algebraMap S F s) :
    (∀ g : G, (g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits) ↔ g ∈ 𝔓.inertia G) ∧
    (∀ [IsGaloisGroup G R S] [IsDedekindDomain R] [IsDedekindDomain S] [Module.Finite R S]
        [Module.IsTorsionFree R S] (p : Ideal R) [𝔓.LiesOver p] [𝔓.IsMaximal]
        [Algebra.IsSeparable (R ⧸ p) (S ⧸ 𝔓)], p ≠ ⊥ →
      Nat.card {g : G // g • P = P ∧ ∀ e : ↥P, g • (e : F) - e ∈ P.nonunits} = p.ramificationIdxIn S) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_smul_eq_and_forall_smul_sub_mem_nonunits_iff_mem_inertia_and_card_eq_ramificationIdxIn.solution

end
