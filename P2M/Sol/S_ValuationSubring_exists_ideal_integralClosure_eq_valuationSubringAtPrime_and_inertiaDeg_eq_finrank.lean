import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.Integral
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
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

namespace P2MW.S_ValuationSubring_exists_ideal_integralClosure_eq_valuationSubringAtPrime_and_inertiaDeg_eq_finrank

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

open IsDedekindDomain

theorem solution
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {F : Type*} [Field F] [Algebra O F] [FaithfulSMul O F]
    [IsDedekindDomain ↥(integralClosure O F)] [IsFractionRing ↥(integralClosure O F) F]
    (W : ValuationSubring F) (hOW : ∀ x : O, algebraMap O F x ∈ W)
    (hmW : ∀ x ∈ IsLocalRing.maximalIdeal O, algebraMap O F x ∈ W.nonunits)
    {k Ω : Type*} [Field k] [Field Ω] [Algebra k Ω]
    (red : ↥W →+* Ω) (hker : RingHom.ker red = IsLocalRing.maximalIdeal ↥W)
    (K₀ K : IntermediateField k Ω)
    (hK₀ : ∀ z : Ω, z ∈ K₀ ↔ ∃ x : O, red ⟨algebraMap O F x, hOW x⟩ = z)
    (hK : ∀ z : Ω, z ∈ K ↔ ∃ w : ↥W, red w = z) :
    ∃ (𝔓 : Ideal ↥(integralClosure O F)) (h𝔓 : 𝔓.IsPrime) (h0 : 𝔓 ≠ ⊥),
      (∀ b : ↥(integralClosure O F), b ∈ 𝔓 ↔ ((b : F) ∈ W.nonunits)) ∧
      𝔓.LiesOver (IsLocalRing.maximalIdeal O) ∧
      W = IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime F ⟨𝔓, h𝔓, h0⟩ ∧
      ∃ hle : K₀ ≤ K, (IsLocalRing.maximalIdeal O).inertiaDeg' 𝔓 =
        Module.finrank ↥K₀ ↥(IntermediateField.extendScalars hle) := by
  classical
  set B := integralClosure O F with hBdef
  have hOF : Function.Injective (algebraMap O F) := FaithfulSMul.algebraMap_injective O F

  have hvI : W.valuation.Integers ↥W :=
    { hom_inj := Subtype.val_injective
      map_le_one := fun a => W.valuation_le_one a
      exists_of_le_one := fun r hr => ⟨⟨r, W.mem_of_valuation_le_one r hr⟩, rfl⟩ }

  let φO : O →+* ↥W := (algebraMap O F).codRestrict W.toSubring hOW
  have hφO : ∀ x : O, ((φO x : ↥W) : F) = algebraMap O F x := fun _ => rfl

  have hBW : ∀ b : ↥B, (b : F) ∈ W := by
    intro b
    have hb : IsIntegral O (b : F) := b.2
    obtain ⟨q, hqm, hqb⟩ := hb
    have hbW : IsIntegral ↥W (b : F) := by
      refine ⟨q.map φO, hqm.map φO, ?_⟩
      rw [Polynomial.eval₂_map]
      exact hqb
    have := hvI.mem_of_integral hbW
    rw [Valuation.mem_integer_iff] at this
    exact (W.valuation_le_one_iff _).mp this
  let φ : ↥B →+* ↥W := (Subalgebra.val B).toRingHom.codRestrict W.toSubring hBW
  have hφ : ∀ b : ↥B, ((φ b : ↥W) : F) = (b : F) := fun _ => rfl
  have hφalg : ∀ x : O, φ (algebraMap O ↥B x) = φO x := fun x => Subtype.ext rfl

  let 𝔓 : Ideal ↥B := (IsLocalRing.maximalIdeal ↥W).comap φ
  have hmem𝔓 : ∀ b : ↥B, b ∈ 𝔓 ↔ (b : F) ∈ W.nonunits := by
    intro b
    rw [Ideal.mem_comap, ← hφ b, ValuationSubring.coe_mem_nonunits_iff]
  haveI h𝔓p : 𝔓.IsPrime := Ideal.IsPrime.comap _

  have hcentreO : ∀ x : O, algebraMap O F x ∈ W.nonunits ↔ x ∈ IsLocalRing.maximalIdeal O := by
    intro x
    refine ⟨fun h => ?_, fun h => hmW x h⟩
    by_contra hx
    have hu : IsUnit x := by
      by_contra hnu
      exact hx ((IsLocalRing.mem_maximalIdeal x).mpr hnu)
    obtain ⟨u, rfl⟩ := hu
    rcases (ValuationSubring.mem_nonunits_iff_or W).mp h with h0 | hninv
    · exact (map_ne_zero_iff _ hOF).mpr (Units.ne_zero u) h0
    · apply hninv
      rw [← map_units_inv]
      exact hOW _

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible O
  have hϖ𝔪 : ϖ ∈ IsLocalRing.maximalIdeal O := (IsLocalRing.mem_maximalIdeal ϖ).mpr hϖ.not_isUnit
  have hϖF : algebraMap O F ϖ ≠ 0 := (map_ne_zero_iff _ hOF).mpr hϖ.ne_zero
  have hcoeO : ∀ x : O, ((algebraMap O ↥B x : ↥B) : F) = algebraMap O F x := fun _ => rfl
  have hϖ𝔓 : algebraMap O ↥B ϖ ∈ 𝔓 := by
    rw [hmem𝔓, hcoeO]; exact hmW ϖ hϖ𝔪
  have h0 : 𝔓 ≠ ⊥ := by
    intro h
    rw [h, Ideal.mem_bot] at hϖ𝔓
    apply hϖF
    rw [← hcoeO, hϖ𝔓]; rfl

  have hover : 𝔓.LiesOver (IsLocalRing.maximalIdeal O) := by
    refine ⟨?_⟩
    ext x
    rw [Ideal.mem_comap, hmem𝔓, hcoeO, hcentreO]

  let v : HeightOneSpectrum ↥B := ⟨𝔓, h𝔓p, h0⟩
  have hVW : HeightOneSpectrum.valuationSubringAtPrime F v ≤ W := by
    intro x hx
    have hx' : x ∈ (HeightOneSpectrum.valuationSubringAtPrime F v).toSubring := hx
    rw [HeightOneSpectrum.valuationSubringAtPrime_toSubring] at hx'
    obtain ⟨a, s, hs, rfl⟩ := hx'
    have hsn : ((s : ↥B) : F) ∉ W.nonunits := fun h => hs ((hmem𝔓 s).mpr h)
    have hsinv : ((s : ↥B) : F)⁻¹ ∈ W := by
      by_contra h
      exact hsn ((ValuationSubring.mem_nonunits_iff_or W).mpr (Or.inr h))
    exact mul_mem (hBW a) hsinv
  have hWtop : W ≠ ⊤ := by
    intro h
    rcases (ValuationSubring.mem_nonunits_iff_or W).mp (hmW ϖ hϖ𝔪) with h0' | hninv
    · exact hϖF h0'
    · exact hninv (by rw [h]; exact Subring.mem_top _)
  have hWeq : W = HeightOneSpectrum.valuationSubringAtPrime F v :=
    (ValuationSubring.eq_of_le_of_ne_top (HeightOneSpectrum.valuationSubringAtPrime F v) hVW hWtop).symm

  have hle : K₀ ≤ K := by
    intro z hz
    obtain ⟨x, rfl⟩ := (hK₀ z).mp hz
    exact (hK _).mpr ⟨_, rfl⟩

  let redO : O →+* Ω := red.comp φO
  let redB : ↥B →+* Ω := red.comp φ
  have hredO_zero : ∀ x : O, redO x = 0 ↔ x ∈ IsLocalRing.maximalIdeal O := by
    intro x
    show red (φO x) = 0 ↔ _
    rw [← RingHom.mem_ker, hker, ← ValuationSubring.coe_mem_nonunits_iff, hφO, hcentreO]
  have hredB_zero : ∀ b : ↥B, redB b = 0 ↔ b ∈ 𝔓 := by
    intro b
    show red (φ b) = 0 ↔ _
    rw [← RingHom.mem_ker, hker, Ideal.mem_comap]

  haveI h𝔓max : 𝔓.IsMaximal := h𝔓p.isMaximal h0
  letI : Field (↥B ⧸ 𝔓) := Ideal.Quotient.field 𝔓
  haveI := hover

  have hredO_mem : ∀ x : O, redO x ∈ K₀ := fun x => (hK₀ _).mpr ⟨x, rfl⟩
  let ψO : O →+* ↥K₀ := redO.codRestrict K₀ hredO_mem
  let iO : O ⧸ IsLocalRing.maximalIdeal O →+* ↥K₀ :=
    Ideal.Quotient.lift _ ψO (fun x hx => Subtype.ext ((hredO_zero x).mpr hx))
  have hiO_mk : ∀ x : O, ((iO (Ideal.Quotient.mk _ x) : ↥K₀) : Ω) = redO x := fun _ => rfl
  have hiO_bij : Function.Bijective iO := by
    constructor
    · rw [RingHom.injective_iff_ker_eq_bot, eq_bot_iff]
      intro x hx
      obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
      rw [RingHom.mem_ker] at hx
      have : redO x = 0 := by rw [← hiO_mk, hx]; rfl
      rw [Ideal.mem_bot, Ideal.Quotient.eq_zero_iff_mem]
      exact (hredO_zero x).mp this
    · intro z
      obtain ⟨x, hx⟩ := (hK₀ (z : Ω)).mp z.2
      exact ⟨Ideal.Quotient.mk _ x, Subtype.ext (by rw [hiO_mk]; exact hx)⟩
  let i : O ⧸ IsLocalRing.maximalIdeal O ≃+* ↥K₀ := RingEquiv.ofBijective iO hiO_bij

  have hredB_mem : ∀ b : ↥B, redB b ∈ IntermediateField.extendScalars hle := fun b =>
    (IntermediateField.mem_extendScalars _).mpr ((hK _).mpr ⟨φ b, rfl⟩)
  let ψB : ↥B →+* ↥(IntermediateField.extendScalars hle) :=
    redB.codRestrict (IntermediateField.extendScalars hle) hredB_mem
  let jB : ↥B ⧸ 𝔓 →+* ↥(IntermediateField.extendScalars hle) :=
    Ideal.Quotient.lift _ ψB (fun b hb => Subtype.ext ((hredB_zero b).mpr hb))
  have hjB_mk : ∀ b : ↥B, ((jB (Ideal.Quotient.mk _ b) : ↥(IntermediateField.extendScalars hle)) : Ω)
      = redB b := fun _ => rfl
  have hjB_bij : Function.Bijective jB := by
    constructor
    · exact jB.injective
    · intro z
      have hz : (z : Ω) ∈ K := (IntermediateField.mem_extendScalars _).mp z.2
      obtain ⟨w, hw⟩ := (hK (z : Ω)).mp hz

      have hwV : (w : F) ∈ HeightOneSpectrum.valuationSubringAtPrime F v := hWeq ▸ w.2
      have hw' : (w : F) ∈ (HeightOneSpectrum.valuationSubringAtPrime F v).toSubring := hwV
      rw [HeightOneSpectrum.valuationSubringAtPrime_toSubring] at hw'
      obtain ⟨a, s, hs, hws⟩ := hw'
      have hs0 : redB s ≠ 0 := fun h => hs ((hredB_zero s).mp h)
      have hws' : (w : ↥W) * φ s = φ a := by
        apply Subtype.ext
        show (w : F) * (s : F) = (a : F)
        rw [hws, mul_assoc]
        have hsF : ((s : ↥B) : F) ≠ 0 := by
          intro h; apply hs0; show red (φ s) = 0
          have : φ s = 0 := Subtype.ext h
          rw [this, map_zero]
        rw [show algebraMap (↥B) F s = (s : F) from rfl, inv_mul_cancel₀ hsF, mul_one]; rfl
      have hred_w : red w = redB a * (redB s)⁻¹ := by
        rw [eq_mul_inv_iff_mul_eq₀ hs0]
        show red w * red (φ s) = red (φ a)
        rw [← map_mul, hws']
      refine ⟨Ideal.Quotient.mk _ a * (Ideal.Quotient.mk _ s)⁻¹, Subtype.ext ?_⟩
      rw [map_mul, map_inv₀]
      show ((jB (Ideal.Quotient.mk 𝔓 a) : ↥(IntermediateField.extendScalars hle)) : Ω) *
          ((jB (Ideal.Quotient.mk 𝔓 s))⁻¹ : ↥(IntermediateField.extendScalars hle)) = (z : Ω)
      rw [IntermediateField.coe_inv, hjB_mk, hjB_mk, ← hred_w, hw]
  let jj : ↥B ⧸ 𝔓 ≃+* ↥(IntermediateField.extendScalars hle) := RingEquiv.ofBijective jB hjB_bij

  have hc : (algebraMap ↥K₀ ↥(IntermediateField.extendScalars hle)).comp i.toRingHom =
      jj.toRingHom.comp (algebraMap (O ⧸ IsLocalRing.maximalIdeal O) (↥B ⧸ 𝔓)) := by
    apply RingHom.ext
    intro x
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
    apply Subtype.ext
    show ((iO (Ideal.Quotient.mk _ x) : ↥K₀) : Ω) =
      ((jB (algebraMap (O ⧸ IsLocalRing.maximalIdeal O) (↥B ⧸ 𝔓) (Ideal.Quotient.mk _ x)) :
        ↥(IntermediateField.extendScalars hle)) : Ω)
    rw [hiO_mk]
    show redO x = ((jB (Ideal.Quotient.mk 𝔓 (algebraMap O ↥B x)) : ↥(IntermediateField.extendScalars hle)) : Ω)
    rw [hjB_mk]
    show red (φO x) = red (φ (algebraMap O ↥B x))
    rw [hφalg]
  refine ⟨𝔓, h𝔓p, h0, hmem𝔓, hover, hWeq, hle, ?_⟩
  rw [Ideal.inertiaDeg_algebraMap]
  exact Algebra.finrank_eq_of_equiv_equiv i jj hc

end S_ValuationSubring_exists_ideal_integralClosure_eq_valuationSubringAtPrime_and_inertiaDeg_eq_finrank
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_ideal_integralClosure_eq_valuationSubringAtPrime_and_inertiaDeg_eq_finrank.lean
section
set_option autoImplicit false

theorem ValuationSubring.exists_ideal_integralClosure_eq_valuationSubringAtPrime_and_inertiaDeg_eq_finrank
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {F : Type*} [Field F] [Algebra O F] [FaithfulSMul O F]
    [IsDedekindDomain ↥(integralClosure O F)] [IsFractionRing ↥(integralClosure O F) F]
    (W : ValuationSubring F) (hOW : ∀ x : O, algebraMap O F x ∈ W)
    (hmW : ∀ x ∈ IsLocalRing.maximalIdeal O, algebraMap O F x ∈ W.nonunits)
    {k Ω : Type*} [Field k] [Field Ω] [Algebra k Ω]
    (red : ↥W →+* Ω) (hker : RingHom.ker red = IsLocalRing.maximalIdeal ↥W)
    (K₀ K : IntermediateField k Ω)
    (hK₀ : ∀ z : Ω, z ∈ K₀ ↔ ∃ x : O, red ⟨algebraMap O F x, hOW x⟩ = z)
    (hK : ∀ z : Ω, z ∈ K ↔ ∃ w : ↥W, red w = z) :
    ∃ (𝔓 : Ideal ↥(integralClosure O F)) (h𝔓 : 𝔓.IsPrime) (h0 : 𝔓 ≠ ⊥),
      (∀ b : ↥(integralClosure O F), b ∈ 𝔓 ↔ ((b : F) ∈ W.nonunits)) ∧
      𝔓.LiesOver (IsLocalRing.maximalIdeal O) ∧
      W = IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime F ⟨𝔓, h𝔓, h0⟩ ∧
      ∃ hle : K₀ ≤ K, (IsLocalRing.maximalIdeal O).inertiaDeg' 𝔓 =
        Module.finrank ↥K₀ ↥(IntermediateField.extendScalars hle) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_ideal_integralClosure_eq_valuationSubringAtPrime_and_inertiaDeg_eq_finrank.solution

end
