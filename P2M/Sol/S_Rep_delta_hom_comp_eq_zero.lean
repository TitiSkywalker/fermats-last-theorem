import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Homology.Embedding.TruncLEHomology
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Functor.Functorial
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Triangulated.HomologicalFunctor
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.Embedding.TruncGEHomology
import Mathlib.Algebra.Homology.Embedding.TruncLE
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Shift.ShiftSequence
import Mathlib.CategoryTheory.Triangulated.Subcategory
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_delta_hom_comp_eq_zero

set_option autoImplicit false
open CategoryTheory

namespace ExtLes1
open groupCohomology

universe u
variable {k G : Type u} [CommRing k] [Group G] (R : Rep k G)

set_option backward.isDefEq.respectTransparency false in
lemma invariantsFunctor_map_symm {Y Z : Rep k G} (φ : Y ⟶ Z) (t : R ⟶ Y) :
    ((Rep.invariantsFunctor k G).map ((ihom R).map φ)).hom ((Representation.linHom.invariantsEquivRepHom R Y).symm t) =
      (Representation.linHom.invariantsEquivRepHom R Z).symm (t ≫ φ) := by
  apply Subtype.ext
  rfl

noncomputable def clsE (Y : Rep k G) : (R ⟶ Y) ≃ₗ[k] groupCohomology ((ihom R).obj Y) 0 :=
  (Representation.linHom.invariantsEquivRepHom R Y).symm ≪≫ₗ (H0Iso ((ihom R).obj Y)).toLinearEquiv.symm

lemma clsE_apply {Y : Rep k G} (t : R ⟶ Y) :
    clsE R Y t = (H0Iso ((ihom R).obj Y)).inv ((Representation.linHom.invariantsEquivRepHom R Y).symm t) := rfl

lemma map_clsE {Y Z : Rep k G} (φ : Y ⟶ Z) (t : R ⟶ Y) :
    (map (MonoidHom.id G) ((ihom R).map φ) 0).hom (clsE R Y t) = clsE R Z (t ≫ φ) := by
  have nat := map_id_comp_H0Iso_hom ((ihom R).map φ)
  have h : (H0Iso ((ihom R).obj Z)).hom.hom ((map (MonoidHom.id G) ((ihom R).map φ) 0).hom (clsE R Y t)) =
      ((Rep.invariantsFunctor k G).map ((ihom R).map φ)).hom ((H0Iso ((ihom R).obj Y)).hom.hom (clsE R Y t)) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom nat) (clsE R Y t)
  have e1 : (H0Iso ((ihom R).obj Y)).hom.hom (clsE R Y t) = (Representation.linHom.invariantsEquivRepHom R Y).symm t :=
    Iso.inv_hom_id_apply _ _
  rw [e1, invariantsFunctor_map_symm] at h
  have e3 : (map (MonoidHom.id G) ((ihom R).map φ) 0).hom (clsE R Y t) =
      (H0Iso ((ihom R).obj Z)).inv.hom ((H0Iso ((ihom R).obj Z)).hom.hom ((map (MonoidHom.id G) ((ihom R).map φ) 0).hom (clsE R Y t))) :=
    (Iso.hom_inv_id_apply _ _).symm
  rw [h] at e3
  exact e3

variable {T : ShortComplex (Rep k G)} (hT : (T.map (ihom R)).ShortExact)
include hT

lemma delta_map_g (y : groupCohomology ((ihom R).obj T.X₂) 0) :
    (δ hT 0 1 rfl).hom ((map (MonoidHom.id G) ((ihom R).map T.g) 0).hom y) = 0 := by
  have := (map_cochainsFunctor_shortExact hT).comp_δ 0 1 rfl
  have h := congrArg (fun ψ => ψ.hom y) this
  simp at h
  exact h

end ExtLes1

open ExtLes1

theorem solution {G : Type} [Group G] (R : Rep ℤ G)
    {T : ShortComplex (Rep ℤ G)} (hT : (T.map (ihom R)).ShortExact) (s : R ⟶ T.X₂) :
    (groupCohomology.δ hT 0 1 rfl).hom
        ((groupCohomology.H0Iso ((ihom R).obj T.X₃)).inv ((Representation.linHom.invariantsEquivRepHom R T.X₃).symm (s ≫ T.g))) = 0 := by
  rw [← clsE_apply, ← map_clsE]
  exact delta_map_g R hT _

end S_Rep_delta_hom_comp_eq_zero
end P2MW

-- merged from Theorems/Thm_Rep_delta_hom_comp_eq_zero.lean
section
set_option autoImplicit false
open CategoryTheory

theorem Rep.delta_hom_comp_eq_zero {G : Type} [Group G] (R : Rep ℤ G)
    {T : ShortComplex (Rep ℤ G)} (hT : (T.map (ihom R)).ShortExact) (s : R ⟶ T.X₂) :
    (groupCohomology.δ hT 0 1 rfl).hom
        ((groupCohomology.H0Iso ((ihom R).obj T.X₃)).inv ((Representation.linHom.invariantsEquivRepHom R T.X₃).symm (s ≫ T.g))) = 0 := by p2m_exact_reverting @_root_.P2MW.S_Rep_delta_hom_comp_eq_zero.solution

end
