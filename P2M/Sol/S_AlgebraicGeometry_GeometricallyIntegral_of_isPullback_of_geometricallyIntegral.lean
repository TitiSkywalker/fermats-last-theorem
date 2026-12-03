import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.TopCat.GrothendieckTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Morphisms.Etale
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Sites.Canonical
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.ULift
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral.AlgebraicGeometry"
open scoped TensorProduct

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp Surjective GeometricallyIntegral Flat.SpecMap_iff Spec IsIntegral Spec.map Scheme isReduced_of_isReduced_stalk GeometricallyIntegral.eq_geometrically Flat.stalkMap Flat isIntegral_of_isOpenImmersion IsReduced geometrically_iff_of_commRing_of_isClosedUnderIsomorphisms pullback_of_geometrically geometrically isIntegral_of_irreducibleSpace_of_isReduced"
p2m_open "AlgebraicGeometry"

scoped instance : ObjectProperty.IsClosedUnderIsomorphisms (C := Scheme) IsIntegral :=
  ⟨fun {X Y} e hX => by
    haveI := hX
    haveI : Nonempty Y := ⟨e.hom.base (Classical.arbitrary X)⟩
    exact isIntegral_of_isOpenImmersion e.inv⟩

private theorem surjective_specMap_of_fields {K Ω : Type u} [Field K] [Field Ω] (φ : K →+* Ω) :
    Surjective (Spec.map (CommRingCat.ofHom φ)) :=
  ⟨fun _ => ⟨default, Subsingleton.elim _ _⟩⟩

private theorem flat_specMap_of_fields {K Ω : Type u} [Field K] [Field Ω] (φ : K →+* Ω) :
    Flat (Spec.map (CommRingCat.ofHom φ)) := by
  rw [Flat.SpecMap_iff, CommRingCat.hom_ofHom]
  letI := φ.toAlgebra
  exact (RingHom.flat_algebraMap_iff (R := K) (S := Ω)).mpr inferInstance

private theorem isReduced_of_flat_of_surjective {X Y : Scheme.{u}} (π : X ⟶ Y) [Flat π] [Surjective π]
    [IsReduced X] : IsReduced Y := by
  have hst : ∀ y : Y, _root_.IsReduced (Y.presheaf.stalk y) := by
    intro y
    obtain ⟨x, rfl⟩ := π.surjective y
    let ψ := (π.stalkMap x).hom
    letI := ψ.toAlgebra
    haveI : Module.Flat (Y.presheaf.stalk (π.base x)) (X.presheaf.stalk x) := Flat.stalkMap π x
    haveI : IsLocalHom (algebraMap (Y.presheaf.stalk (π.base x)) (X.presheaf.stalk x)) :=
      inferInstanceAs (IsLocalHom ψ)
    haveI : Module.FaithfullyFlat (Y.presheaf.stalk (π.base x)) (X.presheaf.stalk x) :=
      Module.FaithfullyFlat.of_flat_of_isLocalHom
    exact isReduced_of_injective (algebraMap (Y.presheaf.stalk (π.base x)) (X.presheaf.stalk x))
      (FaithfulSMul.algebraMap_injective _ _)
  exact isReduced_of_isReduced_stalk Y

end AlgebraicGeometry
p2m_reactivate "P2MW.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral.AlgebraicGeometry"

open _root_.AlgebraicGeometry _root_.P2MW.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral.AlgebraicGeometry in

theorem solution
    {κ k : Type u} [Field κ] [Field k] [Algebra κ k]
    {C C' : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of κ)) (c' : C' ⟶ Spec (CommRingCat.of k)) (g : C' ⟶ C)
    (h : IsPullback g c' c (Spec.map (CommRingCat.ofHom (algebraMap κ k))))
    [GeometricallyIntegral c'] :
    GeometricallyIntegral c := by
  have hc' : geometrically IsIntegral c' := by
    have := ‹GeometricallyIntegral c'›; rwa [GeometricallyIntegral.eq_geometrically] at this
  rw [GeometricallyIntegral.eq_geometrically, geometrically_iff_of_commRing_of_isClosedUnderIsomorphisms]
  intro K' _ _

  haveI : Nontrivial (K' ⊗[κ] k) :=
    Algebra.TensorProduct.nontrivial_of_algebraMap_injective_of_flat_left (R := κ) K' k (algebraMap κ k).injective
  obtain ⟨𝔪, h𝔪⟩ := Ideal.exists_maximal (K' ⊗[κ] k)
  let Ω : Type u := (K' ⊗[κ] k) ⧸ 𝔪
  letI : Field Ω := Ideal.Quotient.field 𝔪

  let φK : K' →+* Ω := algebraMap K' Ω
  let φk : k →+* Ω := (Ideal.Quotient.mk 𝔪).comp (Algebra.TensorProduct.includeRight (R := κ) (A := K') (B := k)).toRingHom
  have hφK : φK.comp (algebraMap κ K') = algebraMap κ Ω := (IsScalarTower.algebraMap_eq κ K' Ω).symm
  have hφk : φk.comp (algebraMap κ k) = algebraMap κ Ω := by
    ext a
    simp only [φk, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, AlgHom.commutes]
    rfl
  let sK : Spec (CommRingCat.of K') ⟶ Spec (CommRingCat.of κ) := Spec.map (CommRingCat.ofHom (algebraMap κ K'))
  let sk : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of κ) := Spec.map (CommRingCat.ofHom (algebraMap κ k))
  let sΩK : Spec (CommRingCat.of Ω) ⟶ Spec (CommRingCat.of K') := Spec.map (CommRingCat.ofHom φK)
  let sΩk : Spec (CommRingCat.of Ω) ⟶ Spec (CommRingCat.of k) := Spec.map (CommRingCat.ofHom φk)
  have hcomm : sΩk ≫ sk = sΩK ≫ sK := by
    simp only [sΩk, sk, sΩK, sK, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hφK, hφk]

  haveI hint : IsIntegral (pullback c' sΩk) := pullback_of_geometrically hc' Ω sΩk

  let π : pullback c' sΩk ⟶ pullback c sK :=
    pullback.lift (pullback.fst c' sΩk ≫ g) (pullback.snd c' sΩk ≫ sΩK) (by
      rw [Category.assoc, h.w, ← Category.assoc, pullback.condition, Category.assoc, Category.assoc, hcomm])
  have hbig : IsPullback (pullback.fst c' sΩk ≫ g) (pullback.snd c' sΩk) c (sΩK ≫ sK) := by
    rw [← hcomm]; exact (IsPullback.of_hasPullback c' sΩk).paste_horiz h
  have hsq : IsPullback π (pullback.snd c' sΩk) (pullback.snd c sK) sΩK := by
    refine IsPullback.of_right (h₁₂ := pullback.fst c sK) ?_ (pullback.lift_snd _ _ _) (IsPullback.of_hasPullback c sK)
    simpa only [π, pullback.lift_fst] using hbig
  haveI : Surjective π :=
    MorphismProperty.IsStableUnderBaseChange.of_isPullback hsq.flip (surjective_specMap_of_fields φK)
  haveI : Flat π :=
    MorphismProperty.IsStableUnderBaseChange.of_isPullback hsq.flip (flat_specMap_of_fields φK)

  haveI : IrreducibleSpace ↥(pullback c sK) := π.surjective.irreducibleSpace π.continuous
  haveI : IsReduced (pullback c sK) := isReduced_of_flat_of_surjective π
  exact isIntegral_of_irreducibleSpace_of_isReduced _

end S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.GeometricallyIntegral.of_isPullback_of_geometricallyIntegral
    {κ k : Type u} [Field κ] [Field k] [Algebra κ k]
    {C C' : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of κ)) (c' : C' ⟶ Spec (CommRingCat.of k)) (g : C' ⟶ C)
    (h : IsPullback g c' c (Spec.map (CommRingCat.ofHom (algebraMap κ k))))
    [GeometricallyIntegral c'] :
    GeometricallyIntegral c := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral.solution

end
