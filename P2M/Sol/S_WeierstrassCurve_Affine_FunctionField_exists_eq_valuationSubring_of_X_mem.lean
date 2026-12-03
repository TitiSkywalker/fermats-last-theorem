import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.RingTheory.DedekindDomain.AdicValuation
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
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

namespace P2MW.S_WeierstrassCurve_Affine_FunctionField_exists_eq_valuationSubring_of_X_mem

open scoped Polynomial.Bivariate nonZeroDivisors
p2m_open "Polynomial Polynomial.Bivariate.Polynomial IsDedekindDomain"

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine a₃ a₁ Affine.CoordinateRing mk a₄ a₂ a₆ Affine.FunctionField toAffine Affine.Point Affine.CoordinateRing.mk Affine.polynomial"
namespace Affine
p2m_export "WeierstrassCurve.Affine" "CoordinateRing CoordinateRing.smul FunctionField Point CoordinateRing.mk CoordinateRing.exists_smul_basis_eq polynomial"
p2m_open "WeierstrassCurve.Affine WeierstrassCurve"

variable {K : Type*} [Field K] (W : Affine K)

namespace CoordinateRing
p2m_export "WeierstrassCurve.Affine.CoordinateRing" "smul YClass mk exists_smul_basis_eq YClass_ne_zero"
p2m_open "WeierstrassCurve.Affine.CoordinateRing"

lemma mk_Y_ne_zero : mk W Y ≠ 0 := by
  simpa [YClass] using YClass_ne_zero (W' := W) 0

lemma mk_Y_mul_mk_Y_add :
    mk W Y * (mk W Y + mk W (C (C W.a₁ * X + C W.a₃))) =
      mk W (C (X ^ 3 + C W.a₂ * X ^ 2 + C W.a₄ * X + C W.a₆)) := by
  have h : mk W (Y ^ 2 + C (C W.a₁ * X + C W.a₃) * Y) =
      mk W (C (X ^ 3 + C W.a₂ * X ^ 2 + C W.a₄ * X + C W.a₆)) :=
    AdjoinRoot.mk_eq_mk.mpr ⟨1, by rw [WeierstrassCurve.Affine.polynomial]; ring1⟩
  rw [map_add, map_mul, map_pow] at h
  rw [← h]
  ring

end CoordinateRing

namespace FunctionField

lemma algebraMap_mk_C_C (c : K) :
    algebraMap W.CoordinateRing W.FunctionField (CoordinateRing.mk W (C (C c))) =
      algebraMap K W.FunctionField c := by
  rw [IsScalarTower.algebraMap_apply K W.CoordinateRing W.FunctionField]
  rfl

theorem exists_eq_valuationSubring_of_X_mem_aux [IsDedekindDomain W.CoordinateRing]
    (O : ValuationSubring W.FunctionField) (hO : O ≠ ⊤)
    (hK : ∀ c : K, algebraMap K W.FunctionField c ∈ O)
    (hx : algebraMap W.CoordinateRing W.FunctionField (CoordinateRing.mk W (C X)) ∈ O) :
    ∃ v : HeightOneSpectrum W.CoordinateRing,
      O = (v.valuation W.FunctionField).valuationSubring := by
  classical
  set ι := algebraMap W.CoordinateRing W.FunctionField with hι

  have hCX : ∀ p : K[X], ι (CoordinateRing.mk W (C p)) ∈ O := by
    intro p
    induction p using Polynomial.induction_on with
    | C c => rw [hι, algebraMap_mk_C_C]; exact hK c
    | add p q hp hq => rw [map_add, map_add, map_add]; exact add_mem hp hq
    | monomial n c h =>
      rw [pow_succ, ← mul_assoc, map_mul, map_mul, map_mul]
      exact mul_mem h hx

  have hY : ι (CoordinateRing.mk W Y) ∈ O := by
    by_contra hY
    have hYinv : (ι (CoordinateRing.mk W Y))⁻¹ ∈ O := (O.mem_or_inv_mem _).resolve_left hY
    have hY0 : ι (CoordinateRing.mk W Y) ≠ 0 := fun h =>
      CoordinateRing.mk_Y_ne_zero W
        (IsFractionRing.injective W.CoordinateRing W.FunctionField (by rwa [map_zero]))
    have key := congrArg ι (CoordinateRing.mk_Y_mul_mk_Y_add W)
    rw [map_mul, map_add] at key
    have : ι (CoordinateRing.mk W Y) =
        ι (CoordinateRing.mk W (C (X ^ 3 + C W.a₂ * X ^ 2 + C W.a₄ * X + C W.a₆))) *
          (ι (CoordinateRing.mk W Y))⁻¹ -
        ι (CoordinateRing.mk W (C (C W.a₁ * X + C W.a₃))) := by
      rw [← key]; field_simp; ring
    exact hY (this ▸ sub_mem (mul_mem (hCX _) hYinv) (hCX _))

  have hR : ∀ f : W.CoordinateRing, ι f ∈ O := by
    intro f
    obtain ⟨p, q, rfl⟩ := CoordinateRing.exists_smul_basis_eq f
    rw [CoordinateRing.smul, CoordinateRing.smul, mul_one, map_add, map_mul]
    exact add_mem (hCX p) (mul_mem (hCX q) hY)

  let φ : W.CoordinateRing →+* O := ι.codRestrict O.toSubring hR
  have hinv : ∀ s : W.CoordinateRing, IsUnit (φ s) → (ι s)⁻¹ ∈ O := by
    intro s hs
    obtain ⟨c, hc⟩ := hs.exists_right_inv
    have hc' : ι s * (c : W.FunctionField) = 1 := by
      have := congrArg ((↑) : O → W.FunctionField) hc
      rw [MulMemClass.coe_mul, OneMemClass.coe_one] at this
      exact this
    rw [← eq_inv_of_mul_eq_one_right hc']
    exact c.2
  let 𝔭 : Ideal W.CoordinateRing := (IsLocalRing.maximalIdeal O).comap φ
  have hmem : ∀ f : W.CoordinateRing, f ∉ 𝔭 ↔ IsUnit (φ f) := fun f =>
    IsLocalRing.notMem_maximalIdeal
  have h𝔭 : 𝔭 ≠ ⊥ := by
    intro h
    apply hO
    rw [eq_top_iff]
    intro z _
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := W.CoordinateRing) z
    have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
    have hbu : IsUnit (φ b) := (hmem b).mp (by rw [h, Ideal.mem_bot]; exact hb0)
    rw [div_eq_mul_inv]
    exact mul_mem (hR a) (hinv b hbu)
  let v : HeightOneSpectrum W.CoordinateRing := ⟨𝔭, Ideal.comap_isPrime φ _, h𝔭⟩
  refine ⟨v, ?_⟩

  have hle : HeightOneSpectrum.valuationSubringAtPrime W.FunctionField v ≤ O := by
    rintro z ⟨a, s, hs, rfl⟩
    exact mul_mem (hR a) (hinv s ((hmem s).mp hs))
  rw [← HeightOneSpectrum.valuationSubringAtPrime_eq_valuationSubring]
  exact (ValuationSubring.eq_of_le_of_ne_top _ hle hO).symm

end FunctionField

end WeierstrassCurve.Affine

theorem solution {K : Type*} [Field K] (W : WeierstrassCurve K) [IsDedekindDomain W.toAffine.CoordinateRing] (O : ValuationSubring W.toAffine.FunctionField) (hO : O ≠ ⊤) (hK : ∀ c : K, algebraMap K W.toAffine.FunctionField c ∈ O) (hX : algebraMap W.toAffine.CoordinateRing W.toAffine.FunctionField (WeierstrassCurve.Affine.CoordinateRing.mk W.toAffine (Polynomial.C Polynomial.X)) ∈ O) : ∃ v : IsDedekindDomain.HeightOneSpectrum W.toAffine.CoordinateRing, O = (v.valuation W.toAffine.FunctionField).valuationSubring :=
  WeierstrassCurve.Affine.FunctionField.exists_eq_valuationSubring_of_X_mem_aux W.toAffine O hO hK hX

end S_WeierstrassCurve_Affine_FunctionField_exists_eq_valuationSubring_of_X_mem
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_Affine_FunctionField_exists_eq_valuationSubring_of_X_mem.lean
section
theorem WeierstrassCurve.Affine.FunctionField.exists_eq_valuationSubring_of_X_mem {K : Type*} [Field K] (W : WeierstrassCurve K) [IsDedekindDomain W.toAffine.CoordinateRing] (O : ValuationSubring W.toAffine.FunctionField) (hO : O ≠ ⊤) (hK : ∀ c : K, algebraMap K W.toAffine.FunctionField c ∈ O) (hX : algebraMap W.toAffine.CoordinateRing W.toAffine.FunctionField (WeierstrassCurve.Affine.CoordinateRing.mk W.toAffine (Polynomial.C Polynomial.X)) ∈ O) : ∃ v : IsDedekindDomain.HeightOneSpectrum W.toAffine.CoordinateRing, O = (v.valuation W.toAffine.FunctionField).valuationSubring := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_FunctionField_exists_eq_valuationSubring_of_X_mem.solution

end
