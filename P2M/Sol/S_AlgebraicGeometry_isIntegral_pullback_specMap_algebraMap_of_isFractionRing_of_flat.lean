import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIntegral_pullback_specMap_algebraMap_of_isFractionRing_of_flat

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

namespace GenFibreInt

theorem isDomain_tensor_of_injective {R : Type u} [CommRing R] [IsDomain R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    (S : Type u) [Field S] [Algebra R S] (hinj : Function.Injective (algebraMap R S)) :
    IsDomain (S ⊗[R] K) := by
  haveI : IsLocalization (Algebra.algebraMapSubmonoid S (nonZeroDivisors R)) (S ⊗[R] K) :=
    IsLocalization.tensor (R := R) (S := S) K (nonZeroDivisors R)
  refine IsLocalization.isDomain_of_le_nonZeroDivisors (S ⊗[R] K)
    (M := Algebra.algebraMapSubmonoid S (nonZeroDivisors R)) ?_
  intro x hx
  obtain ⟨r, hr, rfl⟩ := Submonoid.mem_map.mp hx
  refine mem_nonZeroDivisors_of_ne_zero ?_
  intro h
  apply nonZeroDivisors.ne_zero hr
  apply hinj
  rw [map_zero]
  exact h

end GenFibreInt

open GenFibreInt

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsIntegral X] [Flat f] :
    IsIntegral (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) := by
  classical

  have hfξ : (⊥ : PrimeSpectrum R) = f (genericPoint X) := by
    obtain ⟨x', -, hfx'⟩ := Flat.generalizingMap f
      (show (⊥ : PrimeSpectrum R) ⤳ f (genericPoint X) from
        (PrimeSpectrum.le_iff_specializes _ _).mp bot_le)
    have h2 : f (genericPoint X) ⤳ f x' := (genericPoint_specializes x').map f.continuous
    rw [hfx'] at h2
    exact (le_bot_iff.mp ((PrimeSpectrum.le_iff_specializes _ _).mpr h2)).symm

  set σ : Spec (X.residueField (genericPoint X)) ⟶ X := X.fromSpecResidueField (genericPoint X)
    with hσ
  let S : Type u := X.residueField (genericPoint X)
  let φ : CommRingCat.of R ⟶ X.residueField (genericPoint X) := Spec.preimage (σ ≫ f)
  letI : Algebra R S := φ.hom.toAlgebra
  have hφ' : CommRingCat.ofHom (algebraMap R S) = φ := rfl
  have hφ : Spec.map (CommRingCat.ofHom (algebraMap R S)) = σ ≫ f := by
    rw [hφ']
    exact Spec.map_preimage _
  have hinj : Function.Injective (algebraMap R S) := by
    rw [RingHom.injective_iff_ker_eq_bot, RingHom.ker_eq_comap_bot]
    have hpt : (σ ≫ f) default = f (genericPoint X) := by
      rw [Scheme.Hom.comp_apply, hσ, Scheme.fromSpecResidueField_apply]
    rw [← hφ, ← hfξ, Spec.map_apply] at hpt
    have := congrArg PrimeSpectrum.asIdeal hpt
    have hb : (default : ↥(Spec (X.residueField (genericPoint X)))).asIdeal = ⊥ :=
      Ideal.eq_bot_of_prime _
    rw [PrimeSpectrum.comap_asIdeal, PrimeSpectrum.asIdeal_bot, CommRingCat.hom_ofHom, hb] at this
    exact this

  haveI : QuasiCompact σ := ⟨fun U _ _ => (Set.toFinite _).isCompact⟩
  haveI : IsDominant σ := ⟨by
    rw [denseRange_iff_closure_range, hσ, Scheme.range_fromSpecResidueField]
    exact genericPoint_closure X⟩
  haveI : IsSchemeTheoreticallyDominant σ := .of_isDominant σ

  haveI : Flat (Spec.map (CommRingCat.ofHom (algebraMap R K))) := by
    rw [Flat.SpecMap_iff, CommRingCat.hom_ofHom, RingHom.flat_algebraMap_iff]
    exact IsLocalization.flat K (nonZeroDivisors R)

  haveI : IsDomain (S ⊗[R] K) := isDomain_tensor_of_injective K S hinj
  let g := pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))
  let q := pullback.snd σ g
  have e : pullback σ g ≅ Spec (.of (S ⊗[R] K)) :=
    pullbackRightPullbackFstIso f (Spec.map (CommRingCat.ofHom (algebraMap R K))) σ ≪≫
      pullback.congrHom hφ.symm rfl ≪≫ pullbackSpecIso R S K
  haveI : IsIntegral (pullback σ g) := IsIntegral.of_isIso e.inv
  haveI : IsSchemeTheoreticallyDominant q := inferInstance
  haveI : QuasiCompact q := inferInstance
  haveI : IsReduced (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) :=
    IsSchemeTheoreticallyDominant.isReduced q
  haveI : IrreducibleSpace ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) := by
    have hd : DenseRange q := q.denseRange
    have h1 : IsIrreducible (Set.range (fun x => q x)) := by
      rw [← Set.image_univ]
      exact (IrreducibleSpace.isIrreducible_univ _).image _ q.continuous.continuousOn
    have h2 := h1.closure
    rw [hd.closure_range] at h2
    exact (irreducibleSpace_def _).mpr h2
  exact isIntegral_of_irreducibleSpace_of_isReduced _

end S_AlgebraicGeometry_isIntegral_pullback_specMap_algebraMap_of_isFractionRing_of_flat
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_pullback_specMap_algebraMap_of_isFractionRing_of_flat.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isIntegral_pullback_specMap_algebraMap_of_isFractionRing_of_flat
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsIntegral X] [Flat f] :
    IsIntegral (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_pullback_specMap_algebraMap_of_isFractionRing_of_flat.solution

end
