import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.EllipticDivisibilitySequence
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_isReduced_adjoinRoot_Psi2Sq_of_isUnit

set_option autoImplicit false

universe u

open Polynomial

namespace E24RED

theorem isReduced_adjoinRoot_of_separable {K : Type u} [Field K] {g : K[X]} (hg : g.Separable) :
    IsReduced (AdjoinRoot g) := by
  have h : (Ideal.span {g}).IsRadical := (isRadical_iff_span_singleton).mp hg.squarefree.isRadical
  have := (Ideal.isRadical_iff_quotient_reduced _).mp h
  exact this

theorem separable_Ψ₂Sq {K : Type u} [Field K] (W : WeierstrassCurve K) (h2 : (2 : K) ≠ 0) (hΔ : W.Δ ≠ 0) :
    W.Ψ₂Sq.Separable := by
  classical
  rw [WeierstrassCurve.Ψ₂Sq_eq]
  set P := W.twoTorsionPolynomial with hP
  have ha : P.a ≠ 0 := by
    show (4 : K) ≠ 0
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  have hP0 : P.toPoly ≠ 0 := Cubic.ne_zero_of_a_ne_zero ha
  let L := P.toPoly.SplittingField
  have hs : (P.toPoly.map (algebraMap K L)).Splits := SplittingField.splits _
  have hd : P.discr ≠ 0 :=
    W.twoTorsionPolynomial_discr_ne_zero (isUnit_iff_ne_zero.mpr h2) (isUnit_iff_ne_zero.mpr hΔ)
  have hnodup := (Cubic.discr_ne_zero_iff_roots_nodup ha hs).mp hd
  rw [Cubic.roots, Cubic.map_toPoly] at hnodup
  exact (Polynomial.nodup_aroots_iff_of_splits hP0 hs).mp hnodup

theorem isReduced_adjoinRoot_of_monic_of_forall_prime {R : Type u} [CommRing R] [IsReduced R]
    (q : R[X]) (hq : q.Monic)
    (hfib : ∀ (p : Ideal R) [p.IsPrime], IsReduced (AdjoinRoot (q.map (algebraMap R p.ResidueField)))) :
    IsReduced (AdjoinRoot q) := by
  classical
  refine ⟨fun c hc => ?_⟩
  let B := (AdjoinRoot.powerBasis' hq).basis
  have hB : ∀ i, B i = AdjoinRoot.root q ^ (i : ℕ) := (AdjoinRoot.powerBasis' hq).basis_eq_pow
  rw [B.ext_elem_iff]
  intro i
  rw [map_zero, Finsupp.zero_apply]
  apply IsNilpotent.eq_zero
  rw [nilpotent_iff_mem_prime]
  intro p hp
  let κ := p.ResidueField
  let φ : R →+* κ := algebraMap R κ
  haveI := hfib p
  have hqκ : (q.map φ).Monic := hq.map φ
  have hdeg : (q.map φ).natDegree = q.natDegree := hq.natDegree_map φ

  let ψ : AdjoinRoot q →+* AdjoinRoot (q.map φ) :=
    AdjoinRoot.lift ((AdjoinRoot.of (q.map φ)).comp φ) (AdjoinRoot.root (q.map φ))
      (by rw [← Polynomial.eval₂_map]; exact AdjoinRoot.eval₂_root _)
  have hψof : ∀ r : R, ψ (AdjoinRoot.of q r) = AdjoinRoot.of (q.map φ) (φ r) := fun r => by
    simp only [ψ, AdjoinRoot.lift_of, RingHom.comp_apply]
  have hψroot : ψ (AdjoinRoot.root q) = AdjoinRoot.root (q.map φ) := by
    simp only [ψ, AdjoinRoot.lift_root]

  let B' := ((AdjoinRoot.powerBasis' hqκ).basis).reindex (finCongr hdeg)
  have hB' : ∀ i : Fin q.natDegree, B' i = AdjoinRoot.root (q.map φ) ^ (i : ℕ) := by
    intro i
    simp only [B', Module.Basis.reindex_apply, (AdjoinRoot.powerBasis' hqκ).basis_eq_pow]
    rfl

  have hc' : c = ∑ j, B.repr c j • B j := (B.sum_repr c).symm
  have hψc : ψ c = ∑ j, φ (B.repr c j) • B' j := by
    conv_lhs => rw [hc', map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Algebra.smul_def, Algebra.smul_def, AdjoinRoot.algebraMap_eq, AdjoinRoot.algebraMap_eq, map_mul, hψof,
      hB, hB', map_pow, hψroot]
  have hψ0 : ψ c = 0 := (hc.map ψ).eq_zero
  have key : (B'.repr (ψ c) : Fin q.natDegree → κ) = fun j => φ (B.repr c j) := by
    rw [hψc]
    exact B'.repr_sum_self (fun j => φ (B.repr c j))
  have : φ (B.repr c i) = 0 := by
    have := congrFun key i
    rw [hψ0, map_zero] at this
    exact this.symm.trans (Finsupp.zero_apply)
  exact Ideal.algebraMap_residueField_eq_zero.mp this

end E24RED

open E24RED in
theorem solution
    {R : Type u} [CommRing R] [IsReduced R] (W : WeierstrassCurve R)
    (h2 : IsUnit (2 : R)) (hΔ : IsUnit W.Δ) :
    IsReduced (AdjoinRoot W.Ψ₂Sq) := by
  classical
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI := hR
    haveI : Subsingleton (AdjoinRoot W.Ψ₂Sq) := Ideal.Quotient.subsingleton_iff.mpr (Subsingleton.elim _ _)
    exact ⟨fun x _ => Subsingleton.elim _ _⟩
  obtain ⟨u, hu⟩ : IsUnit (4 : R) := by
    have : (4 : R) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2
  set q := W.Ψ₂Sq with hqdef
  have hlc : q.leadingCoeff = 4 := by
    rw [hqdef, WeierstrassCurve.Ψ₂Sq_eq]
    exact Cubic.leadingCoeff_of_a_ne_zero (by show (4:R) ≠ 0; rw [← hu]; exact u.ne_zero)
  let q' := q * C (↑u⁻¹ : R)
  have hq' : q'.Monic := monic_mul_C_of_leadingCoeff_mul_eq_one (by rw [hlc, ← hu, Units.mul_inv])
  have hspan : (Ideal.span {q} : Ideal R[X]) = Ideal.span {q'} :=
    (Ideal.span_singleton_mul_right_unit (Polynomial.isUnit_C.mpr (Units.isUnit u⁻¹)) q).symm
  let e : AdjoinRoot q ≃+* AdjoinRoot q' := Ideal.quotEquivOfEq hspan
  haveI : IsReduced (AdjoinRoot q') := by
    refine isReduced_adjoinRoot_of_monic_of_forall_prime q' hq' fun p _ => ?_
    let φ := algebraMap R p.ResidueField
    have h2κ : (2 : p.ResidueField) ≠ 0 := by
      have := (h2.map φ).ne_zero; rwa [map_ofNat] at this
    have hΔκ : (W.map φ).Δ ≠ 0 := by rw [WeierstrassCurve.map_Δ]; exact (hΔ.map φ).ne_zero
    have hsep : (q'.map φ).Separable := by
      rw [Polynomial.map_mul, Polynomial.map_C, hqdef, ← WeierstrassCurve.map_Ψ₂Sq]
      exact (separable_Ψ₂Sq _ h2κ hΔκ).mul_unit (Polynomial.isUnit_C.mpr ((Units.isUnit u⁻¹).map φ))
    exact isReduced_adjoinRoot_of_separable hsep
  exact isReduced_of_injective e e.injective

end S_WeierstrassCurve_isReduced_adjoinRoot_Psi2Sq_of_isUnit
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_isReduced_adjoinRoot_Psi2Sq_of_isUnit.lean
section
set_option autoImplicit false

universe u

theorem WeierstrassCurve.isReduced_adjoinRoot_Psi2Sq_of_isUnit
    {R : Type u} [CommRing R] [IsReduced R] (W : WeierstrassCurve R)
    (h2 : IsUnit (2 : R)) (hΔ : IsUnit W.Δ) :
    IsReduced (AdjoinRoot W.Ψ₂Sq) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_isReduced_adjoinRoot_Psi2Sq_of_isUnit.solution

end
