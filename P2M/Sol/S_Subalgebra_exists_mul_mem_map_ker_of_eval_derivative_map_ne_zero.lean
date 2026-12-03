import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.Different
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
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Unramified
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Conductor
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FractionalIdeal.Extended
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
import Mathlib.RingTheory.Trace.Quotient
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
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

namespace P2MW.S_Subalgebra_exists_mul_mem_map_ker_of_eval_derivative_map_ne_zero

set_option linter.unusedSectionVars false
set_option autoImplicit false

open Polynomial

namespace DedekindKummerSimpleRoot

variable {P K L : Type*} [CommRing P] [IsDomain P] [IsIntegrallyClosed P]
  [Field K] [Algebra P K] [IsFractionRing P K]
  [Field L] [Algebra K L] [Algebra P L] [IsScalarTower P K L]
  [FiniteDimensional K L] [Algebra.IsSeparable K L]

theorem exists_aeval_eq_derivative_minpoly_mul {x : L} (hx : Algebra.adjoin K {x} = ⊤) (hPx : IsIntegral P x)
    {y : L} (hy : IsIntegral P y) :
    ∃ f : P[X], aeval x (derivative (minpoly P x)) * y = aeval x f := by
  classical
  have hdual := traceForm_dualSubmodule_adjoin P K hx hPx
  have hy_dual : y ∈ (Algebra.traceForm K L).dualSubmodule
      (Subalgebra.toSubmodule (Algebra.adjoin P {x})) := by
    rw [LinearMap.BilinForm.mem_dualSubmodule]
    intro z hz
    have hz' : IsIntegral P z := by
      have hle : Algebra.adjoin P {x} ≤ integralClosure P L := by
        rw [Algebra.adjoin_le_iff, Set.singleton_subset_iff]
        exact hPx
      exact hle hz
    have htr : IsIntegral P (Algebra.trace K L (y * z)) := Algebra.isIntegral_trace (hy.mul hz')
    obtain ⟨a, ha⟩ := (IsIntegrallyClosed.isIntegral_iff (R := P) (K := K)).mp htr
    rw [Algebra.traceForm_apply, Submodule.mem_one]
    exact ⟨a, ha⟩
  rw [hdual, Submodule.mem_smul_pointwise_iff_exists] at hy_dual
  obtain ⟨n, hn, rfl⟩ := hy_dual
  rw [Subalgebra.mem_toSubmodule, Algebra.adjoin_singleton_eq_range_aeval] at hn
  obtain ⟨f, rfl⟩ := hn
  refine ⟨f, ?_⟩
  have hne : aeval x (derivative (minpoly K x)) ≠ 0 :=
    (Algebra.IsSeparable.isSeparable K x).aeval_derivative_ne_zero (minpoly.aeval K x)
  have hmin : minpoly K x = (minpoly P x).map (algebraMap P K) :=
    minpoly.isIntegrallyClosed_eq_field_fractions' K hPx
  have hder : aeval x (derivative (minpoly P x)) = aeval x (derivative (minpoly K x)) := by
    rw [hmin, derivative_map, aeval_map_algebraMap]
  rw [hder, smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hne, one_mul]
  rfl

theorem exists_aeval_eq_derivative_mul {x : L} (hx : Algebra.adjoin K {x} = ⊤)
    {g : P[X]} (hg : g.Monic) (hgx : aeval x g = 0) {y : L} (hy : IsIntegral P y) :
    ∃ f : P[X], aeval x (derivative g) * y = aeval x f := by
  have hPx : IsIntegral P x := ⟨g, hg, by rw [← aeval_def]; exact hgx⟩
  obtain ⟨f₀, hf₀⟩ := exists_aeval_eq_derivative_minpoly_mul (P := P) (K := K) hx hPx hy
  haveI : FaithfulSMul P L := (faithfulSMul_iff_algebraMap_injective P L).mpr (by
    rw [IsScalarTower.algebraMap_eq P K L]
    exact (algebraMap K L).injective.comp (IsFractionRing.injective P K))
  obtain ⟨k, hk⟩ := minpoly.isIntegrallyClosed_dvd hPx hgx
  refine ⟨k * f₀, ?_⟩
  rw [hk, derivative_mul, map_add, map_mul, map_mul, minpoly.aeval, zero_mul, add_zero, map_mul, ← hf₀]
  ring

theorem aeval_mem_map_of_forall_coeff_mem {D : Type*} [CommRing D] [Algebra P D] (I : Ideal P)
    (t : D) (q : P[X]) (hq : ∀ i, q.coeff i ∈ I) :
    aeval t q ∈ I.map (algebraMap P D) := by
  rw [aeval_eq_sum_range]
  refine Ideal.sum_mem _ fun i _ => ?_
  rw [Algebra.smul_def]
  exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ (hq i))

theorem map_aeval_eq_eval_map {D κ : Type*} [CommRing D] [Algebra P D] [CommRing κ] (φ : D →+* κ)
    (t : D) (q : P[X]) :
    φ (aeval t q) = (q.map (φ.comp (algebraMap P D))).eval (φ t) := by
  rw [aeval_def, hom_eval₂, eval_map]

variable {κ : Type*} [Field κ]

theorem main (D : Subalgebra P L) (φ : ↥D →+* κ) (hφ : Function.Surjective (φ.comp (algebraMap P ↥D)))
    (t : ↥D) (ht : Algebra.adjoin K {(t : L)} = ⊤)
    (g : P[X]) (hg : g.Monic) (hgt : aeval t g = 0)
    (hsimple : (g.map (φ.comp (algebraMap P ↥D))).derivative.eval (φ t) ≠ 0)
    (c : ↥D) (hcint : IsIntegral P (c : L)) (hc : φ c = 0) :
    ∃ s : ↥D, φ s ≠ 0 ∧
      s * c ∈ (RingHom.ker (φ.comp (algebraMap P ↥D))).map (algebraMap P ↥D) := by
  classical
  have hinj : Function.Injective (algebraMap ↥D L) := Subtype.coe_injective
  set x : L := (t : L) with hxdef
  set ψ : P →+* κ := φ.comp (algebraMap P ↥D) with hψ
  set a : κ := φ t with hadef
  have hgx : aeval x g = 0 := by
    have := congrArg (algebraMap ↥D L) hgt
    rwa [map_zero, ← aeval_algebraMap_apply] at this

  obtain ⟨f, hf⟩ := exists_aeval_eq_derivative_mul (P := P) (K := K) ht hg hgx hcint
  have hfD : aeval t (derivative g) * c = aeval t f := by
    apply hinj
    rw [map_mul, ← aeval_algebraMap_apply, ← aeval_algebraMap_apply]
    exact hf

  set gbar : κ[X] := g.map ψ with hgbar
  have hroot : gbar.eval a = 0 := by
    have h := map_aeval_eq_eval_map φ t g
    rw [hgt, map_zero] at h
    exact h.symm
  have hfbar : (f.map ψ).eval a = 0 := by
    have h := map_aeval_eq_eval_map φ t f
    rw [← hfD, map_mul, hc, mul_zero] at h
    exact h.symm

  set w : κ[X] := gbar /ₘ (X - Polynomial.C a) with hw
  have hgw : (X - Polynomial.C a) * w = gbar := (mul_divByMonic_eq_iff_isRoot).mpr hroot
  set f₁ : κ[X] := f.map ψ /ₘ (X - Polynomial.C a) with hf₁
  have hff₁ : (X - Polynomial.C a) * f₁ = f.map ψ := (mul_divByMonic_eq_iff_isRoot).mpr hfbar
  have hw1 : w.eval a ≠ 0 := by
    have hd : gbar.derivative = w + (X - Polynomial.C a) * derivative w := by
      rw [← hgw, derivative_mul, derivative_X_sub_C, one_mul]
    have h2 : gbar.derivative.eval a = w.eval a := by
      rw [hd, eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, add_zero]
    rw [← h2]
    exact hsimple

  obtain ⟨W, hW⟩ := map_surjective ψ hφ w
  obtain ⟨F₁, hF₁⟩ := map_surjective ψ hφ f₁
  set Dp : P[X] := f * W - F₁ * g with hDp
  have hDmap : Dp.map ψ = 0 := by
    rw [hDp, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_mul, hW, hF₁, ← hgbar, ← hff₁, ← hgw]
    ring
  have hcoeff : ∀ i, Dp.coeff i ∈ RingHom.ker ψ := by
    intro i
    rw [RingHom.mem_ker, ← coeff_map, hDmap, coeff_zero]
  have hDt : aeval t Dp = (aeval t (derivative g) * aeval t W) * c := by
    rw [hDp, map_sub, map_mul, map_mul, hgt, mul_zero, sub_zero, ← hfD]
    ring
  refine ⟨aeval t (derivative g) * aeval t W, ?_, ?_⟩
  · rw [map_mul, map_aeval_eq_eval_map φ t (derivative g), map_aeval_eq_eval_map φ t W,
      ← derivative_map, hW]
    exact mul_ne_zero hsimple hw1
  · rw [← hDt]
    exact aeval_mem_map_of_forall_coeff_mem _ t Dp hcoeff

end DedekindKummerSimpleRoot

theorem solution
    {P K L κ : Type*} [CommRing P] [IsDomain P] [IsIntegrallyClosed P]
    [Field K] [Algebra P K] [IsFractionRing P K]
    [Field L] [Algebra K L] [Algebra P L] [IsScalarTower P K L]
    [FiniteDimensional K L] [Algebra.IsSeparable K L] [Field κ]
    (D : Subalgebra P L) (φ : ↥D →+* κ) (hφ : Function.Surjective (φ.comp (algebraMap P ↥D)))
    (t : ↥D) (ht : Algebra.adjoin K {(t : L)} = ⊤)
    (g : Polynomial P) (hg : g.Monic) (hgt : Polynomial.aeval t g = 0)
    (hsimple : ((g.map (φ.comp (algebraMap P ↥D))).derivative).eval (φ t) ≠ 0)
    (c : ↥D) (hcint : IsIntegral P (c : L)) (hc : φ c = 0) :
    ∃ s : ↥D, φ s ≠ 0 ∧
      s * c ∈ (RingHom.ker (φ.comp (algebraMap P ↥D))).map (algebraMap P ↥D) :=
  DedekindKummerSimpleRoot.main D φ hφ t ht g hg hgt hsimple c hcint hc

end S_Subalgebra_exists_mul_mem_map_ker_of_eval_derivative_map_ne_zero
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_mul_mem_map_ker_of_eval_derivative_map_ne_zero.lean
section
open Polynomial

theorem Subalgebra.exists_mul_mem_map_ker_of_eval_derivative_map_ne_zero
    {P K L κ : Type*} [CommRing P] [IsDomain P] [IsIntegrallyClosed P]
    [Field K] [Algebra P K] [IsFractionRing P K]
    [Field L] [Algebra K L] [Algebra P L] [IsScalarTower P K L]
    [FiniteDimensional K L] [Algebra.IsSeparable K L] [Field κ]
    (D : Subalgebra P L) (φ : ↥D →+* κ) (hφ : Function.Surjective (φ.comp (algebraMap P ↥D)))
    (t : ↥D) (ht : Algebra.adjoin K {(t : L)} = ⊤)
    (g : Polynomial P) (hg : g.Monic) (hgt : Polynomial.aeval t g = 0)
    (hsimple : ((g.map (φ.comp (algebraMap P ↥D))).derivative).eval (φ t) ≠ 0)
    (c : ↥D) (hcint : IsIntegral P (c : L)) (hc : φ c = 0) :
    ∃ s : ↥D, φ s ≠ 0 ∧
      s * c ∈ (RingHom.ker (φ.comp (algebraMap P ↥D))).map (algebraMap P ↥D) := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_mul_mem_map_ker_of_eval_derivative_map_ne_zero.solution

end
