import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Complex
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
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
import Mathlib.RingTheory.Nilpotent.Exp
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_exists_monic_map_eq_charpoly_and_charpoly_eq_sq_of_span_real_dual_eq_top

set_option autoImplicit false

open Polynomial

namespace RatAnCharpoly

theorem map_charpoly_eq_mul_conj
    {S : Type*} [AddCommGroup S] [Module ℂ S] [FiniteDimensional ℂ S]
    (T : S →ₗ[ℂ] S) (Λ : Submodule ℤ (Module.Dual ℂ S)) [Module.Finite ℤ Λ] [Module.Free ℤ Λ]
    {n : ℕ} (b : Module.Basis (Fin n) ℤ Λ)
    (hli : LinearIndependent ℝ (fun i => ((b i : Λ) : Module.Dual ℂ S)))
    (hsp : Submodule.span ℝ (Set.range fun i => ((b i : Λ) : Module.Dual ℂ S)) = ⊤)
    (τ : Module.End ℤ Λ)
    (hτ : ∀ x : Λ, ((τ x : Λ) : Module.Dual ℂ S) = (x : Module.Dual ℂ S) ∘ₗ T) :
    τ.charpoly.map (algebraMap ℤ ℂ) = T.charpoly * T.charpoly.map (starRingEnd ℂ) := by
  classical

  set A : Matrix (Fin n) (Fin n) ℤ := LinearMap.toMatrix b b τ with hA
  have hP : τ.charpoly = A.charpoly := (LinearMap.charpoly_toMatrix τ b).symm

  set g : Module.End ℂ (Module.Dual ℂ S) := Module.Dual.transpose (R := ℂ) T with hg
  have hgapp : ∀ φ : Module.Dual ℂ S, g φ = φ ∘ₗ T := fun φ => rfl
  set bR : Module.Basis (Fin n) ℝ (Module.Dual ℂ S) := Module.Basis.mk hli (by rw [hsp]) with hbR
  have hbR_apply : ∀ i, bR i = ((b i : Λ) : Module.Dual ℂ S) := fun i => Module.Basis.mk_apply hli _ i
  set gR : Module.End ℝ (Module.Dual ℂ S) := g.restrictScalars ℝ with hgR
  have hAR : LinearMap.toMatrix bR bR gR = A.map (Int.castRingHom ℝ) := by
    ext i j
    have h1 : (τ (b j) : Λ) = ∑ i, A i j • b i := by
      conv_lhs => rw [← b.sum_repr (τ (b j))]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [hA, LinearMap.toMatrix_apply]
    have h2 : gR (bR j) = ∑ i, ((A i j : ℤ) : ℝ) • bR i := by
      rw [hgR, LinearMap.restrictScalars_apply, hbR_apply j, hgapp, ← hτ, h1, Submodule.coe_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Submodule.coe_smul, hbR_apply i, Int.cast_smul_eq_zsmul]
    rw [LinearMap.toMatrix_apply, h2, bR.repr_sum_self, Matrix.map_apply, eq_intCast]

  set m : ℕ := Module.finrank ℂ S with hm
  set bC : Module.Basis (Fin m) ℂ S := Module.finBasis ℂ S with hbC
  set B : Matrix (Fin m) (Fin m) ℂ := LinearMap.toMatrix bC bC T with hB
  have hQ : T.charpoly = B.charpoly := (LinearMap.charpoly_toMatrix T bC).symm
  haveI : Finite (Fin m) := inferInstance
  have hgC : LinearMap.toMatrix bC.dualBasis bC.dualBasis g = B.transpose := by
    rw [hg, LinearMap.toMatrix_transpose]

  have heval : ∀ x : ℝ, ((A.charpoly.map (Int.castRingHom ℂ)).eval (x : ℂ)) =
      (B.charpoly * B.charpoly.map (starRingEnd ℂ)).eval (x : ℂ) := by
    intro x
    set hC : Module.End ℂ (Module.Dual ℂ S) := (x : ℂ) • LinearMap.id - g with hhC
    have hres : hC.restrictScalars ℝ = x • LinearMap.id - gR := by
      apply LinearMap.ext
      intro v
      rw [LinearMap.restrictScalars_apply, hhC, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.id_apply, Complex.coe_smul, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.id_apply, hgR, LinearMap.restrictScalars_apply]
    have hdetR : LinearMap.det (hC.restrictScalars ℝ) =
        (Matrix.scalar (Fin n) x - A.map (Int.castRingHom ℝ)).det := by
      rw [← LinearMap.det_toMatrix bR, hres, map_sub, ← Matrix.toLin_scalar bR,
        LinearMap.toMatrix_toLin, hAR]
    have hdetC : LinearMap.det hC = (Matrix.scalar (Fin m) (x : ℂ) - B.transpose).det := by
      rw [← LinearMap.det_toMatrix bC.dualBasis, hhC, map_sub, ← Matrix.toLin_scalar bC.dualBasis,
        LinearMap.toMatrix_toLin, hgC]
    have hnorm : ((LinearMap.det (hC.restrictScalars ℝ) : ℝ) : ℂ) =
        LinearMap.det hC * starRingEnd ℂ (LinearMap.det hC) := by
      rw [LinearMap.det_restrictScalars, Algebra.norm_complex_apply, Complex.mul_conj]

    have hL : (A.charpoly.map (Int.castRingHom ℂ)).eval (x : ℂ) =
        (((A.map (Int.castRingHom ℝ)).charpoly.eval x : ℝ) : ℂ) := by
      rw [Matrix.charpoly_map, Polynomial.eval_map, Polynomial.eval_map]
      change _ = Complex.ofRealHom (Polynomial.eval₂ (Int.castRingHom ℝ) x A.charpoly)
      rw [Polynomial.hom_eval₂, Complex.ofRealHom_eq_coe]
      congr 1
    have hconj : (B.charpoly.map (starRingEnd ℂ)).eval (x : ℂ) = starRingEnd ℂ (B.charpoly.eval (x : ℂ)) := by
      conv_lhs => rw [← Complex.conj_ofReal x]
      rw [Polynomial.eval_map, Polynomial.eval₂_at_apply]
    rw [hL, Matrix.eval_charpoly, ← hdetR, hnorm, hdetC, ← Matrix.eval_charpoly,
      Matrix.charpoly_transpose, Polynomial.eval_mul, hconj]

  have hpoly : A.charpoly.map (Int.castRingHom ℂ) = B.charpoly * B.charpoly.map (starRingEnd ℂ) := by
    refine Polynomial.eq_of_infinite_eval_eq _ _ ?_
    refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective Complex.ofReal_injective)
    rintro _ ⟨x, rfl⟩
    exact heval x
  rw [hP, hQ, ← hpoly]
  rfl

theorem exists_map_rat_eq_of_sq_eq (n : ℕ) : ∀ (Rq : ℚ[X]), Rq.Monic → Rq.natDegree ≤ n →
    ∀ Q : ℂ[X], Q.Monic → Q ^ 2 = Rq.map (algebraMap ℚ ℂ) →
      ∃ Qq : ℚ[X], Qq.Monic ∧ Qq.map (algebraMap ℚ ℂ) = Q := by
  induction n with
  | zero =>
    intro Rq hRq hdeg Q hQ h
    have hR1 : Rq = 1 := by
      rw [← hRq.natDegree_eq_zero]; omega
    refine ⟨1, monic_one, ?_⟩
    rw [Polynomial.map_one]
    have hQdeg : Q.natDegree = 0 := by
      have := congrArg natDegree h
      rw [hQ.natDegree_pow, hR1, Polynomial.map_one, natDegree_one] at this
      omega
    exact ((hQ.natDegree_eq_zero).mp hQdeg).symm
  | succ n ih =>
    intro Rq hRq hdeg Q hQ h
    by_cases hd : Rq.natDegree ≤ n
    · exact ih Rq hRq hd Q hQ h
    have hpos : 0 < Rq.natDegree := by omega

    obtain ⟨g, hg, hgR⟩ := Polynomial.exists_irreducible_of_natDegree_pos hpos
    have hg0 : g ≠ 0 := hg.ne_zero
    set P : ℚ[X] := g * C (g.leadingCoeff)⁻¹ with hPdef
    have hPmonic : P.Monic := Polynomial.monic_mul_leadingCoeff_inv hg0
    have hPirr : Irreducible P := by
      refine (associated_mul_unit_right g (C (g.leadingCoeff)⁻¹) ?_).irreducible hg
      exact Polynomial.isUnit_C.mpr (IsUnit.inv (isUnit_iff_ne_zero.mpr (leadingCoeff_ne_zero.mpr hg0)))
    have hPR : P ∣ Rq := by
      refine (dvd_trans ?_ hgR)
      refine ⟨C g.leadingCoeff, ?_⟩
      rw [hPdef, mul_assoc, ← C_mul, inv_mul_cancel₀ (leadingCoeff_ne_zero.mpr hg0), C_1, mul_one]

    set ι := algebraMap ℚ ℂ with hι
    have hιinj : Function.Injective ι := (algebraMap ℚ ℂ).injective
    have hPsq : Squarefree (P.map ι) := (hPirr.separable.map (f := ι)).squarefree
    have hPQ2 : P.map ι ∣ Q ^ 2 := by
      rw [h]; exact Polynomial.map_dvd ι hPR
    have hPQ : P.map ι ∣ Q := (hPsq.dvd_pow_iff_dvd two_ne_zero).mp hPQ2
    obtain ⟨Q₁, hQ₁e⟩ := hPQ
    have hPmap : (P.map ι).Monic := hPmonic.map ι
    have hPmap0 : P.map ι ≠ 0 := hPmap.ne_zero
    have hQ₁ : Q₁.Monic := Monic.of_mul_monic_left hPmap (hQ₁e ▸ hQ)

    obtain ⟨R₁, hR₁⟩ := hPR
    have hR₁m : R₁.Monic := Monic.of_mul_monic_left hPmonic (hR₁ ▸ hRq)
    have hkey : P.map ι * Q₁ ^ 2 = R₁.map ι := by
      have h1 : (P.map ι) * (P.map ι * Q₁ ^ 2) = (P.map ι) * R₁.map ι := by
        rw [← Polynomial.map_mul, ← hR₁, ← h, hQ₁e]; ring
      exact mul_left_cancel₀ hPmap0 h1
    have hPR₁ : P ∣ R₁ := by
      rw [← Polynomial.map_dvd_map ι hιinj hPmonic, ← hkey]
      exact dvd_mul_right _ _
    obtain ⟨R₂, hR₂⟩ := hPR₁
    have hR₂m : R₂.Monic := Monic.of_mul_monic_left hPmonic (hR₂ ▸ hR₁m)
    have hQ₁sq : Q₁ ^ 2 = R₂.map ι := by
      have h1 : P.map ι * Q₁ ^ 2 = P.map ι * R₂.map ι := by
        rw [hkey, hR₂, Polynomial.map_mul]
      exact mul_left_cancel₀ hPmap0 h1
    have hR₂deg : R₂.natDegree ≤ n := by
      have h1 : Rq.natDegree = P.natDegree + (P.natDegree + R₂.natDegree) := by
        rw [hR₁, hPmonic.natDegree_mul hR₁m, hR₂, hPmonic.natDegree_mul hR₂m]
      have h2 : 0 < P.natDegree := hPirr.natDegree_pos
      omega
    obtain ⟨Qq₁, hQq₁m, hQq₁⟩ := ih R₂ hR₂m hR₂deg Q₁ hQ₁ hQ₁sq
    refine ⟨P * Qq₁, hPmonic.mul hQq₁m, ?_⟩
    rw [Polynomial.map_mul, hQq₁, ← hQ₁e]

theorem exists_map_int_eq_of_sq_eq (R : ℤ[X]) (hR : R.Monic) (Q : ℂ[X]) (hQ : Q.Monic)
    (h : Q ^ 2 = R.map (algebraMap ℤ ℂ)) :
    ∃ Q₀ : ℤ[X], Q₀.Monic ∧ Q₀.map (algebraMap ℤ ℂ) = Q := by
  have hcomp : (algebraMap ℚ ℂ).comp (algebraMap ℤ ℚ) = algebraMap ℤ ℂ := RingHom.ext_int _ _
  set Rq : ℚ[X] := R.map (algebraMap ℤ ℚ) with hRq
  have hRqm : Rq.Monic := hR.map _
  have h' : Q ^ 2 = Rq.map (algebraMap ℚ ℂ) := by
    rw [h, hRq, Polynomial.map_map, hcomp]
  obtain ⟨Qq, hQqm, hQq⟩ := exists_map_rat_eq_of_sq_eq Rq.natDegree Rq hRqm le_rfl Q hQ h'

  have hsq : Qq ^ 2 = Rq := by
    apply Polynomial.map_injective (algebraMap ℚ ℂ) (algebraMap ℚ ℂ).injective
    rw [Polynomial.map_pow, hQq, h']
  have hdvd : Qq ∣ R.map (algebraMap ℤ ℚ) := ⟨Qq, by rw [← hRq, ← hsq, sq]⟩
  obtain ⟨Q₀, hQ₀⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hR hdvd
  rw [hQqm.leadingCoeff, C_1, mul_one] at hQ₀
  refine ⟨Q₀, ?_, ?_⟩
  · exact Polynomial.monic_of_injective (algebraMap ℤ ℚ).injective_int (hQ₀ ▸ hQqm)
  · rw [← hcomp, ← Polynomial.map_map, hQ₀, hQq]

end RatAnCharpoly

open RatAnCharpoly in
theorem solution
    {S : Type*} [AddCommGroup S] [Module ℂ S] [FiniteDimensional ℂ S]
    (T : S →ₗ[ℂ] S) (hreal : T.charpoly.map (starRingEnd ℂ) = T.charpoly)
    (Λ : Submodule ℤ (Module.Dual ℂ S)) [Module.Finite ℤ Λ] [Module.Free ℤ Λ]
    {n : ℕ} (b : Module.Basis (Fin n) ℤ Λ)
    (hli : LinearIndependent ℝ (fun i => ((b i : Λ) : Module.Dual ℂ S)))
    (hsp : Submodule.span ℝ (Set.range fun i => ((b i : Λ) : Module.Dual ℂ S)) = ⊤)
    (τ : Module.End ℤ Λ)
    (hτ : ∀ x : Λ, ((τ x : Λ) : Module.Dual ℂ S) = (x : Module.Dual ℂ S) ∘ₗ T) :
    ∃ Q : Polynomial ℤ, Q.Monic ∧ Q.map (algebraMap ℤ ℂ) = T.charpoly ∧ τ.charpoly = Q ^ 2 := by
  have h1 : τ.charpoly.map (algebraMap ℤ ℂ) = T.charpoly ^ 2 := by
    rw [map_charpoly_eq_mul_conj T Λ b hli hsp τ hτ, hreal, sq]
  obtain ⟨Q, hQm, hQ⟩ :=
    exists_map_int_eq_of_sq_eq τ.charpoly (LinearMap.charpoly_monic τ) T.charpoly
      (LinearMap.charpoly_monic T) h1.symm
  refine ⟨Q, hQm, hQ, ?_⟩
  apply Polynomial.map_injective (algebraMap ℤ ℂ) (algebraMap ℤ ℂ).injective_int
  rw [h1, Polynomial.map_pow, hQ]

end S_Module_End_exists_monic_map_eq_charpoly_and_charpoly_eq_sq_of_span_real_dual_eq_top
end P2MW

-- merged from Theorems/Thm_Module_End_exists_monic_map_eq_charpoly_and_charpoly_eq_sq_of_span_real_dual_eq_top.lean
section
set_option autoImplicit false

theorem Module.End.exists_monic_map_eq_charpoly_and_charpoly_eq_sq_of_span_real_dual_eq_top
    {S : Type*} [AddCommGroup S] [Module ℂ S] [FiniteDimensional ℂ S]
    (T : S →ₗ[ℂ] S) (hreal : T.charpoly.map (starRingEnd ℂ) = T.charpoly)
    (Λ : Submodule ℤ (Module.Dual ℂ S)) [Module.Finite ℤ Λ] [Module.Free ℤ Λ]
    {n : ℕ} (b : Module.Basis (Fin n) ℤ Λ)
    (hli : LinearIndependent ℝ (fun i => ((b i : Λ) : Module.Dual ℂ S)))
    (hsp : Submodule.span ℝ (Set.range fun i => ((b i : Λ) : Module.Dual ℂ S)) = ⊤)
    (τ : Module.End ℤ Λ)
    (hτ : ∀ x : Λ, ((τ x : Λ) : Module.Dual ℂ S) = (x : Module.Dual ℂ S) ∘ₗ T) :
    ∃ Q : Polynomial ℤ, Q.Monic ∧ Q.map (algebraMap ℤ ℂ) = T.charpoly ∧ τ.charpoly = Q ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_Module_End_exists_monic_map_eq_charpoly_and_charpoly_eq_sq_of_span_real_dual_eq_top.solution

end
