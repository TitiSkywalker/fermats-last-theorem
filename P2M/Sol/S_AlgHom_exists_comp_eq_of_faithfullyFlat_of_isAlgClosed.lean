import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgHom_exists_comp_eq_of_faithfullyFlat_of_isAlgClosed

set_option autoImplicit false

universe u v w

theorem solution
    (K : Type u) [Field K] [IsAlgClosed K]
    (R : Type v) [CommRing R] [Algebra K R]
    (S : Type w) [CommRing S] [Algebra K S] [Module.Finite K S]
    [Algebra R S] [IsScalarTower K R S] [Module.FaithfullyFlat R S]
    (x : R →ₐ[K] K) :
    ∃ y : S →ₐ[K] K, y.comp (IsScalarTower.toAlgHom K R S) = x := by
  classical

  have hxs : Function.Surjective x := fun c => ⟨algebraMap K R c, x.commutes c⟩
  have hmax : (RingHom.ker x).IsMaximal := RingHom.ker_isMaximal_of_surjective x hxs

  set I : Ideal S := Ideal.map (algebraMap R S) (RingHom.ker x) with hI
  have hI_ne : I ≠ ⊤ := by
    have h := Module.FaithfullyFlat.submodule_ne_top (R := R) (M := S) hmax
    rw [Ideal.smul_top_eq_map] at h
    intro htop
    apply h
    rw [hI] at htop
    rw [htop]
    rfl
  obtain ⟨𝔫, h𝔫max, hI𝔫⟩ := Ideal.exists_le_maximal I hI_ne

  haveI : 𝔫.IsMaximal := h𝔫max
  haveI : Module.Finite K (S ⧸ 𝔫) :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ K 𝔫).toLinearMap (Ideal.Quotient.mkₐ_surjective K 𝔫)
  haveI : Algebra.IsIntegral K (S ⧸ 𝔫) := Algebra.IsIntegral.of_finite K (S ⧸ 𝔫)
  have hbij : Function.Bijective (algebraMap K (S ⧸ 𝔫)) := IsAlgClosed.algebraMap_bijective_of_isIntegral
  let e : K ≃ₐ[K] S ⧸ 𝔫 := AlgEquiv.ofBijective (Algebra.ofId K (S ⧸ 𝔫)) hbij
  refine ⟨(e.symm : S ⧸ 𝔫 →ₐ[K] K).comp (Ideal.Quotient.mkₐ K 𝔫), ?_⟩
  ext r

  have hr : algebraMap R S r - algebraMap K S (x r) ∈ 𝔫 := by
    apply hI𝔫
    have hmem : r - algebraMap K R (x r) ∈ RingHom.ker x := by
      rw [RingHom.mem_ker, map_sub, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self]
    have := Ideal.mem_map_of_mem (algebraMap R S) hmem
    rwa [map_sub, ← IsScalarTower.algebraMap_apply] at this
  have hq : Ideal.Quotient.mkₐ K 𝔫 (algebraMap R S r) = algebraMap K (S ⧸ 𝔫) (x r) := by
    rw [← sub_eq_zero, IsScalarTower.algebraMap_apply K S (S ⧸ 𝔫), Ideal.Quotient.mkₐ_eq_mk,
      ← Ideal.Quotient.algebraMap_eq, ← map_sub, Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq_zero_iff_mem]
    exact hr
  rw [AlgHom.comp_apply, AlgHom.comp_apply, IsScalarTower.coe_toAlgHom', hq]
  show e.symm (algebraMap K (S ⧸ 𝔫) (x r)) = x r
  have : algebraMap K (S ⧸ 𝔫) (x r) = e (x r) := rfl
  rw [this, AlgEquiv.symm_apply_apply]

end S_AlgHom_exists_comp_eq_of_faithfullyFlat_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgHom_exists_comp_eq_of_faithfullyFlat_of_isAlgClosed.lean
section
universe u v w

theorem AlgHom.exists_comp_eq_of_faithfullyFlat_of_isAlgClosed
    (K : Type u) [Field K] [IsAlgClosed K]
    (R : Type v) [CommRing R] [Algebra K R]
    (S : Type w) [CommRing S] [Algebra K S] [Module.Finite K S]
    [Algebra R S] [IsScalarTower K R S] [Module.FaithfullyFlat R S]
    (x : R →ₐ[K] K) :
    ∃ y : S →ₐ[K] K, y.comp (IsScalarTower.toAlgHom K R S) = x := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_exists_comp_eq_of_faithfullyFlat_of_isAlgClosed.solution

end
