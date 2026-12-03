import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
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

namespace P2MW.S_IsCyclotomicExtension_exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace RootsGal

open NumberField IsLocalRing

variable {L : Type} [Field L] [NumberField L]
variable {A : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]

theorem exists_algebraMap_eq_coe (y : 𝓞 L) : ∃ a : A, algebraMap A L a = (y : L) := by
  have h : IsIntegral ℤ (y : L) := y.isIntegral_coe
  exact IsIntegrallyClosed.isIntegral_iff.mp h.tower_top

noncomputable def intToA : 𝓞 L →+* A :=
  (RingEquiv.ofBijective (algebraMap A L).rangeRestrict
      ⟨fun a b h => IsFractionRing.injective A L (congrArg Subtype.val h), (algebraMap A L).rangeRestrict_surjective⟩).symm.toRingHom.comp
    ((algebraMap (𝓞 L) L).codRestrict (algebraMap A L).range
      (fun y => by obtain ⟨a, ha⟩ := exists_algebraMap_eq_coe (A := A) y; exact ⟨a, ha⟩))

theorem algebraMap_intToA (y : 𝓞 L) : algebraMap A L (intToA y) = (y : L) := by
  have key : ∀ (z : (algebraMap A L).range),
      algebraMap A L ((RingEquiv.ofBijective (algebraMap A L).rangeRestrict
        ⟨fun a b h => IsFractionRing.injective A L (congrArg Subtype.val h), (algebraMap A L).rangeRestrict_surjective⟩).symm z) = z := by
    intro z
    exact congrArg Subtype.val (RingEquiv.apply_symm_apply (RingEquiv.ofBijective (algebraMap A L).rangeRestrict
        ⟨fun a b h => IsFractionRing.injective A L (congrArg Subtype.val h), (algebraMap A L).rangeRestrict_surjective⟩) z)
  simp only [intToA, RingHom.coe_comp, RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, Function.comp_apply]
  rw [key]
  rfl

variable (A) in

noncomputable def centre : Ideal (𝓞 L) := (maximalIdeal A).comap (intToA (A := A))

scoped instance centre_isPrime : (centre (L := L) A).IsPrime := Ideal.comap_isPrime _ _

theorem mem_centre_iff (y : 𝓞 L) : y ∈ centre (L := L) A ↔ intToA (A := A) y ∈ maximalIdeal A := Iff.rfl

theorem centre_liesOver (p : ℕ) [hp : Fact p.Prime] (hAp : (p : A) ∈ maximalIdeal A) :
    (centre (L := L) A).LiesOver (Ideal.span {(p : ℤ)}) := by
  refine ⟨?_⟩
  have hmax : (Ideal.span {(p : ℤ)}).IsMaximal :=
    PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.mp hp.out).irreducible
  refine hmax.eq_of_le (Ideal.IsPrime.ne_top (Ideal.IsPrime.under ℤ (centre (L := L) A))) ?_
  rw [Ideal.span_singleton_le_iff_mem, Ideal.under, Ideal.mem_comap, mem_centre_iff, map_natCast, map_natCast]
  exact hAp

section Cyc

variable (p : ℕ) [hp : Fact p.Prime] [hcyc : IsCyclotomicExtension {p} ℚ L] {ζ : L} (hζ : IsPrimitiveRoot ζ p)

theorem centre_eq (hAp : (p : A) ∈ maximalIdeal A) : centre (L := L) A = Ideal.span {hζ.toInteger - 1} := by
  haveI := centre_liesOver (L := L) (A := A) p hAp
  exact IsCyclotomicExtension.Rat.eq_span_zeta_sub_one_of_liesOver' p L hζ _

theorem coe_smul (σ : L ≃ₐ[ℚ] L) (y : 𝓞 L) : ((σ • y : 𝓞 L) : L) = σ (y : L) := rfl

include hζ in

theorem smul_mem_centre_iff (hAp : (p : A) ∈ maximalIdeal A) (σ : L ≃ₐ[ℚ] L) (y : 𝓞 L) :
    σ • y ∈ centre (L := L) A ↔ y ∈ centre (L := L) A := by

  let Q : Ideal (𝓞 L) := (centre (L := L) A).comap (MulSemiringAction.toRingHom (L ≃ₐ[ℚ] L) (𝓞 L) σ)
  haveI : Q.IsPrime := Ideal.comap_isPrime _ _
  haveI hc := centre_liesOver (L := L) (A := A) p hAp
  haveI : Q.LiesOver (Ideal.span {(p : ℤ)}) := by
    refine ⟨?_⟩
    rw [hc.over]
    ext z
    simp only [Ideal.under, Ideal.mem_comap, Q, MulSemiringAction.toRingHom_apply]
    rw [show σ • (algebraMap ℤ (𝓞 L) z) = algebraMap ℤ (𝓞 L) z by
      rw [Algebra.algebraMap_eq_smul_one, smul_comm, smul_one]]
  have hQ : Q = centre (L := L) A := by
    rw [IsCyclotomicExtension.Rat.eq_span_zeta_sub_one_of_liesOver' p L hζ Q, centre_eq p hζ hAp]
  change y ∈ Q ↔ _
  rw [hQ]

theorem isUnit_intToA {c : 𝓞 L} (hc : c ∉ centre (L := L) A) : IsUnit (intToA (A := A) c) := by
  by_contra h
  exact hc ((mem_centre_iff c).mpr ((mem_maximalIdeal _).mpr h))

include hζ in

theorem mem_range_iff (hAp : (p : A) ∈ maximalIdeal A) (x : L) :
    x ∈ (algebraMap A L).range ↔ ∃ b c : 𝓞 L, c ∉ centre (L := L) A ∧ x * (c : L) = (b : L) := by
  constructor
  · rintro ⟨a, rfl⟩

    obtain ⟨b₀, c₀, hc₀, hx⟩ := IsFractionRing.div_surjective (A := 𝓞 L) (algebraMap A L a)
    have hc₀0 : c₀ ≠ 0 := nonZeroDivisors.ne_zero hc₀
    have hπ : Prime (hζ.toInteger - 1) := hζ.zeta_sub_one_prime'
    obtain ⟨k, c₁, hc₁, hc₀eq⟩ := WfDvdMonoid.max_power_factor' hc₀0 hπ.not_unit
    have hc₁cen : c₁ ∉ centre (L := L) A := by
      rw [centre_eq p hζ hAp, Ideal.mem_span_singleton]; exact hc₁
    by_cases hb₀ : b₀ = 0
    · refine ⟨0, 1, ?_, ?_⟩
      · intro h1; exact (Ideal.IsPrime.ne_top inferInstance) ((Ideal.eq_top_iff_one _).mpr h1)
      · rw [← hx, hb₀]; simp
    obtain ⟨j, b₁, hb₁, hb₀eq⟩ := WfDvdMonoid.max_power_factor' hb₀ hπ.not_unit
    have hb₁cen : b₁ ∉ centre (L := L) A := by
      rw [centre_eq p hζ hAp, Ideal.mem_span_singleton]; exact hb₁
    have hπL : ((hζ.toInteger - 1 : 𝓞 L) : L) ≠ 0 := by
      intro h; exact hπ.ne_zero (by exact_mod_cast h)
    have hc₁L : (c₁ : L) ≠ 0 := by
      intro h; apply hc₁cen; rw [show c₁ = 0 by exact_mod_cast h]; exact Ideal.zero_mem _
    have hb₁L : (b₁ : L) ≠ 0 := by
      intro h; apply hb₁cen; rw [show b₁ = 0 by exact_mod_cast h]; exact Ideal.zero_mem _
    have hπL' : ((hζ.toInteger : 𝓞 L) : L) - 1 ≠ 0 := by
      intro h; apply hπL; push_cast; exact h

    have hc₀L : (c₀ : L) ≠ 0 := fun h => hc₀0 (IsFractionRing.injective (𝓞 L) L (by rw [map_zero]; exact h))
    have hxc : algebraMap A L a * (c₀ : L) = (b₀ : L) := by
      rw [← hx]; exact div_mul_cancel₀ _ hc₀L
    rcases le_or_gt k j with hkj | hjk
    ·
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
      refine ⟨(hζ.toInteger - 1) ^ d * b₁, c₁, hc₁cen, ?_⟩
      rw [hb₀eq, hc₀eq] at hxc
      push_cast at hxc ⊢
      apply mul_left_cancel₀ (pow_ne_zero k hπL')
      linear_combination hxc
    ·
      exfalso
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hjk
      rw [hb₀eq, hc₀eq] at hxc
      push_cast at hxc
      have hxc' : algebraMap A L a * ((((hζ.toInteger : 𝓞 L) : L) - 1) ^ (d + 1) * (c₁ : L)) = (b₁ : L) := by
        apply mul_left_cancel₀ (pow_ne_zero j hπL')
        linear_combination hxc
      obtain ⟨u, hu⟩ := isUnit_intToA (A := A) hb₁cen
      set m : A := intToA (A := A) ((hζ.toInteger - 1) ^ (d + 1) * c₁) * ((u⁻¹ : Aˣ) : A) with hm
      have hmmax : m ∈ maximalIdeal A := by
        rw [hm]
        apply Ideal.mul_mem_right
        rw [← mem_centre_iff]
        apply Ideal.mul_mem_right
        apply Ideal.pow_mem_of_mem _ _ (d + 1) (Nat.succ_pos d)
        rw [centre_eq p hζ hAp]; exact Ideal.mem_span_singleton_self _
      have h1 : a * m = 1 := by
        apply IsFractionRing.injective A L
        rw [map_mul, hm, map_mul, algebraMap_intToA, map_units_inv, hu, algebraMap_intToA, map_one]
        push_cast
        rw [← mul_assoc, hxc', mul_inv_cancel₀ hb₁L]
      exact (mem_maximalIdeal _).mp hmmax (isUnit_iff_exists_inv.mpr ⟨a, by rw [mul_comm, h1]⟩)
  · rintro ⟨b, c, hc, hxc⟩
    obtain ⟨u, hu⟩ := isUnit_intToA (A := A) hc
    have hcL : (c : L) ≠ 0 := by
      intro h; apply hc; rw [show c = 0 by exact_mod_cast h]; exact Ideal.zero_mem _
    refine ⟨intToA (A := A) b * ((u⁻¹ : Aˣ) : A), ?_⟩
    rw [map_mul, algebraMap_intToA, map_units_inv, hu, algebraMap_intToA, ← hxc, mul_assoc, mul_inv_cancel₀ hcL, mul_one]

include hζ in

theorem exists_algebraMap_eq_apply (hAp : (p : A) ∈ maximalIdeal A) (σ : L ≃ₐ[ℚ] L) (a : A) :
    ∃ a' : A, algebraMap A L a' = σ (algebraMap A L a) := by
  obtain ⟨b, c, hc, habc⟩ := (mem_range_iff p hζ hAp _).mp ⟨a, rfl⟩
  have : σ (algebraMap A L a) ∈ (algebraMap A L).range := by
    refine (mem_range_iff p hζ hAp _).mpr ⟨σ • b, σ • c, fun h => hc ((smul_mem_centre_iff p hζ hAp σ c).mp h), ?_⟩
    rw [coe_smul, coe_smul, ← map_mul, habc]
  exact this

end Cyc

end RootsGal
p2m_reactivate "P2MW.S_IsCyclotomicExtension_exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal.RootsGal"

open RootsGal in

theorem solution
    (p : ℕ) [Fact p.Prime]
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ) :
    ∃ inst : MulSemiringAction (L ≃ₐ[ℚ] L) A,
      ∀ (s : L ≃ₐ[ℚ] L) (a : A), algebraMap A L (s • a) = s (algebraMap A L a) := by
  haveI : NumberField L := IsCyclotomicExtension.numberField {p} ℚ L
  have hinj : Function.Injective (algebraMap A L) := IsFractionRing.injective A L
  let f : (L ≃ₐ[ℚ] L) → A → A := fun s a => Classical.choose (exists_algebraMap_eq_apply (L := L) (A := A) p hζ hAp s a)
  have hf : ∀ s a, algebraMap A L (f s a) = s (algebraMap A L a) :=
    fun s a => Classical.choose_spec (exists_algebraMap_eq_apply (L := L) (A := A) p hζ hAp s a)
  refine ⟨{ smul := f
            one_smul := fun a => hinj (show algebraMap A L (f 1 a) = algebraMap A L a by rw [hf]; rfl)
            mul_smul := fun s t a => hinj (show algebraMap A L (f (s * t) a) = algebraMap A L (f s (f t a)) by
              rw [hf, hf, hf]; rfl)
            smul_zero := fun s => hinj (show algebraMap A L (f s 0) = algebraMap A L 0 by rw [hf, map_zero, map_zero])
            smul_add := fun s a b => hinj (show algebraMap A L (f s (a + b)) = algebraMap A L (f s a + f s b) by
              rw [hf, map_add, map_add, map_add, hf, hf])
            smul_one := fun s => hinj (show algebraMap A L (f s 1) = algebraMap A L 1 by rw [hf, map_one, map_one])
            smul_mul := fun s a b => hinj (show algebraMap A L (f s (a * b)) = algebraMap A L (f s a * f s b) by
              rw [hf, map_mul, map_mul, map_mul, hf, hf]) }, fun s a => hf s a⟩

end S_IsCyclotomicExtension_exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal
end P2MW

-- merged from Theorems/Thm_IsCyclotomicExtension_exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal.lean
section
set_option autoImplicit false

theorem IsCyclotomicExtension.exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal
    (p : ℕ) [Fact p.Prime]
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ) :
    ∃ inst : MulSemiringAction (L ≃ₐ[ℚ] L) A,
      ∀ (s : L ≃ₐ[ℚ] L) (a : A), algebraMap A L (s • a) = s (algebraMap A L a) := by p2m_exact_reverting @_root_.P2MW.S_IsCyclotomicExtension_exists_mulSemiringAction_algebraMap_smul_eq_of_isDiscreteValuationRing_of_mem_maximalIdeal.solution

end
