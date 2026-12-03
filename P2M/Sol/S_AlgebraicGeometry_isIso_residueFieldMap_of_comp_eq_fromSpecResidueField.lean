import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Fiber
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIso_residueFieldMap_of_comp_eq_fromSpecResidueField

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    {X Y : Scheme.{0}} (f : X ⟶ Y) (y : Y) (u₀ : Spec (Y.residueField y) ⟶ X)
    (hu₀ : u₀ ≫ f = Y.fromSpecResidueField y) :
    IsIso (f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))) := by
  classical
  haveI i0 : IsLocalRing (IsLocalRing.ResidueField ↑(Y.presheaf.stalk y)) := inferInstanceAs (IsLocalRing ↑(Y.residueField y))
  have i1 : IsLocalHom (CommRingCat.Hom.hom (Scheme.stalkClosedPointTo u₀)) := Scheme.isLocalHom_stalkClosedPointTo u₀

  obtain ⟨b, hb⟩ : ∃ b : X.residueField (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ⟶ Y.residueField y,
      X.residue _ ≫ b = Scheme.stalkClosedPointTo u₀ :=
    ⟨@Scheme.descResidueField _ _ X _ (Scheme.stalkClosedPointTo u₀) i1, @Scheme.residue_descResidueField _ _ X _ _ i1⟩

  have h1 : Scheme.SpecToEquivOfField (Y.residueField y) Y (u₀ ≫ f) = ⟨y, 𝟙 _⟩ := by
    rw [hu₀, ← (Scheme.SpecToEquivOfField (Y.residueField y) Y).apply_symm_apply ⟨y, 𝟙 _⟩]
    congr 1
    simp [Scheme.SpecToEquivOfField]
    exact (Category.id_comp _).symm
  rw [Scheme.SpecToEquivOfField_eq_iff] at h1
  obtain ⟨e, he⟩ := h1
  simp only [Scheme.SpecToEquivOfField, Equiv.coe_fn_mk, Category.comp_id] at he e

  have i2 : IsLocalHom (CommRingCat.Hom.hom (Scheme.stalkClosedPointTo (u₀ ≫ f))) := Scheme.isLocalHom_stalkClosedPointTo (u₀ ≫ f)
  have h3 : Y.residue _ ≫ @Scheme.descResidueField _ _ Y _ (Scheme.stalkClosedPointTo (u₀ ≫ f)) i2 = Scheme.stalkClosedPointTo (u₀ ≫ f) :=
    @Scheme.residue_descResidueField _ _ Y _ _ i2
  have h4 : Y.residue (f.base (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))) ≫
      f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ≫ b =
        f.stalkMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ≫ Scheme.stalkClosedPointTo u₀ := by
    rw [Scheme.residue_residueFieldMap_assoc, hb]
  have h5 : Y.residue (f.base (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))) ≫
      f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ≫ b =
        Y.residue (f.base (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))) ≫ @Scheme.descResidueField _ _ Y _ (Scheme.stalkClosedPointTo (u₀ ≫ f)) i2 :=
    h4.trans ((Scheme.stalkClosedPointTo_comp u₀ f).symm.trans h3.symm)
  have h2 : f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ≫ b = (Y.residueFieldCongr e).hom := by
    rw [← he]
    haveI : Epi (Y.residue (f.base (u₀.base (IsLocalRing.closedPoint (Y.residueField y))))) :=
      ConcreteCategory.epi_of_surjective _ (Y.residue_surjective _)
    exact (cancel_epi (Y.residue (f.base (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))))).mp h5

  rw [ConcreteCategory.isIso_iff_bijective]
  have hcomp : Function.Bijective ((f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y))) ≫ b)) := by
    rw [h2]; exact (ConcreteCategory.isIso_iff_bijective _).mp inferInstance
  have hbinj : Function.Injective b := b.hom.injective
  refine ⟨Function.Injective.of_comp (f := ⇑(ConcreteCategory.hom b)) ?_, fun z => ?_⟩
  · exact hcomp.1
  · obtain ⟨w, hw⟩ := hcomp.2 (b z)
    exact ⟨w, hbinj hw⟩

end S_AlgebraicGeometry_isIso_residueFieldMap_of_comp_eq_fromSpecResidueField
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIso_residueFieldMap_of_comp_eq_fromSpecResidueField.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIso_residueFieldMap_of_comp_eq_fromSpecResidueField
    {X Y : Scheme.{0}} (f : X ⟶ Y) (y : Y) (u₀ : Spec (Y.residueField y) ⟶ X)
    (hu₀ : u₀ ≫ f = Y.fromSpecResidueField y) :
    IsIso (f.residueFieldMap (u₀.base (IsLocalRing.closedPoint (Y.residueField y)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIso_residueFieldMap_of_comp_eq_fromSpecResidueField.solution

end
