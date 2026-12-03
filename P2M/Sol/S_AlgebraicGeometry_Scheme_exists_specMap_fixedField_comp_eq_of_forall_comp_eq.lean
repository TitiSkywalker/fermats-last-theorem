import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_specMap_fixedField_comp_eq_of_forall_comp_eq

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {F L : Type u} [Field F] [Field L] [Algebra F L] (H : Subgroup (L ≃ₐ[F] L))
    {X : Scheme.{u}} (x : Spec (CommRingCat.of L) ⟶ X)
    (hx : ∀ σ ∈ H, Spec.map (CommRingCat.ofHom (σ : L ≃ₐ[F] L).toRingEquiv.toRingHom) ≫ x = x) :
    ∃ y : Spec (CommRingCat.of ↥(IntermediateField.fixedField H)) ⟶ X,
      Spec.map (CommRingCat.ofHom (algebraMap ↥(IntermediateField.fixedField H) L)) ≫ y = x := by

  let pt : X := x.base (IsLocalRing.closedPoint L)
  obtain ⟨_, ⟨U', hU, rfl⟩, hpt, -⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ pt) isOpen_univ
  let U : X.Opens := U'
  have hU : IsAffineOpen U := hU
  have hpt : pt ∈ U := hpt
  have hrange : Set.range x.base ⊆ Set.range U.ι.base := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨q, rfl⟩
    have : q = IsLocalRing.closedPoint L := Subsingleton.elim _ _
    rw [this]; exact hpt
  let x' : Spec (CommRingCat.of L) ⟶ U := IsOpenImmersion.lift U.ι x hrange
  have hx' : x' ≫ U.ι = x := IsOpenImmersion.lift_fac _ _ _

  let φ : Γ(X, U) ⟶ CommRingCat.of L := Spec.preimage (x' ≫ hU.isoSpec.hom)
  have hφ : Spec.map φ = x' ≫ hU.isoSpec.hom := Spec.map_preimage _

  have hfix : ∀ r : Γ(X, U), φ.hom r ∈ IntermediateField.fixedField H := by
    intro r
    rw [IntermediateField.mem_fixedField_iff]
    intro σ hσ
    have h1 : Spec.map (CommRingCat.ofHom (σ : L ≃ₐ[F] L).toRingEquiv.toRingHom) ≫ x' = x' := by
      rw [← cancel_mono U.ι, Category.assoc, hx', hx σ hσ]
    have h2 : Spec.map (φ ≫ CommRingCat.ofHom (σ : L ≃ₐ[F] L).toRingEquiv.toRingHom) = Spec.map φ := by
      rw [Spec.map_comp, hφ, reassoc_of% h1]
    have h3 := Spec.map_inj.1 h2
    exact congrArg (fun ψ : Γ(X, U) ⟶ CommRingCat.of L => ψ.hom r) h3
  let ψ : Γ(X, U) →+* ↥(IntermediateField.fixedField H) :=
    (φ.hom : Γ(X, U) →+* L).codRestrict (IntermediateField.fixedField H).toSubalgebra.toSubring.toSubsemiring hfix
  have hψ : (algebraMap ↥(IntermediateField.fixedField H) L).comp ψ = φ.hom := RingHom.ext fun r => rfl
  refine ⟨Spec.map (CommRingCat.ofHom ψ) ≫ hU.isoSpec.inv ≫ U.ι, ?_⟩
  rw [← Spec.map_comp_assoc]
  have : CommRingCat.ofHom ψ ≫ CommRingCat.ofHom (algebraMap ↥(IntermediateField.fixedField H) L) = φ := by
    rw [← CommRingCat.ofHom_comp, hψ]; rfl
  rw [this, hφ, Category.assoc, Iso.hom_inv_id_assoc, hx']

end S_AlgebraicGeometry_Scheme_exists_specMap_fixedField_comp_eq_of_forall_comp_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_specMap_fixedField_comp_eq_of_forall_comp_eq.lean
section
set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.exists_specMap_fixedField_comp_eq_of_forall_comp_eq
    {F L : Type u} [Field F] [Field L] [Algebra F L] (H : Subgroup (L ≃ₐ[F] L))
    {X : Scheme.{u}} (x : Spec (CommRingCat.of L) ⟶ X)
    (hx : ∀ σ ∈ H, Spec.map (CommRingCat.ofHom (σ : L ≃ₐ[F] L).toRingEquiv.toRingHom) ≫ x = x) :
    ∃ y : Spec (CommRingCat.of ↥(IntermediateField.fixedField H)) ⟶ X,
      Spec.map (CommRingCat.ofHom (algebraMap ↥(IntermediateField.fixedField H) L)) ≫ y = x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_specMap_fixedField_comp_eq_of_forall_comp_eq.solution

end
