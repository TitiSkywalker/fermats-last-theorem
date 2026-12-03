import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.PID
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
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
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_IsDiscreteValuationRing_exists_finite_locallyPrincipalOverring

set_option autoImplicit false

open IsLocalRing Polynomial

namespace R1AF8H3

variable {C : Type*} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
  (K₀ : Type*) [Field K₀] [Algebra C K₀] [IsFractionRing C K₀]
  {κ : Type*} [Field κ] [Algebra K₀ κ] [Algebra C κ] [IsScalarTower C K₀ κ] [FiniteDimensional K₀ κ]
  [Algebra.IsSeparable K₀ κ]
  {A : Type*} [CommRing A] [Algebra C A] [Algebra A κ] [IsScalarTower C A κ]

include K₀ in

theorem isPrincipalIdealRing_integralClosure : IsPrincipalIdealRing (integralClosure C κ) := by
  set B := integralClosure C κ
  haveI : IsDedekindDomain B := integralClosure.isDedekindDomain C K₀ κ
  haveI : Module.Finite C B := IsIntegralClosure.finite C K₀ κ B
  haveI : Module.IsTorsionFree C κ := .trans_faithfulSMul C K₀ κ
  haveI : Module.IsTorsionFree C B := IsIntegralClosure.isTorsionFree C κ
  have hp0 : maximalIdeal C ≠ ⊥ := by
    intro h
    exact IsDiscreteValuationRing.not_isField C (IsLocalRing.isField_iff_maximalIdeal_eq.mpr h)
  haveI : IsLocalization (Algebra.algebraMapSubmonoid B (maximalIdeal C).primeCompl) B := by
    apply IsLocalization.of_le_isUnit
    rintro _ ⟨c, hc, rfl⟩
    have hcu : IsUnit c := by
      by_contra h
      exact hc ((IsLocalRing.mem_maximalIdeal c).mpr h)
    exact hcu.map _
  exact IsDedekindDomain.isPrincipalIdealRing_localization_over_prime (R := C) B (maximalIdeal C) hp0
    (Sₚ := B)

include K₀ in

theorem exists_subalgebra_finite_locallyPrincipal :
    ∃ D₁ : Subalgebra A κ, Module.Finite A D₁ ∧ (∀ x : κ, IsIntegral C x → x ∈ D₁) ∧
      ∀ 𝔫 : Ideal D₁, 𝔫.IsMaximal → ∃ t ∈ 𝔫, ∀ x ∈ 𝔫, ∃ s ∉ 𝔫, ∃ y : D₁, s * x = t * y := by
  classical
  set B := integralClosure C κ with hBdef
  haveI : IsDedekindDomain B := integralClosure.isDedekindDomain C K₀ κ
  haveI : Module.Finite C B := IsIntegralClosure.finite C K₀ κ B
  haveI : IsPrincipalIdealRing B := isPrincipalIdealRing_integralClosure K₀

  obtain ⟨S, hS⟩ := Module.finite_def.mp (inferInstance : Module.Finite C B)
  set S' : Set κ := ((↑) : B → κ) '' (S : Set B) with hS'
  set D₁ : Subalgebra A κ := Algebra.adjoin A S' with hD₁
  have hS'fin : S'.Finite := (S.finite_toSet).image _
  have hS'int : ∀ x ∈ S', IsIntegral A x := by
    rintro _ ⟨b, -, rfl⟩
    exact IsIntegral.tower_top (A := A) (b.2 : IsIntegral C (b : κ))
  have hfin : Module.Finite A D₁ := Algebra.finite_adjoin_of_finite_of_isIntegral hS'fin hS'int

  have hBD : ∀ b : B, (b : κ) ∈ D₁ := by
    intro b
    have hb : b ∈ Submodule.span C (S : Set B) := by rw [hS]; trivial
    induction hb using Submodule.span_induction with
    | mem s hs => exact Algebra.subset_adjoin ⟨s, hs, rfl⟩
    | zero => rw [ZeroMemClass.coe_zero]; exact D₁.zero_mem
    | add x y _ _ hx hy => rw [Subalgebra.coe_add]; exact D₁.add_mem hx hy
    | smul c x _ hx =>
      have : ((c • x : B) : κ) = algebraMap A κ (algebraMap C A c) * (x : κ) := by
        rw [Subalgebra.coe_smul, Algebra.smul_def, IsScalarTower.algebraMap_apply C A κ]
      rw [this]
      exact D₁.mul_mem (D₁.algebraMap_mem _) hx
  have hint : ∀ x : κ, IsIntegral C x → x ∈ D₁ := fun x hx => hBD ⟨x, hx⟩
  refine ⟨D₁, hfin, hint, ?_⟩

  set incl : B →+* D₁ :=
    { toFun := fun b => ⟨b, hBD b⟩
      map_one' := Subtype.ext rfl
      map_mul' := fun _ _ => Subtype.ext rfl
      map_zero' := Subtype.ext rfl
      map_add' := fun _ _ => Subtype.ext rfl } with hincl
  have hincl_coe : ∀ b : B, ((incl b : D₁) : κ) = (b : κ) := fun b => rfl
  intro 𝔫 h𝔫

  by_cases hbot : 𝔫 = ⊥
  · refine ⟨0, 𝔫.zero_mem, fun x hx => ⟨1, ?_, 0, ?_⟩⟩
    · rw [hbot]; simp only [Ideal.mem_bot, one_ne_zero, not_false_eq_true]
    · rw [hbot, Ideal.mem_bot] at hx
      rw [hx, mul_zero, mul_zero]

  set 𝔮 : Ideal B := 𝔫.comap incl with h𝔮
  haveI : 𝔮.IsPrime := Ideal.comap_isPrime incl 𝔫

  have hfrac : ∀ z : κ, ∃ b : B, ∃ c : C, c ≠ 0 ∧ z * algebraMap C κ c = b := by
    intro z
    have hz : IsAlgebraic C z :=
      (IsFractionRing.isAlgebraic_iff C K₀ κ).mpr (Algebra.IsAlgebraic.isAlgebraic (R := K₀) z)
    obtain ⟨c, hc0, hcz⟩ := hz.exists_integral_multiple
    refine ⟨⟨c • z, hcz⟩, c, hc0, ?_⟩
    rw [Subtype.coe_mk, Algebra.smul_def, mul_comm]
  have hCinj : Function.Injective (algebraMap C κ) := by
    rw [IsScalarTower.algebraMap_eq C K₀ κ]
    exact (algebraMap K₀ κ).injective.comp (IsFractionRing.injective C K₀)
  have h𝔮0 : 𝔮 ≠ ⊥ := by
    intro h0
    apply hbot
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨b, c, hc0, hbc⟩ := hfrac (x : κ)

    have hbmem : incl b ∈ 𝔫 := by
      have : incl b = x * ⟨algebraMap C κ c, by
          rw [IsScalarTower.algebraMap_apply C A κ]; exact D₁.algebraMap_mem _⟩ := by
        apply Subtype.ext
        rw [hincl_coe, ← hbc]
        rfl
      rw [this]
      exact 𝔫.mul_mem_right _ hx
    have hb0 : b = 0 := by
      have : b ∈ 𝔮 := hbmem
      rw [h0, Ideal.mem_bot] at this
      exact this
    rw [hb0, ZeroMemClass.coe_zero, mul_eq_zero] at hbc
    rcases hbc with h | h
    · exact Ideal.mem_bot.mpr (Subtype.ext h)
    · exact absurd h ((map_ne_zero_iff _ hCinj).mpr hc0)
  set t₀ : B := Submodule.IsPrincipal.generator 𝔮 with ht₀
  have h𝔮span : 𝔮 = Ideal.span {t₀} := (Ideal.span_singleton_generator 𝔮).symm
  have ht₀0 : t₀ ≠ 0 := by
    intro h
    apply h𝔮0
    rw [h𝔮span, h, Ideal.span_singleton_eq_bot]
  have ht₀prime : Prime t₀ := (Ideal.span_singleton_prime ht₀0).mp (h𝔮span ▸ inferInstance)
  have ht₀irr : Irreducible t₀ := ht₀prime.irreducible
  have ht₀𝔫 : incl t₀ ∈ 𝔫 := by
    show t₀ ∈ 𝔮
    rw [h𝔮span]; exact Ideal.mem_span_singleton_self t₀

  have key : ∀ d : D₁, ∃ a a' : B, ¬ t₀ ∣ a' ∧ (d : κ) * a' = a := by
    intro d
    obtain ⟨b, c, hc0, hbc⟩ := hfrac (d : κ)
    set cB : B := algebraMap C B c with hcB
    have hcBκ : (cB : κ) = algebraMap C κ c := (IsScalarTower.algebraMap_apply C B κ c).symm
    have hcB0 : cB ≠ 0 := by
      intro h
      apply hc0
      apply hCinj
      rw [← hcBκ, h, map_zero]; rfl
    by_cases hb0 : b = 0
    · refine ⟨0, 1, ht₀irr.not_isUnit ∘ isUnit_of_dvd_one, ?_⟩
      have hd0 : (d : κ) = 0 := by
        rw [hb0, ZeroMemClass.coe_zero, mul_eq_zero] at hbc
        rcases hbc with h | h
        · exact h
        · exact absurd h ((map_ne_zero_iff _ hCinj).mpr hc0)
      rw [hd0, zero_mul, ZeroMemClass.coe_zero]
    obtain ⟨i, b₀, hb₀, rfl⟩ := WfDvdMonoid.max_power_factor hb0 ht₀irr
    obtain ⟨j, c₀, hc₀, hcfac⟩ := WfDvdMonoid.max_power_factor hcB0 ht₀irr
    have ht₀κ : (t₀ : κ) ≠ 0 := fun h => ht₀0 (Subtype.ext h)

    have hrel : (d : κ) * (c₀ : κ) * (t₀ : κ) ^ j = (t₀ : κ) ^ i * (b₀ : κ) := by
      have h1 : (d : κ) * (cB : κ) = ((t₀ ^ i * b₀ : B) : κ) := by rw [hcBκ, hbc]
      rw [hcfac] at h1
      push_cast at h1
      linear_combination h1
    by_cases hij : j ≤ i
    · refine ⟨t₀ ^ (i - j) * b₀, c₀, hc₀, ?_⟩
      push_cast
      have : (t₀ : κ) ^ i = (t₀ : κ) ^ (i - j) * (t₀ : κ) ^ j := by
        rw [← pow_add, Nat.sub_add_cancel hij]
      rw [this] at hrel
      have hj0 : (t₀ : κ) ^ j ≠ 0 := pow_ne_zero _ ht₀κ
      apply mul_right_cancel₀ hj0
      linear_combination hrel
    ·
      exfalso
      push Not at hij
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hij

      have hz : (t₀ : κ) ^ i * ((b₀ : κ) - (t₀ : κ) * ((t₀ : κ) ^ k * (c₀ : κ) * (d : κ))) = 0 := by
        rw [hk] at hrel
        linear_combination (-1 : κ) * hrel
      have hi0 : (t₀ : κ) ^ i ≠ 0 := pow_ne_zero _ ht₀κ
      have hb₀eq : (b₀ : κ) = (t₀ : κ) * ((t₀ : κ) ^ k * (c₀ : κ) * (d : κ)) := by
        have := (mul_eq_zero.mp hz).resolve_left hi0
        linear_combination this
      have hmem : incl b₀ ∈ 𝔫 := by
        have : incl b₀ = incl t₀ * (incl (t₀ ^ k * c₀) * d) := by
          apply Subtype.ext
          simp only [Subalgebra.coe_mul, hincl_coe]
          push_cast
          rw [hb₀eq]
        rw [this]
        exact 𝔫.mul_mem_right _ ht₀𝔫
      have : b₀ ∈ 𝔮 := hmem
      rw [h𝔮span, Ideal.mem_span_singleton] at this
      exact hb₀ this

  refine ⟨incl t₀, ht₀𝔫, fun x hx => ?_⟩
  obtain ⟨a, a', ha', hxa⟩ := key x
  have hamem : incl a ∈ 𝔫 := by
    have : incl a = x * incl a' := by
      apply Subtype.ext
      rw [hincl_coe, Subalgebra.coe_mul, hincl_coe, hxa]
    rw [this]
    exact 𝔫.mul_mem_right _ hx
  have ha𝔮 : a ∈ 𝔮 := hamem
  rw [h𝔮span, Ideal.mem_span_singleton] at ha𝔮
  obtain ⟨y₀, rfl⟩ := ha𝔮
  refine ⟨incl a', fun h => ha' ?_, incl y₀, ?_⟩
  · have : a' ∈ 𝔮 := h
    rw [h𝔮span, Ideal.mem_span_singleton] at this
    exact this
  · apply Subtype.ext
    rw [Subalgebra.coe_mul, Subalgebra.coe_mul, hincl_coe, hincl_coe, hincl_coe, mul_comm, hxa]
    push_cast
    ring

end R1AF8H3

theorem solution
    {C : Type*} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
    (K₀ : Type*) [Field K₀] [Algebra C K₀] [IsFractionRing C K₀]
    {κ : Type*} [Field κ] [Algebra K₀ κ] [Algebra C κ] [IsScalarTower C K₀ κ] [FiniteDimensional K₀ κ]
    [Algebra.IsSeparable K₀ κ]
    {A : Type*} [CommRing A] [Algebra C A] [Algebra A κ] [IsScalarTower C A κ] :
    ∃ D₁ : Subalgebra A κ, Module.Finite A D₁ ∧ (∀ x : κ, IsIntegral C x → x ∈ D₁) ∧
      ∀ 𝔫 : Ideal D₁, 𝔫.IsMaximal → ∃ t ∈ 𝔫, ∀ x ∈ 𝔫, ∃ s ∉ 𝔫, ∃ y : D₁, s * x = t * y :=
  R1AF8H3.exists_subalgebra_finite_locallyPrincipal K₀

end S_IsDiscreteValuationRing_exists_finite_locallyPrincipalOverring
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_finite_locallyPrincipalOverring.lean
section
set_option autoImplicit false

theorem IsDiscreteValuationRing.exists_finite_locallyPrincipalOverring
    {C : Type*} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
    (K₀ : Type*) [Field K₀] [Algebra C K₀] [IsFractionRing C K₀]
    {κ : Type*} [Field κ] [Algebra K₀ κ] [Algebra C κ] [IsScalarTower C K₀ κ] [FiniteDimensional K₀ κ]
    [Algebra.IsSeparable K₀ κ]
    {A : Type*} [CommRing A] [Algebra C A] [Algebra A κ] [IsScalarTower C A κ] :
    ∃ D₁ : Subalgebra A κ, Module.Finite A D₁ ∧ (∀ x : κ, IsIntegral C x → x ∈ D₁) ∧
      ∀ 𝔫 : Ideal D₁, 𝔫.IsMaximal → ∃ t ∈ 𝔫, ∀ x ∈ 𝔫, ∃ s ∉ 𝔫, ∃ y : D₁, s * x = t * y := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_finite_locallyPrincipalOverring.solution

end
