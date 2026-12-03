import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.StructureSheaf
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Algebra.Category.ModuleCat.Stalk
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.LocalPredicate
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_algebra_away_mul_finite_free_faithfullyFlat_finitePresentation_of_isLocalization_powers

set_option autoImplicit false

open scoped TensorProduct

namespace FL26

theorem transport
    {Sg A C C' : Type} [CommRing Sg] [CommRing A] [CommRing C] [CommRing C']
    (r' : Sg) [Algebra Sg A] [IsLocalization.Away r' A]
    [Algebra Sg C] [Algebra C C'] [Algebra Sg C'] [IsScalarTower Sg C C']
    [Algebra A C'] [IsScalarTower Sg A C']
    [IsLocalization (Algebra.algebraMapSubmonoid C (Submonoid.powers r')) C']
    [Module.Finite Sg C] [Module.Free Sg C] [Module.FaithfullyFlat Sg C] [Algebra.FinitePresentation Sg C] :
    Module.Finite A C' ∧ Module.Free A C' ∧ Module.FaithfullyFlat A C' ∧ Algebra.FinitePresentation A C' := by
  have hpo : Algebra.IsPushout Sg C A C' :=
    (Algebra.isLocalization_iff_isPushout (Submonoid.powers r') A).mp inferInstance
  haveI : Algebra.IsPushout Sg A C C' := hpo.symm
  have e : A ⊗[Sg] C ≃ₐ[A] C' := Algebra.IsPushout.equiv Sg A C C'
  exact ⟨Module.Finite.equiv e.toLinearEquiv, Module.Free.of_equiv e.toLinearEquiv,
    Module.FaithfullyFlat.of_linearEquiv A (A ⊗[Sg] C) e.symm.toLinearEquiv, Algebra.FinitePresentation.equiv e⟩

end FL26

theorem solution
    {S : Type} [CommRing S] (g r : S)
    (C : Type) [CommRing C] [Algebra S C] [Algebra (Localization.Away g) C] [IsScalarTower S (Localization.Away g) C]
    (hfin : Module.Finite (Localization.Away g) C) (hfree : Module.Free (Localization.Away g) C)
    (hff : Module.FaithfullyFlat (Localization.Away g) C) (hfp : Algebra.FinitePresentation (Localization.Away g) C)
    (C' : Type) [CommRing C'] [Algebra S C'] [Algebra C C'] [IsScalarTower S C C']
    [IsLocalization (Algebra.algebraMapSubmonoid C (Submonoid.powers r)) C'] :
    ∃ (_ : Algebra (Localization.Away (g * r)) C') (_ : IsScalarTower S (Localization.Away (g * r)) C'),
      Module.Finite (Localization.Away (g * r)) C' ∧ Module.Free (Localization.Away (g * r)) C' ∧
      Module.FaithfullyFlat (Localization.Away (g * r)) C' ∧ Algebra.FinitePresentation (Localization.Away (g * r)) C' := by
  classical
  haveI := hfin
  haveI := hfree
  haveI := hff
  haveI := hfp

  obtain ⟨e₀⟩ : Nonempty (Localization.Away (algebraMap S (Localization.Away g) r) ≃ₐ[S] Localization.Away (g * r)) :=
    ⟨IsLocalization.algEquiv (Submonoid.powers (g * r)) _ _⟩
  letI algSgA : Algebra (Localization.Away g) (Localization.Away (g * r)) :=
    (e₀.toRingEquiv.toRingHom.comp
      (algebraMap (Localization.Away g) (Localization.Away (algebraMap S (Localization.Away g) r)))).toAlgebra
  haveI : IsScalarTower S (Localization.Away g) (Localization.Away (g * r)) :=
    IsScalarTower.of_algebraMap_eq (R := S) (S := Localization.Away g) (A := Localization.Away (g * r)) (fun s => by
      show algebraMap S (Localization.Away (g * r)) s =
        e₀ (algebraMap (Localization.Away g) (Localization.Away (algebraMap S (Localization.Away g) r))
          (algebraMap S (Localization.Away g) s))
      rw [← IsScalarTower.algebraMap_apply S (Localization.Away g)
        (Localization.Away (algebraMap S (Localization.Away g) r)) s, AlgEquiv.commutes])
  have e₁ : Localization.Away (algebraMap S (Localization.Away g) r) ≃ₐ[Localization.Away g] Localization.Away (g * r) :=
    AlgEquiv.ofRingEquiv (f := e₀.toRingEquiv) (fun _ => rfl)
  haveI locA : IsLocalization.Away (algebraMap S (Localization.Away g) r) (Localization.Away (g * r)) :=
    IsLocalization.isLocalization_of_algEquiv (Submonoid.powers (algebraMap S (Localization.Away g) r)) e₁

  letI algSgC' : Algebra (Localization.Away g) C' :=
    ((algebraMap C C').comp (algebraMap (Localization.Away g) C)).toAlgebra
  haveI : IsScalarTower (Localization.Away g) C C' :=
    IsScalarTower.of_algebraMap_eq (R := Localization.Away g) (S := C) (A := C') (fun _ => rfl)
  haveI : IsScalarTower S (Localization.Away g) C' :=
    IsScalarTower.of_algebraMap_eq (R := S) (S := Localization.Away g) (A := C') (fun s => by
      show algebraMap S C' s = algebraMap C C' (algebraMap (Localization.Away g) C (algebraMap S (Localization.Away g) s))
      rw [← IsScalarTower.algebraMap_apply S (Localization.Away g) C s, ← IsScalarTower.algebraMap_apply S C C' s])
  haveI locC' : IsLocalization (Algebra.algebraMapSubmonoid C (Submonoid.powers (algebraMap S (Localization.Away g) r))) C' := by
    have hsub : Algebra.algebraMapSubmonoid C (Submonoid.powers (algebraMap S (Localization.Away g) r)) =
        Algebra.algebraMapSubmonoid C (Submonoid.powers r) := by
      rw [Algebra.algebraMapSubmonoid_powers, Algebra.algebraMapSubmonoid_powers,
        ← IsScalarTower.algebraMap_apply S (Localization.Away g) C r]
    rw [hsub]
    infer_instance
  have hu : IsUnit (algebraMap S C' (g * r)) := by
    rw [map_mul]
    refine IsUnit.mul ?_ ?_
    · rw [IsScalarTower.algebraMap_apply S (Localization.Away g) C' g]
      exact (IsLocalization.Away.algebraMap_isUnit (S := Localization.Away g) g).map _
    · rw [IsScalarTower.algebraMap_apply S C C' r]
      exact IsLocalization.map_units C'
        (⟨algebraMap S C r, Algebra.mem_algebraMapSubmonoid_of_mem (⟨r, Submonoid.mem_powers r⟩ : Submonoid.powers r)⟩ :
          Algebra.algebraMapSubmonoid C (Submonoid.powers r))
  letI algAC' : Algebra (Localization.Away (g * r)) C' := (IsLocalization.Away.lift (g * r) hu).toAlgebra
  haveI tSAC' : IsScalarTower S (Localization.Away (g * r)) C' :=
    IsScalarTower.of_algebraMap_eq (R := S) (S := Localization.Away (g * r)) (A := C')
      (fun s => (IsLocalization.Away.lift_eq (g * r) hu s).symm)
  haveI : IsScalarTower (Localization.Away g) (Localization.Away (g * r)) C' := by
    refine IsScalarTower.of_algebraMap_eq' ?_
    apply IsLocalization.ringHom_ext (Submonoid.powers g)
    ext s
    show algebraMap (Localization.Away g) C' (algebraMap S (Localization.Away g) s) =
      algebraMap (Localization.Away (g * r)) C'
        (algebraMap (Localization.Away g) (Localization.Away (g * r)) (algebraMap S (Localization.Away g) s))
    rw [← IsScalarTower.algebraMap_apply S (Localization.Away g) C' s,
      ← IsScalarTower.algebraMap_apply S (Localization.Away g) (Localization.Away (g * r)) s,
      ← IsScalarTower.algebraMap_apply S (Localization.Away (g * r)) C' s]
  obtain ⟨h1, h2, h3, h4⟩ := FL26.transport (Sg := Localization.Away g) (A := Localization.Away (g * r)) (C := C) (C' := C')
    (algebraMap S (Localization.Away g) r)
  exact ⟨algAC', tSAC', h1, h2, h3, h4⟩

end S_Algebra_exists_algebra_away_mul_finite_free_faithfullyFlat_finitePresentation_of_isLocalization_powers
end P2MW

-- merged from Theorems/Thm_Algebra_exists_algebra_away_mul_finite_free_faithfullyFlat_finitePresentation_of_isLocalization_powers.lean
section
set_option autoImplicit false

theorem Algebra.exists_algebra_away_mul_finite_free_faithfullyFlat_finitePresentation_of_isLocalization_powers
    {S : Type} [CommRing S] (g r : S)
    (C : Type) [CommRing C] [Algebra S C] [Algebra (Localization.Away g) C] [IsScalarTower S (Localization.Away g) C]
    (hfin : Module.Finite (Localization.Away g) C) (hfree : Module.Free (Localization.Away g) C)
    (hff : Module.FaithfullyFlat (Localization.Away g) C) (hfp : Algebra.FinitePresentation (Localization.Away g) C)
    (C' : Type) [CommRing C'] [Algebra S C'] [Algebra C C'] [IsScalarTower S C C']
    [IsLocalization (Algebra.algebraMapSubmonoid C (Submonoid.powers r)) C'] :
    ∃ (_ : Algebra (Localization.Away (g * r)) C') (_ : IsScalarTower S (Localization.Away (g * r)) C'),
      Module.Finite (Localization.Away (g * r)) C' ∧ Module.Free (Localization.Away (g * r)) C' ∧
      Module.FaithfullyFlat (Localization.Away (g * r)) C' ∧ Algebra.FinitePresentation (Localization.Away (g * r)) C' := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_algebra_away_mul_finite_free_faithfullyFlat_finitePresentation_of_isLocalization_powers.solution

end
