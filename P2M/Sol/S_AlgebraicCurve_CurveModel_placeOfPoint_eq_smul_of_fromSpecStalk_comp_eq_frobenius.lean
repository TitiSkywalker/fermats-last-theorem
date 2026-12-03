import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Birational.RationalMap
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_Correspondence
import Theorems.Thm_AlgebraicCurve_CurveModel_exists_finite_flat_hom_of_algHom
namespace P2MW.S_AlgebraicCurve_CurveModel_placeOfPoint_eq_smul_of_fromSpecStalk_comp_eq_frobenius

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_CurveModel_placeOfPoint_eq_smul_of_fromSpecStalk_comp_eq_frobenius.AlgebraicCurve"

universe u v

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "CurveModel Place FiniteAlong SemilinearAut SemilinearAut.smul_toValuationSubring CurveModel.exists_finite_flat_hom_of_algHom"
namespace CurveModel
p2m_export "AlgebraicCurve.CurveModel" "placeOfPoint C ffEquiv smooth exists_finite_flat_hom_of_algHom"
namespace PlaceTransportFrob
p2m_open "AlgebraicCurve.CurveModel AlgebraicCurve"

theorem mem_of_pow_mem {L : Type v} [Field L] (O : ValuationSubring L) {x : L} {n : ℕ} (hn : n ≠ 0)
    (hx : x ^ n ∈ O) : x ∈ O := by
  rcases O.mem_or_inv_mem x with h | h
  · exact h
  · rcases eq_or_ne x 0 with rfl | hx0
    · exact O.zero_mem
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
      have : x = x ^ (m + 1) * (x⁻¹) ^ m := by
        rw [pow_succ, mul_assoc, mul_comm x, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hx0, one_pow, one_mul]
      rw [this]
      exact O.toSubring.mul_mem hx (O.toSubring.pow_mem h m)

theorem restrictAlong_frobenius_eq_smul {K : Type u} [Field K] (p : ℕ) [Fact p.Prime]
    {L : Type v} [Field L] [Algebra K L] (g : SemilinearAut K L)
    (Φ : L →ₐ[K] L) (hΦ : ∀ f : L, Φ f = (g⁻¹ • f) ^ p) (hΦi : Φ.toRingHom.IsIntegral)
    (v : Place K L) : v.restrictAlong Φ hΦi = g • v := by
  ext f
  change Φ f ∈ v.toValuationSubring ↔ f ∈ (g • v).toValuationSubring
  rw [SemilinearAut.smul_toValuationSubring, ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, hΦ]
  exact ⟨fun h => mem_of_pow_mem _ (Fact.out : p.Prime).ne_zero h, fun h => v.toValuationSubring.toSubring.pow_mem h p⟩

end AlgebraicCurve.CurveModel.PlaceTransportFrob

theorem solution
    {K : Type u} [Field K] (p : ℕ) [Fact p.Prime] [CharP K p]
    {L : Type v} [Field L] [Algebra K L] (M : CurveModel K L)
    (g : SemilinearAut K L)
    (Φ : L →ₐ[K] L) (hΦ : ∀ f : L, Φ f = (g⁻¹ • f) ^ p) (hfin : FiniteAlong K Φ)
    (θ : M.C ⟶ M.C)
    (hθgen : M.C.fromSpecStalk (genericPoint M.C) ≫ θ =
      Spec.map (CommRingCat.ofHom (M.ffEquiv.toRingHom.comp (Φ.toRingHom.comp M.ffEquiv.symm.toRingHom))) ≫
        M.C.fromSpecStalk (genericPoint M.C))
    (y : closedPoints M.C) :
    ∃ h : θ.base y.1 ∈ closedPoints M.C, M.placeOfPoint ⟨θ.base y.1, h⟩ = g • M.placeOfPoint y := by

  have hΦi : Φ.toRingHom.IsIntegral := fun f => by
    refine ⟨Polynomial.X ^ p - Polynomial.C (g • f), Polynomial.monic_X_pow_sub_C _ (Fact.out : p.Prime).ne_zero, ?_⟩
    simp only [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, AlgHom.toRingHom_eq_coe,
      AlgHom.coe_toRingHom, hΦ, inv_smul_smul, sub_self]

  obtain ⟨π, -, -, -, -, -, hπgen, hπclosed, hπuniq⟩ :=
    AlgebraicCurve.CurveModel.exists_finite_flat_hom_of_algHom M M Φ hΦi hfin
  have hθπ : θ = π := hπuniq θ (by rw [hθgen, hπgen])
  subst hθπ
  obtain ⟨h, hplace⟩ := hπclosed y
  exact ⟨h, hplace.trans (AlgebraicCurve.CurveModel.PlaceTransportFrob.restrictAlong_frobenius_eq_smul p g Φ hΦ hΦi _)⟩
