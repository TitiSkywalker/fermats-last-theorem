import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Stalk
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIso_pullbackMap_fromSpecResidueField_of_isIso_pullbackMap_opens

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace K63H2

theorem isIso_pullbackMap_of_fac {X Y Z W W' : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X)
    (w : h ≫ q = p) (i : W' ⟶ Y) (g : W ⟶ Y) (j : W ⟶ W') (hj : j ≫ i = g)
    (hi : IsIso (pullback.map p i q i h (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]))) :
    IsIso (pullback.map p g q g h (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])) := by
  set HI := pullback.map p i q i h (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]) with hHI
  have F1 : inv HI ≫ pullback.fst p i ≫ h = pullback.fst q i := by
    rw [IsIso.inv_comp_eq, hHI, pullback.lift_fst]
  have F2 : inv HI ≫ pullback.snd p i = pullback.snd q i := by
    rw [IsIso.inv_comp_eq, hHI, pullback.lift_snd, Category.comp_id]
  let mapX : pullback q g ⟶ pullback q i :=
    pullback.map q g q i (𝟙 X) j (𝟙 Y) (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id, hj])
  let mapZ : pullback p g ⟶ pullback p i :=
    pullback.map p g p i (𝟙 Z) j (𝟙 Y) (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id, hj])
  let z : pullback q g ⟶ Z := mapX ≫ inv HI ≫ pullback.fst p i
  have hz : z ≫ p = pullback.snd q g ≫ g := by
    simp only [z, Category.assoc, pullback.condition]
    rw [← Category.assoc (inv HI), F2]
    simp only [mapX, pullback.lift_snd_assoc, Category.assoc, hj]
  refine ⟨⟨pullback.lift z (pullback.snd q g) hz, ?_, ?_⟩⟩
  ·
    have hsq : pullback.map p g q g h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]) ≫ mapX = mapZ ≫ HI := by
      apply pullback.hom_ext
      · simp only [mapX, mapZ, hHI, Category.assoc, pullback.lift_fst, pullback.lift_fst_assoc,
          Category.comp_id]
      · simp only [mapX, mapZ, hHI, Category.assoc, pullback.lift_snd, pullback.lift_snd_assoc,
          Category.comp_id]
    apply pullback.hom_ext
    · rw [Category.assoc, pullback.lift_fst, Category.id_comp (pullback.fst p g)]
      simp only [z]
      rw [← Category.assoc, hsq, Category.assoc, IsIso.hom_inv_id_assoc]
      simp only [mapZ, pullback.lift_fst, Category.comp_id]
    · rw [Category.assoc, pullback.lift_snd, Category.id_comp (pullback.snd p g), pullback.lift_snd,
        Category.comp_id]
  ·
    apply pullback.hom_ext
    · rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst,
        Category.id_comp (pullback.fst q g)]
      simp only [z, Category.assoc]
      rw [F1]
      simp only [mapX, pullback.lift_fst, Category.comp_id]
    · rw [Category.assoc, pullback.lift_snd, Category.comp_id, pullback.lift_snd,
        Category.id_comp (pullback.snd q g)]

end K63H2

theorem solution
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    (V : Y.Opens) (y : Y) (hy : y ∈ V)
    (hV : IsIso (pullback.map p V.ι q V.ι h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]))) :
    IsIso (pullback.map p (Y.fromSpecResidueField y) q (Y.fromSpecResidueField y) h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])) := by
  have hsub : Set.range (Y.fromSpecResidueField y).base ⊆ Set.range V.ι.base := by
    rw [Scheme.range_fromSpecResidueField, Scheme.Opens.range_ι, Set.singleton_subset_iff]
    exact hy
  exact K63H2.isIso_pullbackMap_of_fac p q h w V.ι (Y.fromSpecResidueField y)
    (IsOpenImmersion.lift V.ι (Y.fromSpecResidueField y) hsub) (IsOpenImmersion.lift_fac _ _ _) hV

end S_AlgebraicGeometry_isIso_pullbackMap_fromSpecResidueField_of_isIso_pullbackMap_opens
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIso_pullbackMap_fromSpecResidueField_of_isIso_pullbackMap_opens.lean
section
set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isIso_pullbackMap_fromSpecResidueField_of_isIso_pullbackMap_opens
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    (V : Y.Opens) (y : Y) (hy : y ∈ V)
    (hV : IsIso (pullback.map p V.ι q V.ι h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]))) :
    IsIso (pullback.map p (Y.fromSpecResidueField y) q (Y.fromSpecResidueField y) h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIso_pullbackMap_fromSpecResidueField_of_isIso_pullbackMap_opens.solution

end
