import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.ModelTheory.Substructures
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_free_and_forall_sub_mem_maximalIdeal_and_isLocalRing_tensorProduct

set_option autoImplicit false

open scoped TensorProduct

universe u

namespace LocalTensorW1b

theorem isLocalHom_algebraMap (R R' : Type*) [CommRing R] [IsLocalRing R] [CommRing R'] [IsLocalRing R'] [Algebra R R']
    [Module.Finite R R'] : IsLocalHom (algebraMap R R') := by
  refine ⟨fun a ha => ?_⟩
  by_contra h
  have hmax : ((IsLocalRing.maximalIdeal R').comap (algebraMap R R')).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal _
  have heq : (IsLocalRing.maximalIdeal R').comap (algebraMap R R') = IsLocalRing.maximalIdeal R :=
    IsLocalRing.eq_maximalIdeal hmax
  have ha' : a ∈ (IsLocalRing.maximalIdeal R').comap (algebraMap R R') := by
    rw [heq]; exact (IsLocalRing.mem_maximalIdeal _).mpr h
  exact (IsLocalRing.mem_maximalIdeal _).mp (Ideal.mem_comap.mp ha') ha

theorem exists_algHom_ker_eq (R : Type u) [CommRing R] [IsLocalRing R] [IsAlgClosed (IsLocalRing.ResidueField R)]
    (S : Type u) [CommRing S] [Algebra R S] [Module.Finite R S] (M : Ideal S) [M.IsMaximal] :
    ∃ χ : S →ₐ[R] IsLocalRing.ResidueField R, RingHom.ker χ = M := by
  letI : Field (S ⧸ M) := Ideal.Quotient.field M

  have hcomap : M.comap (algebraMap R S) = IsLocalRing.maximalIdeal R :=
    IsLocalRing.eq_maximalIdeal (Ideal.isMaximal_comap_of_isIntegral_of_isMaximal _)
  have hker : ∀ a ∈ IsLocalRing.maximalIdeal R, ((Ideal.Quotient.mk M).comp (algebraMap R S)) a = 0 := by
    intro a ha
    rw [← hcomap] at ha
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_comap.mp ha)
  let ψ : IsLocalRing.ResidueField R →+* S ⧸ M :=
    Ideal.Quotient.lift (IsLocalRing.maximalIdeal R) ((Ideal.Quotient.mk M).comp (algebraMap R S)) hker
  letI : Algebra (IsLocalRing.ResidueField R) (S ⧸ M) := ψ.toAlgebra
  haveI : IsScalarTower R (IsLocalRing.ResidueField R) (S ⧸ M) :=
    IsScalarTower.of_algebraMap_eq fun r => rfl
  haveI : Module.Finite (IsLocalRing.ResidueField R) (S ⧸ M) :=
    Module.Finite.of_restrictScalars_finite R _ _
  have hbij : Function.Bijective (algebraMap (IsLocalRing.ResidueField R) (S ⧸ M)) :=
    IsAlgClosed.algebraMap_bijective_of_isIntegral
  let e : IsLocalRing.ResidueField R ≃ₐ[IsLocalRing.ResidueField R] S ⧸ M :=
    AlgEquiv.ofBijective (Algebra.ofId _ _) hbij
  refine ⟨(e.symm.toAlgHom.restrictScalars R).comp (Ideal.Quotient.mkₐ R M), ?_⟩
  ext s
  rw [RingHom.mem_ker]
  change e.symm (Ideal.Quotient.mk M s) = 0 ↔ s ∈ M
  rw [EmbeddingLike.map_eq_zero_iff, Ideal.Quotient.eq_zero_iff_mem]

theorem isLocalRing_of_subsingleton_algHom (R : Type u) [CommRing R] [IsLocalRing R] [IsAlgClosed (IsLocalRing.ResidueField R)]
    (S : Type u) [CommRing S] [Algebra R S] [Module.Finite R S] [Nontrivial S]
    [Subsingleton (S →ₐ[R] IsLocalRing.ResidueField R)] : IsLocalRing S := by
  obtain ⟨M₀, hM₀⟩ := Ideal.exists_maximal S
  refine IsLocalRing.of_unique_max_ideal ⟨M₀, hM₀, fun M hM => ?_⟩
  obtain ⟨χ, hχ⟩ := exists_algHom_ker_eq R S M
  obtain ⟨χ₀, hχ₀⟩ := exists_algHom_ker_eq R S M₀
  rw [← hχ, ← hχ₀, Subsingleton.elim χ χ₀]

end LocalTensorW1b

open LocalTensorW1b in

theorem solution
    (R : Type u) [CommRing R] [IsLocalRing R] [IsAlgClosed (IsLocalRing.ResidueField R)]
    (R' : Type u) [CommRing R'] [Algebra R R'] [IsLocalRing R'] [Module.Finite R R'] [Module.Flat R R'] :
    Module.Free R R' ∧ (∀ x : R', ∃ r : R, x - algebraMap R R' r ∈ IsLocalRing.maximalIdeal R') ∧
      IsLocalRing (R' ⊗[R] R') ∧ IsLocalRing ((R' ⊗[R] R') ⊗[R] R') := by
  haveI : IsLocalHom (algebraMap R R') := isLocalHom_algebraMap R R'

  have hbij : Function.Bijective (algebraMap (IsLocalRing.ResidueField R) (IsLocalRing.ResidueField R')) :=
    IsAlgClosed.algebraMap_bijective_of_isIntegral
  have hres : ∀ x : R', ∃ r : R, x - algebraMap R R' r ∈ IsLocalRing.maximalIdeal R' := by
    intro x
    obtain ⟨c, hc⟩ := hbij.2 (IsLocalRing.residue R' x)
    obtain ⟨r, rfl⟩ := IsLocalRing.residue_surjective c
    refine ⟨r, ?_⟩
    rw [← IsLocalRing.residue_eq_zero_iff, map_sub, ← hc, sub_eq_zero]
    exact (IsLocalRing.ResidueField.map_residue (algebraMap R R') r).symm

  haveI h1 : Subsingleton (R' →ₐ[R] IsLocalRing.ResidueField R) := by
    refine ⟨fun χ₁ χ₂ => AlgHom.ext fun x => ?_⟩
    obtain ⟨r, hr⟩ := hres x
    have hk : ∀ χ : R' →ₐ[R] IsLocalRing.ResidueField R, ∀ y ∈ IsLocalRing.maximalIdeal R', χ y = 0 := by
      intro χ y hy

      have hprime : (RingHom.ker χ.toRingHom).IsPrime := RingHom.ker_isPrime _
      have hle : IsLocalRing.maximalIdeal R ≤ (RingHom.ker χ.toRingHom).comap (algebraMap R R') := by
        intro a ha
        rw [Ideal.mem_comap, RingHom.mem_ker]
        change χ (algebraMap R R' a) = 0
        rw [AlgHom.commutes, IsLocalRing.ResidueField.algebraMap_eq, IsLocalRing.residue_eq_zero_iff]
        exact ha
      have hcm : ((RingHom.ker χ.toRingHom).comap (algebraMap R R')).IsMaximal := by
        have hne : (RingHom.ker χ.toRingHom).comap (algebraMap R R') ≠ ⊤ := Ideal.IsPrime.ne_top (hprime.comap _)
        rw [← (IsLocalRing.maximalIdeal.isMaximal R).eq_of_le hne hle]
        exact IsLocalRing.maximalIdeal.isMaximal R
      have hmax : (RingHom.ker χ.toRingHom).IsMaximal := Ideal.isMaximal_of_isIntegral_of_isMaximal_comap _ hcm
      have heq : RingHom.ker χ.toRingHom = IsLocalRing.maximalIdeal R' := IsLocalRing.eq_maximalIdeal hmax
      have : y ∈ RingHom.ker χ.toRingHom := by rw [heq]; exact hy
      exact this
    have e1 : χ₁ x = algebraMap R _ r := by
      rw [← sub_add_cancel x (algebraMap R R' r), map_add, hk χ₁ _ hr, zero_add, AlgHom.commutes]
    have e2 : χ₂ x = algebraMap R _ r := by
      rw [← sub_add_cancel x (algebraMap R R' r), map_add, hk χ₂ _ hr, zero_add, AlgHom.commutes]
    rw [e1, e2]
  haveI h2 : Subsingleton (R' ⊗[R] R' →ₐ[R] IsLocalRing.ResidueField R) :=
    ⟨fun χ₁ χ₂ => Algebra.TensorProduct.ext (Subsingleton.elim _ _) (Subsingleton.elim _ _)⟩
  haveI h3 : Subsingleton ((R' ⊗[R] R') ⊗[R] R' →ₐ[R] IsLocalRing.ResidueField R) :=
    ⟨fun χ₁ χ₂ => Algebra.TensorProduct.ext (Subsingleton.elim _ _) (Subsingleton.elim _ _)⟩

  obtain ⟨χ, -⟩ := exists_algHom_ker_eq R R' (IsLocalRing.maximalIdeal R')
  let χ₂ : R' ⊗[R] R' →ₐ[R] IsLocalRing.ResidueField R := Algebra.TensorProduct.productMap χ χ
  let χ₃ : (R' ⊗[R] R') ⊗[R] R' →ₐ[R] IsLocalRing.ResidueField R := Algebra.TensorProduct.productMap χ₂ χ
  haveI : Nontrivial (R' ⊗[R] R') := χ₂.toRingHom.domain_nontrivial
  haveI : Nontrivial ((R' ⊗[R] R') ⊗[R] R') := χ₃.toRingHom.domain_nontrivial
  have hl2 : IsLocalRing (R' ⊗[R] R') := isLocalRing_of_subsingleton_algHom R (R' ⊗[R] R')
  have hl3 : IsLocalRing ((R' ⊗[R] R') ⊗[R] R') := isLocalRing_of_subsingleton_algHom R ((R' ⊗[R] R') ⊗[R] R')
  exact ⟨Module.free_of_flat_of_isLocalRing, hres, hl2, hl3⟩

end S_IsLocalRing_free_and_forall_sub_mem_maximalIdeal_and_isLocalRing_tensorProduct
end P2MW

-- merged from Theorems/Thm_IsLocalRing_free_and_forall_sub_mem_maximalIdeal_and_isLocalRing_tensorProduct.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u

theorem IsLocalRing.free_and_forall_sub_mem_maximalIdeal_and_isLocalRing_tensorProduct
    (R : Type u) [CommRing R] [IsLocalRing R] [IsAlgClosed (IsLocalRing.ResidueField R)]
    (R' : Type u) [CommRing R'] [Algebra R R'] [IsLocalRing R'] [Module.Finite R R'] [Module.Flat R R'] :
    Module.Free R R' ∧ (∀ x : R', ∃ r : R, x - algebraMap R R' r ∈ IsLocalRing.maximalIdeal R') ∧
      IsLocalRing (R' ⊗[R] R') ∧ IsLocalRing ((R' ⊗[R] R') ⊗[R] R') := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_free_and_forall_sub_mem_maximalIdeal_and_isLocalRing_tensorProduct.solution

end
