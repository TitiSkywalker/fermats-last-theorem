import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Quaternion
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Quaternion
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
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_exists_isNonarchimedean_absoluteValue_extends

set_option Elab.async false
set_option autoImplicit false

open NumberField IsDedekindDomain

attribute [local instance] Valued.toNontriviallyNormedField

namespace UnitsSol

variable (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥L]

theorem isUltrametricDist_adicCompletion (v : IsDedekindDomain.HeightOneSpectrum (𝓞 ↥L)) :
    IsUltrametricDist (v.adicCompletion ↥L) := by
  refine IsUltrametricDist.isUltrametricDist_of_forall_norm_natCast_le_one (fun n => ?_)
  rw [show ((n : ℕ) : v.adicCompletion ↥L) = FinitePlace.embedding v ((n : ℕ) : ↥L) from
      (map_natCast (FinitePlace.embedding v) n).symm]
  rw [show ((n : ℕ) : ↥L) = algebraMap (𝓞 ↥L) ↥L ((n : ℕ) : 𝓞 ↥L) from
      (map_natCast (algebraMap (𝓞 ↥L) ↥L) n).symm]
  exact FinitePlace.norm_le_one (K := ↥L) v ((n : ℕ) : 𝓞 ↥L)

end UnitsSol

set_option maxHeartbeats 4000000 in
set_option synthInstance.maxHeartbeats 800000 in

theorem solution
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥L] (ν : NumberField.FinitePlace ↥L) :
    ∃ μ : AbsoluteValue (AlgebraicClosure ℚ) ℝ, IsNonarchimedean μ ∧
      ∀ a : ↥L, μ (a : AlgebraicClosure ℚ) = ν a := by
  classical
  obtain ⟨v, hv⟩ : ∃ v : IsDedekindDomain.HeightOneSpectrum (𝓞 ↥L), FinitePlace.mk v = ν :=
    ⟨ν.maximalIdeal, FinitePlace.mk_maximalIdeal ν⟩
  haveI hUltra : IsUltrametricDist (v.adicCompletion ↥L) :=
    UnitsSol.isUltrametricDist_adicCompletion L v
  letI : Algebra ↥L (AlgebraicClosure (v.adicCompletion ↥L)) :=
    ((algebraMap (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L))).comp (FinitePlace.embedding v)).toAlgebra
  haveI halg : Algebra.IsAlgebraic ↥L (AlgebraicClosure ℚ) := by
    haveI h0 : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ
    exact Algebra.IsAlgebraic.tower_top (K := ℚ) ↥L
  haveI hnz1 : Module.IsTorsionFree ↥L (AlgebraicClosure ℚ) :=
    (Module.isTorsionFree_iff_algebraMap_injective).mpr
      (algebraMap ↥L (AlgebraicClosure ℚ)).injective
  haveI hnz2 : Module.IsTorsionFree ↥L (AlgebraicClosure (v.adicCompletion ↥L)) :=
    (Module.isTorsionFree_iff_algebraMap_injective).mpr
      (algebraMap ↥L (AlgebraicClosure (v.adicCompletion ↥L))).injective
  letI φ : AlgebraicClosure ℚ →ₐ[↥L] AlgebraicClosure (v.adicCompletion ↥L) := IsAlgClosed.lift
  refine ⟨{ toFun := fun x => spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ x)
            map_mul' := ?_
            nonneg' := ?_
            eq_zero' := ?_
            add_le' := ?_ }, ?_, ?_⟩
  · intro x y
    show spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ (x * y))
        = spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ x)
          * spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ y)
    rw [map_mul φ, map_mul]
  · intro x
    exact apply_nonneg _ _
  · intro x
    show spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ x) = 0 ↔ x = 0
    constructor
    · intro h
      by_contra hx
      have hφx : φ x ≠ 0 := fun h0 =>
        hx ((map_eq_zero_iff φ.toRingHom φ.toRingHom.injective).mp h0)
      have hlt := spectralNorm_zero_lt hφx
        (Algebra.IsAlgebraic.isAlgebraic (R := v.adicCompletion ↥L) (φ x))
      rw [spectralMulAlgNorm_def] at h
      linarith
    · intro h
      rw [h, map_zero φ, map_zero]
  · intro x y
    show spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ (x + y))
        ≤ spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ x)
          + spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ y)
    rw [map_add φ]
    exact map_add_le_add _ _ _
  · intro x y
    show spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ (x + y))
        ≤ max (spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ x))
            (spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ y))
    rw [map_add φ]
    simpa only [spectralMulAlgNorm_def] using
      (isNonarchimedean_spectralNorm (K := v.adicCompletion ↥L) (L := AlgebraicClosure (v.adicCompletion ↥L))) (φ x) (φ y)
  · intro a
    show spectralMulAlgNorm (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (φ (a : AlgebraicClosure ℚ)) = ν a
    have hφa : φ ((a : AlgebraicClosure ℚ)) = algebraMap ↥L (AlgebraicClosure (v.adicCompletion ↥L)) a := φ.commutes a
    have halgM : algebraMap ↥L (AlgebraicClosure (v.adicCompletion ↥L)) a
        = algebraMap (v.adicCompletion ↥L) (AlgebraicClosure (v.adicCompletion ↥L)) (FinitePlace.embedding v a) := rfl
    rw [hφa, halgM, spectralMulAlgNorm_def, spectralNorm_extends, ← hv, FinitePlace.mk_apply]

end S_NumberField_exists_isNonarchimedean_absoluteValue_extends
end P2MW

-- merged from Theorems/Thm_NumberField_exists_isNonarchimedean_absoluteValue_extends.lean
section
set_option autoImplicit false

theorem NumberField.exists_isNonarchimedean_absoluteValue_extends
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥L] (ν : NumberField.FinitePlace ↥L) :
    ∃ μ : AbsoluteValue (AlgebraicClosure ℚ) ℝ, IsNonarchimedean μ ∧
      ∀ a : ↥L, μ (a : AlgebraicClosure ℚ) = ν a := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_isNonarchimedean_absoluteValue_extends.solution

end
