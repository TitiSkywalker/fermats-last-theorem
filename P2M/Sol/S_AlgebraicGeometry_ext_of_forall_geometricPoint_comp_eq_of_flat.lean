import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_ext_of_forall_geometricPoint_comp_eq_of_flat

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Topology

universe u

namespace P2mGeomPtExt

variable {R : Type u} [CommRing R] [IsDomain R] {K : Type u} [Field K]

theorem specMap_apply_eq_bot (ι : R →+* K) (hι : Function.Injective ι)
    (s : Spec (CommRingCat.of K)) :
    (Spec.map (CommRingCat.ofHom ι)) s = (⊥ : PrimeSpectrum R) := by
  rw [Spec.map_apply]
  apply PrimeSpectrum.ext
  change Ideal.comap ι s.asIdeal = ⊥
  have hs : s.asIdeal = ⊥ := by
    haveI := s.isPrime
    exact (Ideal.eq_bot_of_prime s.asIdeal)
  rw [hs]
  exact Ideal.comap_bot_of_injective ι hι

theorem exists_mem_and_apply_eq_bot {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    [Flat f] [LocallyOfFinitePresentation f] {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, f x = (⊥ : PrimeSpectrum R) := by
  obtain ⟨u, hu⟩ := hne
  have hopen : IsOpen (f.base '' U) := f.isOpenMap U hU
  have hgen : (⊥ : PrimeSpectrum R) ⤳ f u := (PrimeSpectrum.le_iff_specializes _ _).mp bot_le
  obtain ⟨x, hxU, hx⟩ := hgen.mem_open hopen ⟨u, hu, rfl⟩
  exact ⟨x, hxU, hx⟩

theorem epi_specMap_of_field {κ : Type u} [Field κ] {L : Type u} [CommRing L] [Nontrivial L]
    (r : κ →+* L) : Epi (Spec.map (CommRingCat.ofHom r)) := by
  haveI : Flat (Spec.map (CommRingCat.ofHom r)) := by
    rw [HasRingHomProperty.Spec_iff (P := @Flat)]
    letI := r.toAlgebra
    show Module.Flat κ L
    infer_instance
  haveI : Surjective (Spec.map (CommRingCat.ofHom r)) := by
    refine ⟨fun y => ?_⟩
    obtain ⟨x⟩ := (inferInstance : Nonempty (Spec (CommRingCat.of L)))
    exact ⟨x, Subsingleton.elim _ _⟩
  exact Flat.epi_of_flat_of_surjective _

end P2mGeomPtExt

open P2mGeomPtExt in

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] {K : Type u} [Field K] [IsAlgClosed K]
    (ι : R →+* K) (hι : Function.Injective ι)
    {X Y : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [Flat f] [LocallyOfFinitePresentation f]
    [IsReduced X] (g : Y ⟶ Spec (CommRingCat.of R)) [IsSeparated g]
    {φ ψ : X ⟶ Y} (hφ : φ ≫ g = f) (hψ : ψ ≫ g = f)
    (h : ∀ x : Spec (CommRingCat.of K) ⟶ X,
      x ≫ f = Spec.map (CommRingCat.ofHom ι) → x ≫ φ = x ≫ ψ) :
    φ = ψ := by
  classical
  set sK : Spec (CommRingCat.of K) ⟶ Spec (CommRingCat.of R) := Spec.map (CommRingCat.ofHom ι)
    with hsK
  let pr : pullback f sK ⟶ X := pullback.fst f sK
  let fK : pullback f sK ⟶ Spec (CommRingCat.of K) := pullback.snd f sK
  haveI : LocallyOfFiniteType fK := inferInstance
  haveI := LocallyOfFiniteType.jacobsonSpace fK

  let S : Set X := {x | ∃ q : Spec (CommRingCat.of K) ⟶ X, q ≫ f = sK ∧
    q (IsLocalRing.closedPoint K) = x}
  have hS : Dense S := by
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨x, hxU, hx⟩ := exists_mem_and_apply_eq_bot f hU hne
    have hpt : f x = sK (IsLocalRing.closedPoint K) := by
      rw [hx, hsK, specMap_apply_eq_bot ι hι]
    obtain ⟨z₀, hz₀, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := f) (g := sK) x _ hpt
    have hV : IsOpen (pr ⁻¹' U) := hU.preimage pr.continuous
    have hVne : (pr ⁻¹' U).Nonempty := ⟨z₀, show pr z₀ ∈ U by rw [hz₀]; exact hxU⟩
    obtain ⟨z, hzU, hz⟩ := nonempty_inter_closedPoints hVne hV.isLocallyClosed
    refine ⟨pr z, hzU, ?_⟩
    refine ⟨pointOfClosedPoint fK z hz ≫ pr, ?_, ?_⟩
    · rw [Category.assoc, pullback.condition, pointOfClosedPoint_comp_assoc]
    · rw [Scheme.Hom.comp_apply, pointOfClosedPoint_apply]

  refine ext_of_fromSpecResidueField_eq φ ψ g S hS ?_ (hφ.trans hψ.symm)
  rintro x ⟨q, hq, rfl⟩
  have e := Scheme.descResidueField_stalkClosedPointTo_fromSpecResidueField K X q
  have hqq := h q hq
  rw [← e, Category.assoc, Category.assoc] at hqq
  haveI := epi_specMap_of_field
    (Scheme.descResidueField (Scheme.stalkClosedPointTo q)).hom
  exact (cancel_epi (Spec.map (Scheme.descResidueField (Scheme.stalkClosedPointTo q)))).mp hqq

end S_AlgebraicGeometry_ext_of_forall_geometricPoint_comp_eq_of_flat
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_ext_of_forall_geometricPoint_comp_eq_of_flat.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.ext_of_forall_geometricPoint_comp_eq_of_flat
    {R : Type u} [CommRing R] [IsDomain R] {K : Type u} [Field K] [IsAlgClosed K]
    (ι : R →+* K) (hι : Function.Injective ι)
    {X Y : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [Flat f] [LocallyOfFinitePresentation f]
    [IsReduced X] (g : Y ⟶ Spec (CommRingCat.of R)) [IsSeparated g]
    {φ ψ : X ⟶ Y} (hφ : φ ≫ g = f) (hψ : ψ ≫ g = f)
    (h : ∀ x : Spec (CommRingCat.of K) ⟶ X,
      x ≫ f = Spec.map (CommRingCat.ofHom ι) → x ≫ φ = x ≫ ψ) :
    φ = ψ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_ext_of_forall_geometricPoint_comp_eq_of_flat.solution

end
