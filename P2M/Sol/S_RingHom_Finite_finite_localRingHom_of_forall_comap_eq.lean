import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_Finite_finite_localRingHom_of_forall_comap_eq

set_option autoImplicit false

theorem solution
    {B C : Type*} [CommRing B] [CommRing C] (φ : B →+* C) (hφ : φ.Finite)
    (𝔮 : Ideal C) [𝔮.IsPrime]
    (huniq : ∀ Q : Ideal C, Q.IsPrime → Q.comap φ = 𝔮.comap φ → Q = 𝔮) :
    (Localization.localRingHom (𝔮.comap φ) 𝔮 φ rfl).Finite := by
  classical
  letI : Algebra B C := φ.toAlgebra
  haveI : Module.Finite B C := hφ

  set 𝔭 : Ideal B := 𝔮.comap φ with h𝔭
  let M' : Submonoid C := 𝔭.primeCompl.map (algebraMap B C)
  let C' := Localization M'
  haveI : IsLocalization (Algebra.algebraMapSubmonoid C 𝔭.primeCompl) C' := Localization.isLocalization

  letI algRC' : Algebra (Localization.AtPrime 𝔭) C' :=
    (IsLocalization.map C' (algebraMap B C) 𝔭.primeCompl.le_comap_map : Localization.AtPrime 𝔭 →+* C').toAlgebra
  haveI : IsScalarTower B (Localization.AtPrime 𝔭) C' := by
    refine IsScalarTower.of_algebraMap_eq' ?_
    show algebraMap B C' = (IsLocalization.map C' (algebraMap B C) 𝔭.primeCompl.le_comap_map).comp (algebraMap B _)
    rw [IsLocalization.map_comp, ← IsScalarTower.algebraMap_eq B C C']
  haveI hfinC' : Module.Finite (Localization.AtPrime 𝔭) C' := Module.Finite.of_isLocalization B C 𝔭.primeCompl
  haveI : Algebra.IsIntegral (Localization.AtPrime 𝔭) C' := Algebra.IsIntegral.of_finite _ _

  have hunit : ∀ n ∈ 𝔮.primeCompl, IsUnit (algebraMap C C' n) := by
    intro n hn
    by_contra hnu
    obtain ⟨𝔫, h𝔫max, hn𝔫⟩ := exists_max_ideal_of_mem_nonunits (mem_nonunits_iff.mpr hnu)

    have h1 : (𝔫.comap (algebraMap (Localization.AtPrime 𝔭) C')) = IsLocalRing.maximalIdeal _ := by
      haveI : (𝔫.comap (algebraMap (Localization.AtPrime 𝔭) C')).IsMaximal :=
        Ideal.isMaximal_comap_of_isIntegral_of_isMaximal 𝔫
      exact IsLocalRing.eq_maximalIdeal inferInstance
    have h2 : (𝔫.comap (algebraMap C C')).comap φ = 𝔭 := by
      have : (𝔫.comap (algebraMap C C')).comap φ = (𝔫.comap (algebraMap (Localization.AtPrime 𝔭) C')).comap
          (algebraMap B (Localization.AtPrime 𝔭)) := by
        rw [Ideal.comap_comap, Ideal.comap_comap, ← IsScalarTower.algebraMap_eq B (Localization.AtPrime 𝔭) C']
        rfl
      rw [this, h1]
      exact IsLocalization.AtPrime.under_maximalIdeal (Localization.AtPrime 𝔭) 𝔭
    haveI : (𝔫.comap (algebraMap C C')).IsPrime := Ideal.IsPrime.comap _
    have h3 := huniq _ this h2
    have : n ∈ 𝔮 := by rw [← h3]; exact hn𝔫
    exact hn this

  haveI : IsLocalization.AtPrime C' 𝔮 :=
    IsLocalization.of_le M' 𝔮.primeCompl (by
      rintro _ ⟨b, hb, rfl⟩
      exact fun h => hb (by exact h)) hunit
  let e : C' ≃ₐ[C] Localization.AtPrime 𝔮 := IsLocalization.algEquiv 𝔮.primeCompl C' (Localization.AtPrime 𝔮)
  haveI : IsLocalization (Algebra.algebraMapSubmonoid C 𝔭.primeCompl) (Localization.AtPrime 𝔮) :=
    IsLocalization.isLocalization_of_algEquiv M' e

  letI algRS : Algebra (Localization.AtPrime 𝔭) (Localization.AtPrime 𝔮) :=
    (Localization.localRingHom 𝔭 𝔮 φ rfl).toAlgebra
  haveI : IsScalarTower B (Localization.AtPrime 𝔭) (Localization.AtPrime 𝔮) := by
    refine IsScalarTower.of_algebraMap_eq (fun b => ?_)
    show algebraMap B (Localization.AtPrime 𝔮) b = Localization.localRingHom 𝔭 𝔮 φ rfl (algebraMap B _ b)
    rw [Localization.localRingHom_to_map, IsScalarTower.algebraMap_apply B C (Localization.AtPrime 𝔮)]
    rfl
  have : Module.Finite (Localization.AtPrime 𝔭) (Localization.AtPrime 𝔮) :=
    Module.Finite.of_isLocalization B C 𝔭.primeCompl
  exact this

end S_RingHom_Finite_finite_localRingHom_of_forall_comap_eq
end P2MW

-- merged from Theorems/Thm_RingHom_Finite_finite_localRingHom_of_forall_comap_eq.lean
section
set_option autoImplicit false
theorem RingHom.Finite.finite_localRingHom_of_forall_comap_eq
    {B C : Type*} [CommRing B] [CommRing C] (φ : B →+* C) (hφ : φ.Finite)
    (𝔮 : Ideal C) [𝔮.IsPrime]
    (huniq : ∀ Q : Ideal C, Q.IsPrime → Q.comap φ = 𝔮.comap φ → Q = 𝔮) :
    (Localization.localRingHom (𝔮.comap φ) 𝔮 φ rfl).Finite := by p2m_exact_reverting @_root_.P2MW.S_RingHom_Finite_finite_localRingHom_of_forall_comap_eq.solution

end
