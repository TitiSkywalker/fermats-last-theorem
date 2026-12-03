import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingInvo
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Derivation.Lie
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_irreducible_X_pow_sub_C_of_monoidHom_units_coprime

set_option autoImplicit false

universe u

open Polynomial

theorem solution
    {K : Type u} [Field K] {N : ℕ} (hN : 0 < N) {β : K} (hβ : β ≠ 0)
    (φ : Kˣ →* Multiplicative ℤ)
    (hφ : (Multiplicative.toAdd (φ (Units.mk0 β hβ))).natAbs.Coprime N) :
    Irreducible (X ^ N - C β) := by
  classical
  set P : K[X] := X ^ N - C β with hP
  have hN0 : N ≠ 0 := hN.ne'
  have hPmonic : P.Monic := monic_X_pow_sub_C β hN0
  have hPdeg : P.natDegree = N := natDegree_X_pow_sub_C
  have hPdeg' : P.degree ≠ 0 := by
    rw [degree_X_pow_sub_C hN, Ne, Nat.cast_eq_zero]
    exact hN0

  let L := P.SplittingField
  have hPmapdeg : (P.map (algebraMap K L)).degree ≠ 0 := by
    rw [degree_map]; exact hPdeg'
  obtain ⟨α, hα⟩ := (SplittingField.splits P).exists_eval_eq_zero hPmapdeg
  have hαP : aeval α P = 0 := by rw [aeval_def, ← eval_map]; exact hα
  have hαN : α ^ N = algebraMap K L β := by
    have h1 : aeval α (X ^ N - C β : K[X]) = 0 := hαP
    rw [map_sub, map_pow, aeval_X, aeval_C, sub_eq_zero] at h1
    exact h1
  have hα0 : α ≠ 0 := by
    intro h
    rw [h, zero_pow hN0, eq_comm, map_eq_zero] at hαN
    exact hβ hαN
  have hint : IsIntegral K α := ⟨P, hPmonic, by rw [← aeval_def]; exact hαP⟩
  set q : K[X] := minpoly K α with hq
  have hqirr : Irreducible q := minpoly.irreducible hint
  have hqmonic : q.Monic := minpoly.monic hint
  have hqdvd : q ∣ P := minpoly.dvd K α hαP

  let E := IntermediateField.adjoin K ({α} : Set L)
  let γ : E := IntermediateField.AdjoinSimple.gen K α
  have hγ : (γ : L) = α := IntermediateField.AdjoinSimple.algebraMap_gen K α
  have hγN : γ ^ N = algebraMap K E β := by
    apply Subtype.ext
    rw [SubmonoidClass.coe_pow, hγ, hαN]
    rfl
  have hγ0 : γ ≠ 0 := by
    intro h
    apply hα0
    rw [← hγ, h]
    rfl
  haveI : FiniteDimensional K E := IntermediateField.adjoin.finiteDimensional hint
  have hd : Module.finrank K E = q.natDegree := IntermediateField.adjoin.finrank hint
  have key : β ^ q.natDegree = (Algebra.norm K γ) ^ N := by
    rw [← hd, ← Algebra.norm_algebraMap (S := E) β, ← hγN, map_pow]
  have hn0 : Algebra.norm K γ ≠ 0 := Algebra.norm_ne_zero_iff.mpr hγ0

  have hunits : (Units.mk0 β hβ) ^ q.natDegree = (Units.mk0 (Algebra.norm K γ) hn0) ^ N := by
    ext
    simp [key]
  have hφeq : (q.natDegree : ℤ) * Multiplicative.toAdd (φ (Units.mk0 β hβ)) =
      (N : ℤ) * Multiplicative.toAdd (φ (Units.mk0 (Algebra.norm K γ) hn0)) := by
    have h2 := congrArg (fun u => Multiplicative.toAdd (φ u)) hunits
    simp only [map_pow, toAdd_pow, smul_eq_mul] at h2
    exact h2
  have hdvdZ : (N : ℤ) ∣ (q.natDegree : ℤ) * Multiplicative.toAdd (φ (Units.mk0 β hβ)) :=
    Dvd.intro _ hφeq.symm
  have hdvdN : N ∣ q.natDegree * (Multiplicative.toAdd (φ (Units.mk0 β hβ))).natAbs := by
    have := Int.natAbs_dvd_natAbs.mpr hdvdZ
    simpa [Int.natAbs_mul, Int.natAbs_natCast] using this
  have hdvd : N ∣ q.natDegree := hφ.symm.dvd_of_dvd_mul_right hdvdN

  have hle : q.natDegree ≤ N := hPdeg ▸ natDegree_le_of_dvd hqdvd hPmonic.ne_zero
  have heq : q.natDegree = N := le_antisymm hle (Nat.le_of_dvd (minpoly.natDegree_pos hint) hdvd)
  have hqP : P = q := eq_of_monic_of_dvd_of_natDegree_le hqmonic hPmonic hqdvd (by rw [hPdeg, heq])
  rw [hqP]
  exact hqirr

end S_Polynomial_irreducible_X_pow_sub_C_of_monoidHom_units_coprime
end P2MW

-- merged from Theorems/Thm_Polynomial_irreducible_X_pow_sub_C_of_monoidHom_units_coprime.lean
section
set_option autoImplicit false

universe u

open Polynomial

theorem Polynomial.irreducible_X_pow_sub_C_of_monoidHom_units_coprime
    {K : Type u} [Field K] {N : ℕ} (hN : 0 < N) {β : K} (hβ : β ≠ 0)
    (φ : Kˣ →* Multiplicative ℤ)
    (hφ : (Multiplicative.toAdd (φ (Units.mk0 β hβ))).natAbs.Coprime N) :
    Irreducible (X ^ N - C β) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_irreducible_X_pow_sub_C_of_monoidHom_units_coprime.solution

end
