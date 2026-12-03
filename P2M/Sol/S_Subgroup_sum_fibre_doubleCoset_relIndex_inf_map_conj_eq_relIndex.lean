import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex

set_option autoImplicit false

namespace DoubleCosetFibre

open scoped Pointwise
open MulAction

variable {G : Type*} [Group G]

def stabH (H K : Subgroup G) (g : G) : Subgroup G := H ⊓ K.map (MulAut.conj g).toMonoidHom

theorem mem_stabH {H K : Subgroup G} {g h : G} : h ∈ stabH H K g ↔ h ∈ H ∧ g⁻¹ * h * g ∈ K := by
  unfold stabH
  rw [Subgroup.mem_inf, Subgroup.mem_map]
  constructor
  · rintro ⟨hH, k, hk, rfl⟩
    refine ⟨hH, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group
    exact hk
  · rintro ⟨hH, hk⟩
    refine ⟨hH, g⁻¹ * h * g, hk, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group

theorem stabH_mul (H K : Subgroup G) (g h k : G) (hh : h ∈ H) (hk : k ∈ K) :
    stabH H K (h * g * k) = (stabH H K g).map (MulAut.conj h).toMonoidHom := by
  ext y
  rw [mem_stabH, Subgroup.mem_map]
  constructor
  · rintro ⟨hyH, hyK⟩
    refine ⟨h⁻¹ * y * h, ?_, ?_⟩
    · rw [mem_stabH]
      refine ⟨H.mul_mem (H.mul_mem (H.inv_mem hh) hyH) hh, ?_⟩
      have : g⁻¹ * (h⁻¹ * y * h) * g = k * ((h * g * k)⁻¹ * y * (h * g * k)) * k⁻¹ := by group
      rw [this]
      exact K.mul_mem (K.mul_mem hk hyK) (K.inv_mem hk)
    · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
  · rintro ⟨z, hz, rfl⟩
    rw [mem_stabH] at hz
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    refine ⟨H.mul_mem (H.mul_mem hh hz.1) (H.inv_mem hh), ?_⟩
    have : (h * g * k)⁻¹ * (h * z * h⁻¹) * (h * g * k) = k⁻¹ * (g⁻¹ * z * g) * k := by group
    rw [this]
    exact K.mul_mem (K.mul_mem (K.inv_mem hk) hz.2) hk

theorem stabH_mul_right (H K : Subgroup G) (g k : G) (hk : k ∈ K) : stabH H K (g * k) = stabH H K g := by
  ext y
  rw [mem_stabH, mem_stabH]
  constructor
  · rintro ⟨hyH, hyK⟩
    refine ⟨hyH, ?_⟩
    have : g⁻¹ * y * g = k * ((g * k)⁻¹ * y * (g * k)) * k⁻¹ := by group
    rw [this]
    exact K.mul_mem (K.mul_mem hk hyK) (K.inv_mem hk)
  · rintro ⟨hyH, hyK⟩
    refine ⟨hyH, ?_⟩
    have : (g * k)⁻¹ * y * (g * k) = k⁻¹ * (g⁻¹ * y * g) * k := by group
    rw [this]
    exact K.mul_mem (K.mul_mem (K.inv_mem hk) hyK) hk

theorem relIndex_stabH_mul (H K K' : Subgroup G) (hK : K' ≤ K) (g h k : G) (hh : h ∈ H) (hk : k ∈ K') :
    (stabH H K' (h * g * k)).relIndex (stabH H K (h * g * k)) = (stabH H K' g).relIndex (stabH H K g) := by
  rw [stabH_mul H K' g h k hh hk, stabH_mul H K g h k hh (hK hk)]
  exact Subgroup.relIndex_map_map_of_injective _ _ (MulAut.conj h).injective

section PartOne

variable (H K K' : Subgroup G) (hK : K' ≤ K) (x : G)

include hK

omit hK in

abbrev Fibre : Type _ :=
  {c : DoubleCoset.Quotient (H : Set G) (K' : Set G) // DoubleCoset.mk H K c.out = DoubleCoset.mk H K x}

omit hK in

def toK : stabH H K x →* K where
  toFun h := ⟨x⁻¹ * h * x, (mem_stabH.mp h.2).2⟩
  map_one' := by apply Subtype.ext; simp
  map_mul' a b := by apply Subtype.ext; simp only [Subgroup.coe_mul]; group

omit hK in
scoped instance actY : MulAction (stabH H K x) (K ⧸ K'.subgroupOf K) :=
  MulAction.compHom _ (toK H K x)

omit hK in
theorem smul_mk (h : stabH H K x) (k : K) :
    h • (QuotientGroup.mk k : K ⧸ K'.subgroupOf K) = QuotientGroup.mk (toK H K x h * k) := rfl

def psi : K ⧸ K'.subgroupOf K → Fibre H K K' x :=
  Quotient.lift (fun k : K => (⟨DoubleCoset.mk H K' (x * k), by
      obtain ⟨h, k', hh, hk', he⟩ := (DoubleCoset.mk_out_eq_mul H K' (x * k))
      rw [he, DoubleCoset.eq]
      exact ⟨h⁻¹, H.inv_mem hh, ((k : G) * k')⁻¹, K.inv_mem (K.mul_mem k.2 (hK hk')), by group⟩⟩ : Fibre H K K' x))
    (by
      intro k₁ k₂ hrel
      apply Subtype.ext
      simp only
      rw [DoubleCoset.eq]
      have : (k₁⁻¹ * k₂ : K) ∈ K'.subgroupOf K := QuotientGroup.leftRel_apply.mp hrel
      rw [Subgroup.mem_subgroupOf] at this
      exact ⟨1, H.one_mem, k₁⁻¹ * k₂, this, by simp [mul_assoc]⟩)

theorem psi_mk (k : K) : (psi H K K' hK x (QuotientGroup.mk k) : Fibre H K K' x).1 = DoubleCoset.mk H K' (x * k) := rfl

theorem psi_surjective : Function.Surjective (psi H K K' hK x) := by
  rintro ⟨c, hc⟩
  have hout := DoubleCoset.out_eq' H K' c

  obtain ⟨h, hh, k, hk, he⟩ := (DoubleCoset.eq H K _ _).mp hc.symm

  refine ⟨QuotientGroup.mk ⟨k, hk⟩, ?_⟩
  apply Subtype.ext
  simp only [psi_mk]
  rw [← hout, DoubleCoset.eq]
  exact ⟨h, hh, 1, K'.one_mem, by rw [he]; group⟩

theorem psi_eq_psi_iff (k₁ k₂ : K) :
    psi H K K' hK x (QuotientGroup.mk k₁) = psi H K K' hK x (QuotientGroup.mk k₂) ↔
      ∃ h : stabH H K x, h • (QuotientGroup.mk k₁ : K ⧸ K'.subgroupOf K) = QuotientGroup.mk k₂ := by
  constructor
  · intro he
    have he' := congrArg Subtype.val he
    simp only [psi_mk] at he'
    rw [DoubleCoset.eq] at he'
    obtain ⟨h, hh, k', hk', he'⟩ := he'

    have hhx : h ∈ stabH H K x := by
      rw [mem_stabH]
      refine ⟨hh, ?_⟩
      have e3 : k' = (h * (x * k₁))⁻¹ * (x * k₂) := by rw [he']; group
      have : x⁻¹ * h * x = (k₂ : G) * k'⁻¹ * (k₁ : G)⁻¹ := by rw [e3]; group
      rw [this]
      exact K.mul_mem (K.mul_mem k₂.2 (K.inv_mem (hK hk'))) (K.inv_mem k₁.2)
    refine ⟨⟨h, hhx⟩, ?_⟩
    rw [smul_mk, QuotientGroup.eq, Subgroup.mem_subgroupOf]
    show ((x⁻¹ * h * x * k₁ : G))⁻¹ * k₂ ∈ K'
    have e3 : k' = (h * (x * k₁))⁻¹ * (x * k₂) := by rw [he']; group
    have : ((x⁻¹ * h * x * k₁ : G))⁻¹ * k₂ = k' := by rw [e3]; group
    rw [this]; exact hk'
  · rintro ⟨h, hh⟩
    rw [← hh, smul_mk]
    apply Subtype.ext
    simp only [psi_mk]
    rw [DoubleCoset.eq]
    refine ⟨h, (mem_stabH.mp h.2).1, 1, K'.one_mem, ?_⟩
    show (x * (x⁻¹ * (h : G) * x * k₁) : G) = h * (x * k₁) * 1
    group

theorem psi_smul (h : stabH H K x) (y : K ⧸ K'.subgroupOf K) :
    psi H K K' hK x (h • y) = psi H K K' hK x y := by
  induction y using QuotientGroup.induction_on with
  | H k => exact ((psi_eq_psi_iff H K K' hK x k (toK H K x h * k)).mpr ⟨h, rfl⟩).symm

noncomputable def orbitEquiv : orbitRel.Quotient (stabH H K x) (K ⧸ K'.subgroupOf K) ≃ Fibre H K K' x :=
  Equiv.ofBijective
    (Quotient.lift (fun y => psi H K K' hK x y) (by
      intro y₁ y₂ hrel
      obtain ⟨h, rfl⟩ := hrel
      exact psi_smul H K K' hK x h y₂))
    ⟨by
      intro O₁ O₂ he
      induction O₁ using Quotient.inductionOn with
      | h y₁ =>
      induction O₂ using Quotient.inductionOn with
      | h y₂ =>
      induction y₁ using QuotientGroup.induction_on with
      | H k₁ =>
      induction y₂ using QuotientGroup.induction_on with
      | H k₂ =>
      obtain ⟨h, hh⟩ := (psi_eq_psi_iff H K K' hK x k₁ k₂).mp he
      exact Quotient.sound ⟨h⁻¹, by rw [← hh]; exact inv_smul_smul h _⟩,
     by
      intro c
      obtain ⟨y, rfl⟩ := psi_surjective H K K' hK x c
      exact ⟨Quotient.mk _ y, rfl⟩⟩

theorem stabilizer_eq (k : K) :
    (stabilizer (stabH H K x) (QuotientGroup.mk k : K ⧸ K'.subgroupOf K)).map (stabH H K x).subtype =
      stabH H K' (x * k) := by
  ext g
  rw [Subgroup.mem_map, mem_stabH]
  constructor
  · rintro ⟨h, hh, rfl⟩
    rw [mem_stabilizer_iff, smul_mk, QuotientGroup.eq, Subgroup.mem_subgroupOf] at hh
    have hh' := hh
    refine ⟨(mem_stabH.mp h.2).1, ?_⟩
    show (x * (k : G))⁻¹ * (h : G) * (x * k) ∈ K'

    have : (x * k : G)⁻¹ * h * (x * k) = (((toK H K x h * k : K) : G)⁻¹ * k)⁻¹ := by
      show (x * k : G)⁻¹ * h * (x * k) = ((x⁻¹ * h * x * k : G)⁻¹ * k)⁻¹
      group
    rw [this]
    exact K'.inv_mem hh'
  · rintro ⟨hgH, hgK'⟩
    have hgx : g ∈ stabH H K x := by
      rw [mem_stabH]
      refine ⟨hgH, ?_⟩
      have : x⁻¹ * g * x = (k : G) * ((x * k)⁻¹ * g * (x * k)) * (k : G)⁻¹ := by group
      rw [this]
      exact K.mul_mem (K.mul_mem k.2 (hK hgK')) (K.inv_mem k.2)
    refine ⟨⟨g, hgx⟩, ?_, rfl⟩
    rw [mem_stabilizer_iff, smul_mk, QuotientGroup.eq, Subgroup.mem_subgroupOf]
    show ((x⁻¹ * g * x * k : G))⁻¹ * k ∈ K'
    have : ((x⁻¹ * g * x * k : G))⁻¹ * k = ((x * k)⁻¹ * g * (x * k))⁻¹ := by group
    rw [this]
    exact K'.inv_mem hgK'

theorem relIndex_eq_card_orbit (k : K) [Finite (K ⧸ K'.subgroupOf K)] :
    (stabH H K' (x * k)).relIndex (stabH H K x) =
      Nat.card (orbit (stabH H K x) (QuotientGroup.mk k : K ⧸ K'.subgroupOf K)) := by
  rw [Subgroup.relIndex, ← stabilizer_eq H K K' hK x k, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective (Subgroup.subtype_injective _), index_stabilizer,
    ← Nat.card_coe_set_eq]

omit hK in

theorem card_eq_sum_card_orbits [Fintype (K ⧸ K'.subgroupOf K)]
    [Fintype (orbitRel.Quotient (stabH H K x) (K ⧸ K'.subgroupOf K))] :
    Fintype.card (K ⧸ K'.subgroupOf K) =
      ∑ O : orbitRel.Quotient (stabH H K x) (K ⧸ K'.subgroupOf K), Nat.card (orbit (stabH H K x) O.out) := by
  classical
  rw [Fintype.card_congr (selfEquivSigmaOrbits (stabH H K x) (K ⧸ K'.subgroupOf K)), Fintype.card_sigma]
  refine Finset.sum_congr rfl fun O _ => ?_
  rw [Nat.card_eq_fintype_card]

theorem sum_fibre_relIndex_stabH_eq_relIndex [K'.IsFiniteRelIndex K]
    [Fintype (Fibre H K K' x)] :
    ∑ c : Fibre H K K' x, (stabH H K' c.1.out).relIndex (stabH H K c.1.out) = K'.relIndex K := by
  classical
  haveI : Finite (K ⧸ K'.subgroupOf K) := Subgroup.finite_quotient_of_finiteIndex
  haveI : Fintype (K ⧸ K'.subgroupOf K) := Fintype.ofFinite _
  haveI : Fintype (orbitRel.Quotient (stabH H K x) (K ⧸ K'.subgroupOf K)) :=
    Fintype.ofEquiv _ (orbitEquiv H K K' hK x).symm

  rw [← Fintype.sum_equiv (orbitEquiv H K K' hK x)
    (fun O => Nat.card (orbit (stabH H K x) O.out))
    (fun c => (stabH H K' c.1.out).relIndex (stabH H K c.1.out)) ?_]
  · rw [← card_eq_sum_card_orbits H K K' x, Subgroup.relIndex, Subgroup.index, Nat.card_eq_fintype_card]
  · intro O
    induction O using Quotient.inductionOn with
    | h y =>
    induction y using QuotientGroup.induction_on with
    | H k =>
    show Nat.card (orbit (stabH H K x)
        (Quotient.mk (orbitRel (stabH H K x) (K ⧸ K'.subgroupOf K)) (QuotientGroup.mk k : K ⧸ K'.subgroupOf K)).out) =
      (stabH H K' (DoubleCoset.mk H K' (x * (k : G))).out).relIndex (stabH H K (DoubleCoset.mk H K' (x * (k : G))).out)
    obtain ⟨h₀, hh₀⟩ : ∃ h₀ : stabH H K x, h₀ • (QuotientGroup.mk k : K ⧸ K'.subgroupOf K) =
        (Quotient.mk (orbitRel (stabH H K x) (K ⧸ K'.subgroupOf K)) (QuotientGroup.mk k : K ⧸ K'.subgroupOf K)).out :=
      orbitRel_apply.mp (Quotient.mk_out (s := orbitRel (stabH H K x) (K ⧸ K'.subgroupOf K))
        (QuotientGroup.mk k : K ⧸ K'.subgroupOf K))
    rw [← hh₀, orbit_smul, ← relIndex_eq_card_orbit H K K' hK x k]
    obtain ⟨h, k', hh, hk', he⟩ := DoubleCoset.mk_out_eq_mul H K' (x * k)
    rw [he, relIndex_stabH_mul H K K' hK (x * k) h k' hh hk', stabH_mul_right H K x k k.2]

end PartOne

section Harmonic

variable (H K K₁ K₂ K₁₂ : Subgroup G) (hK₁ : K₁ ≤ K) (hK₂ : K₂ ≤ K)
  (h₁ : K₁₂ ≤ K₁) (h₂ : K₁₂ ≤ K₂) (hinf : K₁ ⊓ K₂ ≤ K₁₂)
  (hsurj : ∀ k : K, ∃ k₁ : K₁, ((k₁ : G)⁻¹ * k) ∈ K₂) (z : G)

variable (y : G) (hyz : DoubleCoset.mk H K z = DoubleCoset.mk H K y)

end Harmonic

end DoubleCosetFibre
p2m_reactivate "P2MW.S_Subgroup_sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex.DoubleCosetFibre"

open MulAction in
theorem solution
    {G : Type*} [Group G] (H K K' : Subgroup G) (hK : K' ≤ K) (x : G) [K'.IsFiniteRelIndex K]
    [Fintype {c : DoubleCoset.Quotient (H : Set G) (K' : Set G) // DoubleCoset.mk H K c.out = DoubleCoset.mk H K x}] :
    ∑ c : {c : DoubleCoset.Quotient (H : Set G) (K' : Set G) // DoubleCoset.mk H K c.out = DoubleCoset.mk H K x},
      (H ⊓ K'.map (MulAut.conj c.1.out).toMonoidHom).relIndex (H ⊓ K.map (MulAut.conj c.1.out).toMonoidHom) =
        K'.relIndex K :=
  DoubleCosetFibre.sum_fibre_relIndex_stabH_eq_relIndex H K K' hK x

end S_Subgroup_sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex
end P2MW

-- merged from Theorems/Thm_Subgroup_sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex.lean
section
set_option autoImplicit false

open MulAction

theorem Subgroup.sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex
    {G : Type*} [Group G] (H K K' : Subgroup G) (hK : K' ≤ K) (x : G) [K'.IsFiniteRelIndex K]
    [Fintype {c : DoubleCoset.Quotient (H : Set G) (K' : Set G) // DoubleCoset.mk H K c.out = DoubleCoset.mk H K x}] :
    ∑ c : {c : DoubleCoset.Quotient (H : Set G) (K' : Set G) // DoubleCoset.mk H K c.out = DoubleCoset.mk H K x},
      (H ⊓ K'.map (MulAut.conj c.1.out).toMonoidHom).relIndex (H ⊓ K.map (MulAut.conj c.1.out).toMonoidHom) =
        K'.relIndex K := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_sum_fibre_doubleCoset_relIndex_inf_map_conj_eq_relIndex.solution

end
