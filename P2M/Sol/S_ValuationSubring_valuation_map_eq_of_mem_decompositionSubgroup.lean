import Mathlib.Algebra.Algebra.Rat
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Algebra.Field.ZMod
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.RingTheory.Int.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.Valuation.ValuationSubring
import P2M.Util
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup

open scoped Pointwise

namespace NIsoAux

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

theorem apply_mem_iff {A : ValuationSubring L} {σ : L ≃ₐ[K] L}
    (hσ : σ ∈ A.decompositionSubgroup K) (x : L) : σ x ∈ A ↔ x ∈ A := by
  have hσ' : σ⁻¹ • A = A :=
    MulAction.mem_stabilizer_iff.mp ((A.decompositionSubgroup K).inv_mem hσ)
  calc σ x ∈ A ↔ σ • x ∈ A := Iff.rfl
    _ ↔ x ∈ σ⁻¹ • A := by rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, inv_inv]
    _ ↔ x ∈ A := by rw [hσ']

theorem apply_mem_nonunits_iff {A : ValuationSubring L} {σ : L ≃ₐ[K] L}
    (hσ : σ ∈ A.decompositionSubgroup K) (x : L) : σ x ∈ A.nonunits ↔ x ∈ A.nonunits := by
  have h1 : σ x = 0 ↔ x = 0 := by
    constructor
    · intro h; exact σ.injective (by rw [h, _root_.map_zero])
    · intro h; rw [h, _root_.map_zero]
  rw [ValuationSubring.mem_nonunits_iff_or, ValuationSubring.mem_nonunits_iff_or, ← map_inv₀, h1,
    apply_mem_iff hσ]

theorem valuation_lt_of_lt {A : ValuationSubring L} {σ : L ≃ₐ[K] L}
    (hσ : σ ∈ A.decompositionSubgroup K) {a b : L}
    (h : A.valuation a < A.valuation b) : A.valuation (σ a) < A.valuation (σ b) := by
  have hb : b ≠ 0 := by
    rintro rfl
    rw [_root_.map_zero] at h
    exact (not_lt_of_ge zero_le') h
  have hb' : σ b ≠ 0 := fun h0 => hb (σ.injective (by rw [h0, _root_.map_zero]))
  have hvb : 0 < A.valuation b := lt_of_le_of_lt zero_le' h
  have hvb' : 0 < A.valuation (σ b) :=
    lt_of_le_of_ne zero_le' (Ne.symm ((Valuation.ne_zero_iff _).mpr hb'))

  have hab : a / b ∈ A.nonunits := by
    rw [ValuationSubring.mem_nonunits_iff, map_div₀, div_lt_one₀ hvb]
    exact h
  have hab' : σ a / σ b ∈ A.nonunits := by
    rw [← map_div₀, apply_mem_nonunits_iff hσ]
    exact hab
  rw [ValuationSubring.mem_nonunits_iff, map_div₀, div_lt_one₀ hvb'] at hab'
  exact hab'

theorem exists_pow_apply_eq [Algebra.IsAlgebraic K L] (σ : L ≃ₐ[K] L) (z : L) :
    ∃ N : ℕ, 0 < N ∧ (σ ^ N) z = z := by
  classical
  have hz : IsIntegral K z := Algebra.IsIntegral.isIntegral z
  have hp0 : minpoly K z ≠ 0 := minpoly.ne_zero hz
  have hmem : ∀ n : ℕ, (σ ^ n) z ∈ (minpoly K z).rootSet L := by
    intro n
    rw [Polynomial.mem_rootSet]
    refine ⟨hp0, ?_⟩
    rw [Polynomial.aeval_algHom_apply (σ ^ n) z (minpoly K z), minpoly.aeval, _root_.map_zero]
  let f : ℕ → (minpoly K z).rootSet L := fun n => ⟨(σ ^ n) z, hmem n⟩
  obtain ⟨m, n, hmn, hfmn⟩ := Finite.exists_ne_map_eq_of_infinite f
  have hval : (σ ^ m) z = (σ ^ n) z := congrArg Subtype.val hfmn

  have key : ∀ m n : ℕ, m < n → (σ ^ m) z = (σ ^ n) z → ∃ N : ℕ, 0 < N ∧ (σ ^ N) z = z := by
    intro m n hlt heq
    refine ⟨n - m, Nat.sub_pos_of_lt hlt, ?_⟩
    apply (σ ^ m).injective
    rw [← AlgEquiv.mul_apply, ← pow_add, Nat.add_sub_cancel' hlt.le]
    exact heq.symm
  rcases lt_or_gt_of_ne hmn with hlt | hlt
  · exact key m n hlt hval
  · exact key n m hlt hval.symm

theorem not_valuation_apply_lt [Algebra.IsAlgebraic K L] {A : ValuationSubring L}
    {σ : L ≃ₐ[K] L} (hσ : σ ∈ A.decompositionSubgroup K) (z : L) :
    ¬ A.valuation (σ z) < A.valuation z := by
  intro h

  have step : ∀ k : ℕ, A.valuation ((σ ^ (k + 1)) z) < A.valuation ((σ ^ k) z) := by
    intro k
    induction k with
    | zero => simpa using h
    | succ k ih =>
      have := valuation_lt_of_lt hσ ih
      rwa [← AlgEquiv.mul_apply, ← AlgEquiv.mul_apply, ← pow_succ', ← pow_succ'] at this
  have chain : ∀ k : ℕ, A.valuation ((σ ^ (k + 1)) z) < A.valuation z := by
    intro k
    induction k with
    | zero => simpa using h
    | succ k ih => exact lt_trans (step (k + 1)) ih

  obtain ⟨N, hN, hfix⟩ := exists_pow_apply_eq σ z
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 1 := ⟨N - 1, by omega⟩
  have := chain k
  rw [hfix] at this
  exact lt_irrefl _ this

theorem valuation_apply_eq [Algebra.IsAlgebraic K L] {A : ValuationSubring L}
    {σ : L ≃ₐ[K] L} (hσ : σ ∈ A.decompositionSubgroup K) (z : L) :
    A.valuation (σ z) = A.valuation z := by
  rcases lt_trichotomy (A.valuation (σ z)) (A.valuation z) with h | h | h
  · exact absurd h (not_valuation_apply_lt hσ z)
  · exact h
  · exfalso
    have hσ' : σ⁻¹ ∈ A.decompositionSubgroup K := (A.decompositionSubgroup K).inv_mem hσ
    apply not_valuation_apply_lt hσ' (σ z)
    have e : σ⁻¹ (σ z) = z := by
      rw [← AlgEquiv.mul_apply, inv_mul_cancel, AlgEquiv.one_apply]
    rw [e]
    exact h

end NIsoAux

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

theorem solution (A : ValuationSubring (AlgebraicClosure ℚ)) {σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hσ : σ ∈ A.decompositionSubgroup ℚ) (z : AlgebraicClosure ℚ) : A.valuation (σ z) = A.valuation z := by

  have halg : @Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) _ _ (AlgebraicClosure.instAlgebra ℚ) :=
    inferInstance
  exact @NIsoAux.valuation_apply_eq ℚ (AlgebraicClosure ℚ) _ _ _ halg A σ hσ z

end S_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup
end P2MW

-- merged from Theorems/Thm_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup.lean
section
open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem ValuationSubring.valuation_map_eq_of_mem_decompositionSubgroup (A : ValuationSubring (AlgebraicClosure ℚ)) {σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hσ : σ ∈ A.decompositionSubgroup ℚ) (z : AlgebraicClosure ℚ) : A.valuation (σ z) = A.valuation z := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup.solution

end
