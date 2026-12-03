import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.ModelTheory.Graph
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
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.ZeroObjects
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

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_glue_forall_isOpenImmersion_of_forall_isOpenImmersion

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace E86WPS

theorem some_hom_eq {J : Type u} {k i : J} (a : WidePushoutShape.Hom (some k) (some i)) : k = i := by
  match a with
  | .id _ => rfl

end E86WPS

theorem solution
    (W : Scheme.{u}) {ι : Type u} [Nonempty ι] (U : ι → Scheme.{u}) (f : ∀ i, W ⟶ U i)
    [∀ i, IsOpenImmersion (f i)] :
    ∃ (Y : Scheme.{u}) (g : ∀ i, U i ⟶ Y),
      (∀ i, IsOpenImmersion (g i)) ∧
      (∀ i j, f i ≫ g i = f j ≫ g j) ∧
      (⋃ i, Set.range (g i).base = Set.univ) ∧
      (∀ i j, i ≠ j → Set.range (g i).base ∩ Set.range (g j).base = Set.range (f i ≫ g i).base) ∧
      (∀ (Z : Scheme.{u}) (h : ∀ i, U i ⟶ Z), (∀ i j, f i ≫ h i = f j ≫ h j) →
        ∃! k : Y ⟶ Z, ∀ i, g i ≫ k = h i) := by
  classical

  let F : WidePushoutShape ι ⥤ Scheme.{u} := WidePushoutShape.wideSpan W U f
  haveI hF : ∀ {i j : WidePushoutShape ι} (a : i ⟶ j), IsOpenImmersion (F.map a) := by
    rintro i j ⟨⟩
    · exact inferInstanceAs (IsOpenImmersion (𝟙 _))
    · exact inferInstanceAs (IsOpenImmersion (f _))
  let Y : Scheme.{u} := colimit F
  let g : ∀ i, U i ⟶ Y := fun i => colimit.ι F (some i)
  have hgW : ∀ i, f i ≫ g i = colimit.ι F none := fun i => colimit.w F (WidePushoutShape.Hom.init i)
  refine ⟨Y, g, fun i => inferInstanceAs (IsOpenImmersion (colimit.ι F (some i))), ?_, ?_, ?_, ?_⟩
  ·
    intro i j; rw [hgW, hgW]
  ·
    apply Set.eq_univ_of_forall
    intro y
    obtain ⟨(_ | i), x, hx⟩ := Scheme.IsLocallyDirected.ι_jointly_surjective F y
    · obtain ⟨i⟩ := ‹Nonempty ι›
      refine Set.mem_iUnion.mpr ⟨i, (f i).base x, ?_⟩
      rw [← Scheme.Hom.comp_apply, hgW]; exact hx
    · exact Set.mem_iUnion.mpr ⟨i, x, hx⟩
  ·
    intro i j hij
    ext y; constructor
    · rintro ⟨⟨xi, rfl⟩, ⟨xj, hxj⟩⟩
      obtain ⟨k, fi, fj, x, hfi, hfj⟩ := (Scheme.IsLocallyDirected.ι_eq_ι_iff F).mp hxj.symm

      rcases k with (_ | k)
      · obtain rfl : fi = WidePushoutShape.Hom.init i := Subsingleton.elim _ _
        refine ⟨x, ?_⟩
        rw [Scheme.Hom.comp_apply]
        exact congrArg (g i).base hfi
      ·
        exact absurd ((E86WPS.some_hom_eq fi).symm.trans (E86WPS.some_hom_eq fj)) hij
    · rintro ⟨w, rfl⟩
      refine ⟨⟨(f i).base w, by rw [← Scheme.Hom.comp_apply]⟩, ⟨(f j).base w, ?_⟩⟩
      rw [← Scheme.Hom.comp_apply, hgW, hgW]
  ·
    intro Z h hh
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    let c : Cocone F := WidePushoutShape.mkCocone (f i₀ ≫ h i₀) h (fun i => hh i i₀)
    refine ⟨colimit.desc F c, fun i => colimit.ι_desc c (some i), ?_⟩
    intro k hk
    apply colimit.hom_ext
    intro j
    erw [colimit.ι_desc]
    rcases j with (_ | i)
    · show colimit.ι F none ≫ k = f i₀ ≫ h i₀
      rw [← hgW i₀]
      exact (Category.assoc _ _ _).trans (congrArg (fun t => f i₀ ≫ t) (hk i₀))
    · exact hk i

end S_AlgebraicGeometry_Scheme_exists_glue_forall_isOpenImmersion_of_forall_isOpenImmersion
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_glue_forall_isOpenImmersion_of_forall_isOpenImmersion.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.exists_glue_forall_isOpenImmersion_of_forall_isOpenImmersion
    (W : Scheme.{u}) {ι : Type u} [Nonempty ι] (U : ι → Scheme.{u}) (f : ∀ i, W ⟶ U i)
    [∀ i, IsOpenImmersion (f i)] :
    ∃ (Y : Scheme.{u}) (g : ∀ i, U i ⟶ Y),
      (∀ i, IsOpenImmersion (g i)) ∧
      (∀ i j, f i ≫ g i = f j ≫ g j) ∧
      (⋃ i, Set.range (g i).base = Set.univ) ∧
      (∀ i j, i ≠ j → Set.range (g i).base ∩ Set.range (g j).base = Set.range (f i ≫ g i).base) ∧
      (∀ (Z : Scheme.{u}) (h : ∀ i, U i ⟶ Z), (∀ i j, f i ≫ h i = f j ≫ h j) →
        ∃! k : Y ⟶ Z, ∀ i, g i ≫ k = h i) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_glue_forall_isOpenImmersion_of_forall_isOpenImmersion.solution

end
