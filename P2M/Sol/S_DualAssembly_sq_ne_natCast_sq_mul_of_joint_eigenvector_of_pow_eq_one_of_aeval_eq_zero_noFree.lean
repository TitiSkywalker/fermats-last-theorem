import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_DualAssembly_sq_ne_natCast_sq_mul_of_joint_eigenvector_of_pow_eq_one_of_aeval_eq_zero_noFree

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    (p : ℕ) [Fact p.Prime] {T : Type*} [AddCommGroup T] [Module ℤ_[p] T]
    (K : Type*) [Field K] [IsAlgClosed K] [CharZero K] [Algebra ℤ_[p] K]
    (A D : Module.End ℤ_[p] T) (m : ℕ) (hm : 0 < m) (hD : D ^ m = 1)
    (c : ℕ) (P : Polynomial ℤ) (hPm : P.Monic) (hPA : Polynomial.aeval A P = 0)
    (hroots : ∀ z : ℂ, Polynomial.aeval z P = 0 → ‖z‖ < c)
    (v : K ⊗[ℤ_[p]] T) (a e : K) (hv : v ≠ 0)
    (hA : A.baseChange K v = a • v) (hDv : D.baseChange K v = e • v) :
    a ^ 2 ≠ (algebraMap ℤ_[p] K ((c : ℕ) : ℤ_[p])) ^ 2 * e := by
  classical
  intro hae

  have hbc : ∀ (Q : Polynomial ℤ_[p]) (f : Module.End ℤ_[p] T),
      (Polynomial.aeval f Q).baseChange K = Polynomial.aeval (f.baseChange K) Q := by
    intro Q f
    induction Q using Polynomial.induction_on' with
    | add q r hq hr => rw [map_add, map_add, LinearMap.baseChange_add, hq, hr]
    | monomial n z =>
      have hpow : ∀ k : ℕ, (f ^ k).baseChange K = f.baseChange K ^ k := by
        intro k
        induction k with
        | zero => rw [pow_zero, pow_zero, LinearMap.baseChange_one]
        | succ k ih => rw [pow_succ, pow_succ, LinearMap.baseChange_mul, ih]
      rw [Polynomial.aeval_monomial, Polynomial.aeval_monomial, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
        smul_one_mul, smul_one_mul, LinearMap.baseChange_smul, hpow]

  have hroot : ∀ (Q : Polynomial ℤ) (f : Module.End ℤ_[p] T), Polynomial.aeval f Q = 0 →
      ∀ (u : K ⊗[ℤ_[p]] T) (x : K), u ≠ 0 → f.baseChange K u = x • u → Polynomial.aeval x Q = 0 := by
    intro Q f hfQ u x hu hx
    set Qp : Polynomial ℤ_[p] := Q.map (algebraMap ℤ ℤ_[p]) with hQp
    have hQK : Polynomial.aeval (f.baseChange K) Qp = 0 := by
      rw [← hbc, hQp, Polynomial.aeval_map_algebraMap, hfQ, LinearMap.baseChange_zero]
    have hev : Module.End.HasEigenvector (f.baseChange K) x u := ⟨Module.End.mem_eigenspace_iff.2 hx, hu⟩
    have h1 := Module.End.aeval_apply_of_hasEigenvector (p := Qp.map (algebraMap ℤ_[p] K)) hev
    rw [Polynomial.aeval_map_algebraMap, hQK, LinearMap.zero_apply, Polynomial.eval_map_algebraMap, hQp,
      Polynomial.aeval_map_algebraMap] at h1
    exact ((smul_eq_zero.1 h1.symm).resolve_right hu)
  have hPa : Polynomial.aeval a P = 0 := hroot P A hPA v a hv hA

  have hDQ : Polynomial.aeval D (Polynomial.X ^ m - 1 : Polynomial ℤ) = 0 := by
    rw [map_sub, map_pow, Polynomial.aeval_X, map_one, hD, sub_self]
  have hem : e ^ m = 1 := by
    have := hroot _ D hDQ v e hv hDv
    rw [map_sub, map_pow, Polynomial.aeval_X, map_one, sub_eq_zero] at this
    exact this

  have hia : IsIntegral ℤ a := ⟨P, hPm, hPa⟩
  have hie : IsIntegral ℤ e := by
    refine ⟨Polynomial.X ^ m - 1, Polynomial.monic_X_pow_sub_C 1 hm.ne', ?_⟩
    rw [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_one, hem, sub_self]
  have hqa : IsIntegral ℚ a := hia.tower_top
  have hqe : IsIntegral ℚ e := hie.tower_top
  let S : Subalgebra ℚ K := Algebra.adjoin ℚ {a, e}
  haveI : Algebra.IsIntegral ℚ S := Algebra.IsIntegral.adjoin (by
    intro x hx
    rcases hx with rfl | hx
    · exact hqa
    · rw [Set.mem_singleton_iff] at hx; rw [hx]; exact hqe)
  haveI : Algebra.IsAlgebraic ℚ S := Algebra.IsIntegral.isAlgebraic
  let ι : S →ₐ[ℚ] ℂ := IsAlgClosed.lift
  have ha' : a ∈ S := Algebra.subset_adjoin (Set.mem_insert a {e})
  have he' : e ∈ S := Algebra.subset_adjoin (Set.mem_insert_of_mem a (Set.mem_singleton e))

  set PQ : Polynomial ℚ := P.map (algebraMap ℤ ℚ) with hPQ
  have hna : ‖ι ⟨a, ha'⟩‖ < c := by
    apply hroots
    have h1 : Polynomial.aeval (⟨a, ha'⟩ : S) PQ = 0 := by
      apply Subtype.ext
      rw [Polynomial.aeval_subalgebra_coe, hPQ, Polynomial.aeval_map_algebraMap]
      exact hPa
    have h2 := congrArg ι h1
    rw [← Polynomial.aeval_algHom_apply, map_zero, hPQ, Polynomial.aeval_map_algebraMap] at h2
    exact h2
  have hne : ‖ι ⟨e, he'⟩‖ = 1 := by
    have h1 : (⟨e, he'⟩ : S) ^ m = 1 := by apply Subtype.ext; simp [hem]
    have h2 : (ι ⟨e, he'⟩) ^ m = 1 := by rw [← map_pow, h1, map_one]
    have h3 : ‖ι ⟨e, he'⟩‖ ^ m = 1 := by rw [← norm_pow, h2, norm_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hm.ne').1 h3

  have haeS : (⟨a, ha'⟩ : S) ^ 2 = ((c : ℚ) • 1 : S) ^ 2 * ⟨e, he'⟩ := by
    apply Subtype.ext
    simp only [Subalgebra.coe_mul, Subalgebra.coe_pow, Subalgebra.coe_smul, Subalgebra.coe_one]
    rw [hae]
    simp
  have haeC : ι ⟨a, ha'⟩ ^ 2 = (c : ℂ) ^ 2 * ι ⟨e, he'⟩ := by
    rw [← map_pow, haeS, map_mul, map_pow, map_smul, map_one]
    simp
  have hlt : ‖ι ⟨a, ha'⟩ ^ 2‖ < (c : ℝ) ^ 2 := by
    rw [norm_pow]
    exact pow_lt_pow_left₀ hna (norm_nonneg _) two_ne_zero
  rw [haeC, norm_mul, norm_pow, Complex.norm_natCast, hne, mul_one] at hlt
  exact lt_irrefl _ hlt

end S_DualAssembly_sq_ne_natCast_sq_mul_of_joint_eigenvector_of_pow_eq_one_of_aeval_eq_zero_noFree
end P2MW

-- merged from Theorems/Thm_DualAssembly_sq_ne_natCast_sq_mul_of_joint_eigenvector_of_pow_eq_one_of_aeval_eq_zero_noFree.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem DualAssembly.sq_ne_natCast_sq_mul_of_joint_eigenvector_of_pow_eq_one_of_aeval_eq_zero_noFree
    (p : ℕ) [Fact p.Prime] {T : Type*} [AddCommGroup T] [Module ℤ_[p] T]
    (K : Type*) [Field K] [IsAlgClosed K] [CharZero K] [Algebra ℤ_[p] K]
    (A D : Module.End ℤ_[p] T) (m : ℕ) (hm : 0 < m) (hD : D ^ m = 1)
    (c : ℕ) (P : Polynomial ℤ) (hPm : P.Monic) (hPA : Polynomial.aeval A P = 0)
    (hroots : ∀ z : ℂ, Polynomial.aeval z P = 0 → ‖z‖ < c)
    (v : K ⊗[ℤ_[p]] T) (a e : K) (hv : v ≠ 0)
    (hA : A.baseChange K v = a • v) (hDv : D.baseChange K v = e • v) :
    a ^ 2 ≠ (algebraMap ℤ_[p] K ((c : ℕ) : ℤ_[p])) ^ 2 * e := by p2m_exact_reverting @_root_.P2MW.S_DualAssembly_sq_ne_natCast_sq_mul_of_joint_eigenvector_of_pow_eq_one_of_aeval_eq_zero_noFree.solution

end
