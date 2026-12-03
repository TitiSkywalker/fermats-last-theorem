import Mathlib.MeasureTheory.Group.FundamentalDomain
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import P2M.Util
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_NumberField_setIntegral_ideleClassChar_mul_eq_zero_of_isFundamentalDomain_of_forall_mul_eq_of_apply_ne_one

set_option autoImplicit false

open MeasureTheory NumberField

theorem solution
    (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ]
    (νZK : Measure (AdeleRing (𝓞 K) K)ˣ) [νZK.IsHaarMeasure] (ΩK : Set (AdeleRing (𝓞 K) K)ˣ)
    (hΩK : IsFundamentalDomain
      (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range ΩK νZK)
    (ξK : (⊤ : Subgroup (AdeleRing (𝓞 K) K)ˣ) →* ℂˣ)
    (hξKt : ∀ z : (AdeleRing (𝓞 K) K)ˣ,
      z ∈ (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range →
        ξK ⟨z, Subgroup.mem_top z⟩ = 1)
    (t : (AdeleRing (𝓞 K) K)ˣ) (ht : ξK ⟨t, Subgroup.mem_top t⟩ ≠ 1)
    (F : (AdeleRing (𝓞 K) K)ˣ → ℂ)
    (hFK : ∀ γ : (AdeleRing (𝓞 K) K)ˣ,
      γ ∈ (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range →
        ∀ z : (AdeleRing (𝓞 K) K)ˣ, F (γ * z) = F z)
    (hFt : ∀ z : (AdeleRing (𝓞 K) K)ˣ, F (z * t) = F z) :
    ∫ z in ΩK, ((ξK ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ) * F z ∂νZK = 0 := by
  classical
  set Γ := (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range with hΓ

  set f : (AdeleRing (𝓞 K) K)ˣ → ℂ := fun z => ((ξK ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ) * F z with hf
  have hfΓ : ∀ (γ : Γ) (z : (AdeleRing (𝓞 K) K)ˣ), f (γ • z) = f z := by
    intro γ z
    show f ((γ : (AdeleRing (𝓞 K) K)ˣ) * z) = f z
    simp only [f]
    have hmul : (⟨(γ : (AdeleRing (𝓞 K) K)ˣ) * z, Subgroup.mem_top _⟩ : (⊤ : Subgroup (AdeleRing (𝓞 K) K)ˣ)) =
        ⟨(γ : (AdeleRing (𝓞 K) K)ˣ), Subgroup.mem_top _⟩ * ⟨z, Subgroup.mem_top z⟩ := rfl
    rw [hmul, map_mul, hξKt _ γ.2, one_mul, hFK _ γ.2]

  haveI : Countable K := by
    let b := Module.finBasis ℚ K
    exact Function.Surjective.countable b.equivFun.symm.surjective
  haveI : Countable Kˣ := Function.Injective.countable (Units.val_injective (α := K))
  haveI : Countable Γ := Function.Surjective.countable (MonoidHom.rangeRestrict_surjective _)
  haveI : MeasurableConstSMul Γ (AdeleRing (𝓞 K) K)ˣ :=
    ⟨fun γ => (continuous_mul_left (γ : (AdeleRing (𝓞 K) K)ˣ)).measurable⟩
  haveI : SMulInvariantMeasure Γ (AdeleRing (𝓞 K) K)ˣ νZK :=
    ⟨fun γ s hs => (measurePreserving_mul_left νZK (γ : (AdeleRing (𝓞 K) K)ˣ)).measure_preimage
      hs.nullMeasurableSet⟩

  have hΩ' : IsFundamentalDomain Γ ((fun z : (AdeleRing (𝓞 K) K)ˣ => t * z) ⁻¹' ΩK) νZK :=
    hΩK.preimage_of_equiv (measurePreserving_mul_left νZK t).quasiMeasurePreserving
      Function.bijective_id (fun γ z => by
        show t * ((γ : (AdeleRing (𝓞 K) K)ˣ) * z) = (γ : (AdeleRing (𝓞 K) K)ˣ) * (t * z)
        rw [mul_left_comm])
  have h1 : ∫ z in ΩK, f z ∂νZK = ∫ z in (fun z : (AdeleRing (𝓞 K) K)ˣ => t * z) ⁻¹' ΩK, f z ∂νZK :=
    hΩK.setIntegral_eq hΩ' hfΓ

  have h2 : ∫ z in (fun z : (AdeleRing (𝓞 K) K)ˣ => t * z) ⁻¹' ΩK, f z ∂νZK =
      ∫ y in ΩK, f (t⁻¹ * y) ∂νZK := by
    have := (measurePreserving_mul_left νZK t).setIntegral_preimage_emb
      (MeasurableEquiv.mulLeft t).measurableEmbedding (fun y => f (t⁻¹ * y)) ΩK
    simpa only [inv_mul_cancel_left] using this

  have h3 : ∀ y : (AdeleRing (𝓞 K) K)ˣ, f (t⁻¹ * y) = ((ξK ⟨t, Subgroup.mem_top t⟩ : ℂˣ) : ℂ)⁻¹ * f y := by
    intro y
    simp only [f]
    have hmul : (⟨t⁻¹ * y, Subgroup.mem_top _⟩ : (⊤ : Subgroup (AdeleRing (𝓞 K) K)ˣ)) =
        ⟨t, Subgroup.mem_top t⟩⁻¹ * ⟨y, Subgroup.mem_top y⟩ := rfl
    have hF : F (t⁻¹ * y) = F y := by
      have := hFt (t⁻¹ * y)
      rw [mul_comm t⁻¹ y, mul_assoc, inv_mul_cancel, mul_one] at this
      rw [mul_comm t⁻¹ y]
      exact this.symm
    rw [hmul, map_mul, map_inv, Units.val_mul, Units.val_inv_eq_inv_val, hF, mul_assoc]

  have h4 : ∫ y in ΩK, f (t⁻¹ * y) ∂νZK =
      ((ξK ⟨t, Subgroup.mem_top t⟩ : ℂˣ) : ℂ)⁻¹ * ∫ y in ΩK, f y ∂νZK := by
    simp_rw [h3]
    exact integral_const_mul _ _
  have hI : ∫ z in ΩK, f z ∂νZK = ((ξK ⟨t, Subgroup.mem_top t⟩ : ℂˣ) : ℂ)⁻¹ * ∫ z in ΩK, f z ∂νZK := by
    rw [← h4, ← h2, ← h1]
  have hc1 : ((ξK ⟨t, Subgroup.mem_top t⟩ : ℂˣ) : ℂ)⁻¹ ≠ 1 := by
    intro h
    apply ht
    apply Units.ext
    have := inv_eq_one.mp h
    simpa using this
  have hfin : (1 - ((ξK ⟨t, Subgroup.mem_top t⟩ : ℂˣ) : ℂ)⁻¹) * ∫ z in ΩK, f z ∂νZK = 0 := by
    rw [sub_mul, one_mul, ← hI, sub_self]
  rcases mul_eq_zero.mp hfin with h | h
  · exact absurd (sub_eq_zero.mp h).symm hc1
  · simpa only [f] using h

end S_NumberField_setIntegral_ideleClassChar_mul_eq_zero_of_isFundamentalDomain_of_forall_mul_eq_of_apply_ne_one
end P2MW

-- merged from Theorems/Thm_NumberField_setIntegral_ideleClassChar_mul_eq_zero_of_isFundamentalDomain_of_forall_mul_eq_of_apply_ne_one.lean
section
set_option autoImplicit false

open MeasureTheory NumberField

theorem NumberField.setIntegral_ideleClassChar_mul_eq_zero_of_isFundamentalDomain_of_forall_mul_eq_of_apply_ne_one
    (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ]
    (νZK : Measure (AdeleRing (𝓞 K) K)ˣ) [νZK.IsHaarMeasure] (ΩK : Set (AdeleRing (𝓞 K) K)ˣ)
    (hΩK : IsFundamentalDomain
      (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range ΩK νZK)
    (ξK : (⊤ : Subgroup (AdeleRing (𝓞 K) K)ˣ) →* ℂˣ)
    (hξKt : ∀ z : (AdeleRing (𝓞 K) K)ˣ,
      z ∈ (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range →
        ξK ⟨z, Subgroup.mem_top z⟩ = 1)
    (t : (AdeleRing (𝓞 K) K)ˣ) (ht : ξK ⟨t, Subgroup.mem_top t⟩ ≠ 1)
    (F : (AdeleRing (𝓞 K) K)ˣ → ℂ)
    (hFK : ∀ γ : (AdeleRing (𝓞 K) K)ˣ,
      γ ∈ (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).range →
        ∀ z : (AdeleRing (𝓞 K) K)ˣ, F (γ * z) = F z)
    (hFt : ∀ z : (AdeleRing (𝓞 K) K)ˣ, F (z * t) = F z) :
    ∫ z in ΩK, ((ξK ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ) * F z ∂νZK = 0 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_setIntegral_ideleClassChar_mul_eq_zero_of_isFundamentalDomain_of_forall_mul_eq_of_apply_ne_one.solution

end
