import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_CerednikDrinfeld_Onr_isDiscreteValuationRing_equalizer_and_irreducible

set_option autoImplicit false

theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪)
    (Onr : Type) [CommRing Onr] [IsDomain Onr] [Algebra 𝒪 Onr]
    (hOnr_complete : IsAdicComplete (Ideal.span {algebraMap 𝒪 Onr π}) Onr)
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hπ0 : algebraMap 𝒪 Onr π ≠ 0)
    (F : Onr ≃ₐ[𝒪] Onr) :
    IsDiscreteValuationRing ↥(AlgHom.equalizer (F : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ∧ Irreducible (algebraMap 𝒪 ↥(AlgHom.equalizer (F : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) := by
  classical

  set ϖ : Onr := algebraMap 𝒪 Onr π with hϖ
  set I : Ideal Onr := Ideal.span {ϖ} with hI
  set S : Subalgebra 𝒪 Onr := AlgHom.equalizer (F : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr) with hS
  have hmemS : ∀ {x : Onr}, x ∈ S ↔ F x = x := fun {x} => by
    rw [hS]; exact AlgHom.mem_equalizer _ _ _
  have hϖI : ϖ ∈ I := by rw [hI]; exact Ideal.mem_span_singleton_self ϖ

  have hunit : ∀ x : Onr, x ∉ I → IsUnit x := by
    intro x hx
    obtain ⟨y, i, hi, hyx⟩ := hOnr_max.exists_inv hx
    have hi' : i ∈ (⊥ : Ideal Onr).jacobson := IsAdicComplete.le_jacobson_bot I hi
    have hu : IsUnit (i * (-1) + 1) := Ideal.mem_jacobson_bot.mp hi' (-1)
    have : y * x = i * (-1) + 1 := by linear_combination hyx
    rw [← this] at hu
    exact isUnit_of_mul_isUnit_right hu

  have hsep : ∀ x : Onr, (∀ k : ℕ, x ∈ I ^ k) → x = 0 := by
    intro x hx
    haveI : IsHausdorff I Onr := hOnr_complete.toIsHausdorff
    exact IsHausdorff.haus' (I := I) x (fun k => by rw [SModEq.zero, smul_eq_mul, Ideal.mul_top]; exact hx k)
  have hfact : ∀ x : Onr, x ≠ 0 → ∃ (k : ℕ) (u : Onr), IsUnit u ∧ x = ϖ ^ k * u := by
    intro x hx
    have hex : ∃ k : ℕ, x ∉ I ^ k := by
      by_contra h
      push_neg at h
      exact hx (hsep x h)
    have hk₀ : x ∉ I ^ Nat.find hex := Nat.find_spec hex
    have hk₀pos : Nat.find hex ≠ 0 := by
      intro h0
      apply hk₀
      rw [h0, pow_zero, Ideal.one_eq_top]
      exact Submodule.mem_top
    obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
    have hxk : x ∈ I ^ k := by
      have := Nat.find_min hex (show k < Nat.find hex by omega)
      simpa using this
    rw [hI, Ideal.span_singleton_pow, Ideal.mem_span_singleton] at hxk
    obtain ⟨u, hu⟩ := hxk
    refine ⟨k, u, hunit u ?_, hu⟩
    intro huI
    apply hk₀
    rw [hI] at huI
    rw [hk, hI, Ideal.span_singleton_pow, Ideal.mem_span_singleton, hu, pow_succ]
    exact mul_dvd_mul_left _ (Ideal.mem_span_singleton.mp huI)

  have hFϖ : F ϖ = ϖ := by rw [hϖ]; exact F.commutes π
  have hϖS : ϖ ∈ S := hmemS.mpr hFϖ
  have hsat : ∀ (k : ℕ) (y : Onr), ϖ ^ k * y ∈ S → y ∈ S := by
    intro k y h
    rw [hmemS] at h ⊢
    rw [map_mul, map_pow, hFϖ] at h
    exact mul_left_cancel₀ (pow_ne_zero k hπ0) h
  have hinvS : ∀ (u : Onr) (hu : IsUnit u), u ∈ S → ((hu.unit⁻¹ : Onrˣ) : Onr) ∈ S := by
    intro u hu huS
    rw [hmemS] at huS
    rw [hmemS]
    have hvu : ((hu.unit⁻¹ : Onrˣ) : Onr) * u = 1 := hu.val_inv_mul
    have huv : u * ((hu.unit⁻¹ : Onrˣ) : Onr) = 1 := hu.mul_val_inv
    calc F ((hu.unit⁻¹ : Onrˣ) : Onr)
        = F ((hu.unit⁻¹ : Onrˣ) : Onr) * (u * ((hu.unit⁻¹ : Onrˣ) : Onr)) := by rw [huv, mul_one]
      _ = F ((hu.unit⁻¹ : Onrˣ) : Onr) * F u * ((hu.unit⁻¹ : Onrˣ) : Onr) := by rw [huS, mul_assoc]
      _ = F (((hu.unit⁻¹ : Onrˣ) : Onr) * u) * ((hu.unit⁻¹ : Onrˣ) : Onr) := by rw [map_mul]
      _ = ((hu.unit⁻¹ : Onrˣ) : Onr) := by rw [hvu, map_one, one_mul]
  have hunitS : ∀ (s : ↥S), IsUnit (s : Onr) → IsUnit s := by
    intro s hu
    exact ⟨⟨s, ⟨((hu.unit⁻¹ : Onrˣ) : Onr), hinvS s hu s.2⟩, Subtype.ext hu.mul_val_inv, Subtype.ext hu.val_inv_mul⟩, rfl⟩

  let ϖS : ↥S := ⟨ϖ, hϖS⟩
  have hϖS_eq : algebraMap 𝒪 ↥S π = ϖS := Subtype.ext (by rw [Subalgebra.coe_algebraMap])
  have hϖ_not_unit : ¬ IsUnit ϖ := fun h => hOnr_max.ne_top (Ideal.eq_top_of_isUnit_mem _ hϖI h)
  have hirr : Irreducible ϖS := by
    refine ⟨fun h => hϖ_not_unit (h.map S.val), fun a b hab => ?_⟩
    have hab' : ϖ = (a : Onr) * (b : Onr) := congrArg Subtype.val hab
    have hmem : (a : Onr) * (b : Onr) ∈ I := hab' ▸ hϖI
    rcases hOnr_max.isPrime.mem_or_mem hmem with ha | hb
    · right
      rw [hI, Ideal.mem_span_singleton] at ha
      obtain ⟨a', ha'⟩ := ha
      apply hunitS
      refine isUnit_iff_exists_inv'.mpr ⟨a', ?_⟩
      apply mul_left_cancel₀ hπ0
      rw [← mul_assoc, ← ha', ← hab', mul_one]
    · left
      rw [hI, Ideal.mem_span_singleton] at hb
      obtain ⟨b', hb'⟩ := hb
      apply hunitS
      refine isUnit_iff_exists_inv.mpr ⟨b', ?_⟩
      apply mul_left_cancel₀ hπ0
      rw [mul_left_comm, ← hb', ← hab', mul_one]

  refine ⟨IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization ⟨ϖS, hirr, ?_⟩, hϖS_eq ▸ hirr⟩
  intro x hx
  have hx' : (x : Onr) ≠ 0 := fun h => hx (Subtype.ext h)
  obtain ⟨k, u, hu, hxu⟩ := hfact x hx'
  have huS : u ∈ S := hsat k u (hxu ▸ x.2)
  have hunit' : IsUnit (⟨u, huS⟩ : ↥S) := hunitS ⟨u, huS⟩ hu
  refine ⟨k, hunit'.unit, Subtype.ext ?_⟩
  rw [Subalgebra.coe_mul, Subalgebra.coe_pow, IsUnit.unit_spec]
  exact hxu.symm

end S_CerednikDrinfeld_Onr_isDiscreteValuationRing_equalizer_and_irreducible
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_Onr_isDiscreteValuationRing_equalizer_and_irreducible.lean
section
set_option autoImplicit false
theorem CerednikDrinfeld.Onr.isDiscreteValuationRing_equalizer_and_irreducible
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪)
    (Onr : Type) [CommRing Onr] [IsDomain Onr] [Algebra 𝒪 Onr]
    (hOnr_complete : IsAdicComplete (Ideal.span {algebraMap 𝒪 Onr π}) Onr)
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hπ0 : algebraMap 𝒪 Onr π ≠ 0)
    (F : Onr ≃ₐ[𝒪] Onr) :
    IsDiscreteValuationRing ↥(AlgHom.equalizer (F : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ∧ Irreducible (algebraMap 𝒪 ↥(AlgHom.equalizer (F : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Onr_isDiscreteValuationRing_equalizer_and_irreducible.solution

end
