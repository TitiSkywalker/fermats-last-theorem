import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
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
import Lean.Meta.Inductive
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
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsAlgebraic_mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct Polynomial AlgebraicGeometry.Polynomial"

theorem solution
    (K : Type) [Field K] [CharZero K]
    (C : Type) [Field C] [IsAlgClosed C] [CharZero C]
    (h : IsDomain (K ⊗[ℚ] C))
    (x : K) (hx : IsAlgebraic ℚ x) :
    x ∈ Set.range (algebraMap ℚ K) := by
  classical
  haveI := h

  have hint : IsIntegral ℚ x := hx.isIntegral
  set p : ℚ[X] := minpoly ℚ x with hp
  have hpmonic : p.Monic := minpoly.monic hint
  have hpx : aeval x p = 0 := minpoly.aeval ℚ x

  let ιC : C →+* K ⊗[ℚ] C := (Algebra.TensorProduct.includeRight : C →ₐ[ℚ] K ⊗[ℚ] C).toRingHom
  let ιK : K →+* K ⊗[ℚ] C := (Algebra.TensorProduct.includeLeftRingHom : K →+* K ⊗[ℚ] C)
  let ψ : C[X] →+* K ⊗[ℚ] C := Polynomial.eval₂RingHom ιC (x ⊗ₜ[ℚ] (1 : C))

  have hψp : ψ (p.map (algebraMap ℚ C)) = 0 := by
    show Polynomial.eval₂ ιC (x ⊗ₜ[ℚ] (1 : C)) (p.map (algebraMap ℚ C)) = 0
    rw [Polynomial.eval₂_map]
    have hcomp : ιC.comp (algebraMap ℚ C) = ιK.comp (algebraMap ℚ K) := by
      ext q
      show (1 : K) ⊗ₜ[ℚ] (algebraMap ℚ C q) = (algebraMap ℚ K q) ⊗ₜ[ℚ] (1 : C)
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, TensorProduct.tmul_smul, TensorProduct.smul_tmul']
    rw [hcomp, ← Polynomial.eval₂_map, show x ⊗ₜ[ℚ] (1 : C) = ιK x from rfl]
    have : Polynomial.eval₂ ιK (ιK x) (p.map (algebraMap ℚ K)) = ιK (Polynomial.eval₂ (RingHom.id K) x (p.map (algebraMap ℚ K))) := by
      rw [Polynomial.hom_eval₂, RingHom.comp_id]
    rw [this, Polynomial.eval₂_id, Polynomial.eval_map, ← Polynomial.aeval_def, hpx, map_zero]

  have hsplit := Polynomial.Splits.eq_prod_roots (IsAlgClosed.splits (p.map (algebraMap ℚ C)))
  rw [(hpmonic.map (algebraMap ℚ C)).leadingCoeff, map_one, one_mul] at hsplit
  have hprod : ((p.map (algebraMap ℚ C)).roots.map fun r => ψ (Polynomial.X - Polynomial.C r)).prod = 0 := by
    have : ((p.map (algebraMap ℚ C)).roots.map fun r => ψ (Polynomial.X - Polynomial.C r)) =
        (((p.map (algebraMap ℚ C)).roots.map fun r => Polynomial.X - Polynomial.C r).map ψ) := by
      rw [Multiset.map_map]; rfl
    rw [this, ← map_multiset_prod, ← hsplit]; exact hψp
  obtain ⟨r, -, hr⟩ : ∃ r ∈ (p.map (algebraMap ℚ C)).roots, ψ (Polynomial.X - Polynomial.C r) = 0 := by
    have h0 := Multiset.prod_eq_zero_iff.1 hprod
    rw [Multiset.mem_map] at h0
    obtain ⟨r, hr, h⟩ := h0
    exact ⟨r, hr, h⟩

  have hxr : x ⊗ₜ[ℚ] (1 : C) = (1 : K) ⊗ₜ[ℚ] r := by
    have : ψ (Polynomial.X - Polynomial.C r) = x ⊗ₜ[ℚ] (1 : C) - (1 : K) ⊗ₜ[ℚ] r := by
      show Polynomial.eval₂ ιC (x ⊗ₜ[ℚ] (1 : C)) (Polynomial.X - Polynomial.C r) = _
      rw [Polynomial.eval₂_sub, Polynomial.eval₂_X, Polynomial.eval₂_C]; rfl
    rw [this] at hr
    exact sub_eq_zero.1 hr

  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective (Algebra.linearMap ℚ C)
    (by rw [LinearMap.ker_eq_bot]; exact (algebraMap ℚ C).injective)
  have hg1 : g 1 = 1 := by
    have := LinearMap.congr_fun hg (1 : ℚ)
    simpa using this
  let Φ : K ⊗[ℚ] C →ₗ[ℚ] K := (TensorProduct.rid ℚ K).toLinearMap ∘ₗ LinearMap.lTensor K g
  have h1 : Φ (x ⊗ₜ[ℚ] (1 : C)) = x := by
    simp [Φ, LinearMap.lTensor_tmul, hg1]
  have h2 : Φ ((1 : K) ⊗ₜ[ℚ] r) = algebraMap ℚ K (g r) := by
    simp [Φ, LinearMap.lTensor_tmul, Algebra.algebraMap_eq_smul_one]
  refine ⟨g r, ?_⟩
  rw [← h2, ← hxr, h1]

end S_IsAlgebraic_mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_IsAlgebraic_mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem IsAlgebraic.mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed
    (K : Type) [Field K] [CharZero K]
    (C : Type) [Field C] [IsAlgClosed C] [CharZero C]
    (h : IsDomain (K ⊗[ℚ] C))
    (x : K) (hx : IsAlgebraic ℚ x) :
    x ∈ Set.range (algebraMap ℚ K) := by p2m_exact_reverting @_root_.P2MW.S_IsAlgebraic_mem_range_algebraMap_rat_of_isDomain_tensorProduct_of_isAlgClosed.solution

end
