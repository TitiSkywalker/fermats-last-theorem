import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.IsomOfJ
import Mathlib.AlgebraicGeometry.EllipticCurve.ModelsWithJ
import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Inverse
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C

set_option autoImplicit false

p2m_open "PowerSeries WeierstrassCurve P2MW.S_WeierstrassCurve_exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C.WeierstrassCurve"

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "isUnit_Δ ofJNe0Or1728 ofJ0 map b₂ coe_Δ' map_j isElliptic_iff ofJNe0Or1728_j exists_variableChange_of_j_eq reduction ofJ1728 ofJ0_j map_Δ ofJ1728_j b₆ b₈ Δ c₄ VariableChange j b₄"
namespace Deformation
p2m_open "WeierstrassCurve"

section General

variable {R S : Type*} [CommRing R] [CommRing S]

theorem Δ_mul_j (V : WeierstrassCurve R) [V.IsElliptic] : V.Δ * V.j = V.c₄ ^ 3 := by
  rw [WeierstrassCurve.j, ← coe_Δ', ← mul_assoc, Units.mul_inv, one_mul]

theorem map_ofJNe0Or1728 (f : R →+* S) (j : R) :
    (ofJNe0Or1728 j).map f = ofJNe0Or1728 (f j) := by
  simp [ofJNe0Or1728, WeierstrassCurve.map, map_ofNat]

variable {𝒪 : Type*} [CommRing 𝒪] {k : Type*} [Field k] (π : 𝒪 →+* k)

theorem isUnit_of_apply_constantCoeff_ne_zero [IsLocalHom π] (F : PowerSeries 𝒪)
    (h : π (constantCoeff F) ≠ 0) : IsUnit F :=
  PowerSeries.isUnit_iff_constantCoeff.mpr ((isUnit_map_iff π _).mp (isUnit_iff_ne_zero.mpr h))

theorem Δ_mul_C_eq_of_j (E : WeierstrassCurve (PowerSeries 𝒪)) [E.IsElliptic] {c : k}
    (h : PowerSeries.map π E.j = PowerSeries.C c) :
    (E.map (PowerSeries.map π)).Δ * PowerSeries.C c = (E.map (PowerSeries.map π)).c₄ ^ 3 := by
  haveI : (E.map (PowerSeries.map π)).IsElliptic := by
    rw [isElliptic_iff, map_Δ]; exact E.isUnit_Δ.map _
  rw [← Δ_mul_j, map_j, h]

end General

section Families

variable {𝒪 : Type*} [CommRing 𝒪] {k : Type*} [Field k]

noncomputable def curveB : WeierstrassCurve (PowerSeries 𝒪) := ⟨0, PowerSeries.X, 0, 1, 0⟩

theorem curveB_c₄ : (curveB (𝒪 := 𝒪)).c₄ = 16 * X ^ 2 - 48 := by
  simp only [curveB, c₄, b₂, b₄]; ring

theorem curveB_Δ : (curveB (𝒪 := 𝒪)).Δ = 16 * X ^ 2 - 64 := by
  simp only [curveB, Δ, b₂, b₄, b₆, b₈]; ring

theorem curveB_map (f : PowerSeries 𝒪 →+* PowerSeries k) (hf : f X = X) :
    (curveB (𝒪 := 𝒪)).map f = curveB := by
  simp [curveB, WeierstrassCurve.map, hf]

theorem curveB_map_constantCoeff (f : PowerSeries 𝒪 →+* k) (hf : f X = 0) :
    (curveB (𝒪 := 𝒪)).map f = ofJ1728 k := by
  simp [curveB, ofJ1728, WeierstrassCurve.map, hf]

theorem isUnit_curveB_Δ (π : 𝒪 →+* k) [IsLocalHom π] (h2 : (2 : k) ≠ 0) :
    IsUnit (curveB (𝒪 := 𝒪)).Δ := by
  apply isUnit_of_apply_constantCoeff_ne_zero π
  rw [curveB_Δ]
  simp only [map_sub, map_mul, map_pow, constantCoeff_X, map_ofNat]
  norm_num
  intro h
  apply h2
  have : (64 : k) = 2 ^ 6 := by norm_num
  rw [this] at h
  exact pow_eq_zero_iff (by norm_num) |>.mp h

theorem curveB_j_ne (π : 𝒪 →+* k) (h2 : (2 : k) ≠ 0) (hE : (curveB (𝒪 := 𝒪)).IsElliptic) (c : k) :
    PowerSeries.map π (curveB (𝒪 := 𝒪)).j ≠ PowerSeries.C c := by
  intro h
  have key := Δ_mul_C_eq_of_j π curveB h
  rw [curveB_map _ (PowerSeries.map_X π), curveB_Δ, curveB_c₄] at key

  set φc : Polynomial k →+* PowerSeries k := Polynomial.coeToPowerSeries.ringHom with hφc
  have key' : φc ((Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 64) * Polynomial.C c) =
      φc ((Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 48) ^ 3) := by
    simp only [hφc, map_mul, map_sub, map_pow, Polynomial.coeToPowerSeries.ringHom_apply,
      Polynomial.coe_C, Polynomial.coe_X, map_ofNat]
    exact key
  have hpoly : ((Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 64) * Polynomial.C c : Polynomial k) =
      (Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 48) ^ 3 := Polynomial.coe_injective k key'
  have h16 : (16 : k) ≠ 0 := by
    have : (16 : k) = 2 ^ 4 := by norm_num
    rw [this]; exact pow_ne_zero 4 h2
  have hdeg2 : (Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 48 : Polynomial k).natDegree = 2 := by
    rw [Polynomial.natDegree_sub_C, Polynomial.natDegree_C_mul_X_pow 2 _ h16]
  have hL : ((Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 48) ^ 3 : Polynomial k).natDegree = 6 := by
    rw [Polynomial.natDegree_pow, hdeg2]
  have hR : ((Polynomial.C 16 * Polynomial.X ^ 2 - Polynomial.C 64) * Polynomial.C c : Polynomial k).natDegree ≤ 2 := by
    refine (Polynomial.natDegree_mul_le).trans ?_
    rw [Polynomial.natDegree_C, add_zero, Polynomial.natDegree_sub_C,
      Polynomial.natDegree_C_mul_X_pow 2 _ h16]
  rw [hpoly, hL] at hR
  omega

noncomputable def curveC : WeierstrassCurve (PowerSeries 𝒪) := ⟨PowerSeries.X, 0, 1, 0, 0⟩

theorem curveC_c₄ : (curveC (𝒪 := 𝒪)).c₄ = X ^ 4 - 24 * X := by
  simp only [curveC, c₄, b₂, b₄]; ring

theorem curveC_Δ : (curveC (𝒪 := 𝒪)).Δ = X ^ 3 - 27 := by
  simp only [curveC, Δ, b₂, b₄, b₆, b₈]; ring

theorem curveC_map (f : PowerSeries 𝒪 →+* PowerSeries k) (hf : f X = X) :
    (curveC (𝒪 := 𝒪)).map f = curveC := by
  simp [curveC, WeierstrassCurve.map, hf]

theorem curveC_map_constantCoeff (f : PowerSeries 𝒪 →+* k) (hf : f X = 0) :
    (curveC (𝒪 := 𝒪)).map f = ofJ0 k := by
  simp [curveC, ofJ0, WeierstrassCurve.map, hf]

theorem isUnit_curveC_Δ (π : 𝒪 →+* k) [IsLocalHom π] (h3 : (3 : k) ≠ 0) :
    IsUnit (curveC (𝒪 := 𝒪)).Δ := by
  apply isUnit_of_apply_constantCoeff_ne_zero π
  rw [curveC_Δ]
  simp only [map_sub, map_pow, constantCoeff_X, map_ofNat]
  norm_num
  intro h
  apply h3
  have : (27 : k) = 3 ^ 3 := by norm_num
  rw [this] at h
  exact pow_eq_zero_iff (by norm_num) |>.mp h

theorem curveC_j_ne (π : 𝒪 →+* k) (hE : (curveC (𝒪 := 𝒪)).IsElliptic) (c : k) :
    PowerSeries.map π (curveC (𝒪 := 𝒪)).j ≠ PowerSeries.C c := by
  intro h
  have key := Δ_mul_C_eq_of_j π curveC h
  rw [curveC_map _ (PowerSeries.map_X π), curveC_Δ, curveC_c₄] at key
  set φc : Polynomial k →+* PowerSeries k := Polynomial.coeToPowerSeries.ringHom with hφc
  have key' : φc ((Polynomial.X ^ 3 - Polynomial.C 27) * Polynomial.C c) =
      φc ((Polynomial.X ^ 4 - Polynomial.C 24 * Polynomial.X ^ 1) ^ 3) := by
    simp only [hφc, map_mul, map_sub, map_pow, Polynomial.coeToPowerSeries.ringHom_apply,
      Polynomial.coe_C, Polynomial.coe_X, map_ofNat, pow_one]
    exact key
  have hpoly : ((Polynomial.X ^ 3 - Polynomial.C 27) * Polynomial.C c : Polynomial k) =
      (Polynomial.X ^ 4 - Polynomial.C 24 * Polynomial.X ^ 1) ^ 3 := Polynomial.coe_injective k key'
  have hlt : (Polynomial.C (24 : k) * Polynomial.X ^ 1).degree < ((4 : ℕ) : WithBot ℕ) :=
    (Polynomial.degree_C_mul_X_pow_le 1 _).trans_lt (by exact_mod_cast (by norm_num : (1 : ℕ) < 4))
  have hmon : (Polynomial.X ^ 4 - Polynomial.C 24 * Polynomial.X ^ 1 : Polynomial k).Monic :=
    Polynomial.monic_X_pow_sub hlt
  have hdeg4 : (Polynomial.X ^ 4 - Polynomial.C 24 * Polynomial.X ^ 1 : Polynomial k).natDegree = 4 := by
    rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt] <;> simp only [Polynomial.natDegree_X_pow]
    exact (Polynomial.natDegree_C_mul_X_pow_le _ 1).trans_lt (by norm_num)
  have hL : ((Polynomial.X ^ 4 - Polynomial.C 24 * Polynomial.X ^ 1) ^ 3 : Polynomial k).natDegree = 12 := by
    rw [hmon.natDegree_pow, hdeg4]
  have hR : ((Polynomial.X ^ 3 - Polynomial.C 27) * Polynomial.C c : Polynomial k).natDegree ≤ 3 := by
    refine (Polynomial.natDegree_mul_le).trans ?_
    rw [Polynomial.natDegree_C, add_zero, Polynomial.natDegree_X_pow_sub_C]
  rw [hpoly, hL] at hR
  omega

end Families

section Main

variable {𝒪 : Type*} [CommRing 𝒪] {k : Type*} [Field k] [IsAlgClosed k]
  (π : 𝒪 →+* k) [IsLocalHom π] (hπ : Function.Surjective π)

include hπ in
theorem main (W : WeierstrassCurve k) [W.IsElliptic] :
    ∃ (E : WeierstrassCurve (PowerSeries 𝒪)) (_ : E.IsElliptic),
      (∃ v : VariableChange k, v • E.map (π.comp (PowerSeries.constantCoeff (R := 𝒪))) = W) ∧
      PowerSeries.map π E.j ≠
        PowerSeries.C (PowerSeries.constantCoeff (PowerSeries.map π E.j)) := by
  classical
  have hεX : (π.comp (PowerSeries.constantCoeff (R := 𝒪))) X = 0 := by simp
  by_cases hj0 : W.j = 0
  · by_cases h3 : (3 : k) = 0
    ·
      have h2 : (2 : k) ≠ 0 := by
        intro h2
        have : (1 : k) = 3 - 2 := by norm_num
        exact one_ne_zero (this.trans (by rw [h2, h3]; norm_num))
      have hΔ := isUnit_curveB_Δ π (𝒪 := 𝒪) h2
      haveI hE : (curveB (𝒪 := 𝒪)).IsElliptic := ⟨hΔ⟩
      haveI : Fact (IsUnit (2 : k)) := ⟨isUnit_iff_ne_zero.mpr h2⟩
      have hjW : (ofJ1728 k).j = W.j := by
        rw [ofJ1728_j, hj0]
        have : (1728 : k) = 3 * 576 := by norm_num
        rw [this, h3, zero_mul]
      obtain ⟨v, hv⟩ := exists_variableChange_of_j_eq _ _ hjW
      refine ⟨curveB, hE, ⟨v, by rwa [curveB_map_constantCoeff _ hεX]⟩, ?_⟩
      exact curveB_j_ne π h2 hE _
    ·
      have hΔ := isUnit_curveC_Δ π (𝒪 := 𝒪) h3
      haveI hE : (curveC (𝒪 := 𝒪)).IsElliptic := ⟨hΔ⟩
      haveI : Fact (IsUnit (3 : k)) := ⟨isUnit_iff_ne_zero.mpr h3⟩
      have hjW : (ofJ0 k).j = W.j := by rw [ofJ0_j, hj0]
      obtain ⟨v, hv⟩ := exists_variableChange_of_j_eq _ _ hjW
      refine ⟨curveC, hE, ⟨v, by rwa [curveC_map_constantCoeff _ hεX]⟩, ?_⟩
      exact curveC_j_ne π hE _
  · by_cases hj1728 : W.j = 1728
    ·
      have h2 : (2 : k) ≠ 0 := by
        intro h2
        apply hj0
        rw [hj1728]
        have : (1728 : k) = 2 * 864 := by norm_num
        rw [this, h2, zero_mul]
      have hΔ := isUnit_curveB_Δ π (𝒪 := 𝒪) h2
      haveI hE : (curveB (𝒪 := 𝒪)).IsElliptic := ⟨hΔ⟩
      haveI : Fact (IsUnit (2 : k)) := ⟨isUnit_iff_ne_zero.mpr h2⟩
      have hjW : (ofJ1728 k).j = W.j := by rw [ofJ1728_j, hj1728]
      obtain ⟨v, hv⟩ := exists_variableChange_of_j_eq _ _ hjW
      refine ⟨curveB, hE, ⟨v, by rwa [curveB_map_constantCoeff _ hεX]⟩, ?_⟩
      exact curveB_j_ne π h2 hE _
    ·
      obtain ⟨jl, hjl⟩ := hπ W.j
      set J : PowerSeries 𝒪 := PowerSeries.C jl + X with hJ
      have hJ0 : π (constantCoeff J) = W.j := by simp [hJ, hjl]
      have hJu : IsUnit J := isUnit_of_apply_constantCoeff_ne_zero π J (by rw [hJ0]; exact hj0)
      have hJu' : IsUnit (J - 1728) := isUnit_of_apply_constantCoeff_ne_zero π _ (by
        rw [map_sub, map_sub, hJ0]; simp only [map_ofNat]; exact sub_ne_zero.mpr hj1728)
      haveI : Fact (IsUnit J) := ⟨hJu⟩
      haveI : Fact (IsUnit (J - 1728)) := ⟨hJu'⟩
      haveI hE : (ofJNe0Or1728 J).IsElliptic := inferInstance
      have hju : IsUnit W.j := isUnit_iff_ne_zero.mpr hj0
      have hju' : IsUnit (W.j - 1728) := isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hj1728)
      haveI : Fact (IsUnit W.j) := ⟨hju⟩
      haveI : Fact (IsUnit (W.j - 1728)) := ⟨hju'⟩
      have hred : (ofJNe0Or1728 J).map (π.comp (PowerSeries.constantCoeff (R := 𝒪))) =
          ofJNe0Or1728 W.j := by
        rw [map_ofJNe0Or1728, RingHom.comp_apply, hJ0]
      have hjW : (ofJNe0Or1728 W.j).j = W.j := ofJNe0Or1728_j W.j
      obtain ⟨v, hv⟩ := exists_variableChange_of_j_eq _ _ hjW
      refine ⟨ofJNe0Or1728 J, hE, ⟨v, by rwa [hred]⟩, ?_⟩
      rw [ofJNe0Or1728_j J, hJ]
      simp only [map_add, PowerSeries.map_C, PowerSeries.map_X, constantCoeff_C, constantCoeff_X,
        add_zero]
      intro h
      have h' := congrArg (fun F => F - PowerSeries.C (π jl)) h
      simp at h'

end Main

end WeierstrassCurve.Deformation

theorem solution {𝒪 : Type*} [CommRing 𝒪] {k : Type*} [Field k] [IsAlgClosed k] (π : 𝒪 →+* k) [IsLocalHom π] (hπ : Function.Surjective π) (W : WeierstrassCurve k) [W.IsElliptic] : ∃ (E : WeierstrassCurve (PowerSeries 𝒪)) (_ : E.IsElliptic), (∃ v : WeierstrassCurve.VariableChange k, v • E.map (π.comp (PowerSeries.constantCoeff (R := 𝒪))) = W) ∧ PowerSeries.map π E.j ≠ PowerSeries.C (PowerSeries.constantCoeff (PowerSeries.map π E.j)) :=
  WeierstrassCurve.Deformation.main π hπ W

end S_WeierstrassCurve_exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C.lean
section
theorem WeierstrassCurve.exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C {𝒪 : Type*} [CommRing 𝒪] {k : Type*} [Field k] [IsAlgClosed k] (π : 𝒪 →+* k) [IsLocalHom π] (hπ : Function.Surjective π) (W : WeierstrassCurve k) [W.IsElliptic] : ∃ (E : WeierstrassCurve (PowerSeries 𝒪)) (_ : E.IsElliptic), (∃ v : WeierstrassCurve.VariableChange k, v • E.map (π.comp (PowerSeries.constantCoeff (R := 𝒪))) = W) ∧ PowerSeries.map π E.j ≠ PowerSeries.C (PowerSeries.constantCoeff (PowerSeries.map π E.j)) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_powerSeries_isElliptic_variableChange_smul_map_eq_and_map_j_ne_C.solution

end
