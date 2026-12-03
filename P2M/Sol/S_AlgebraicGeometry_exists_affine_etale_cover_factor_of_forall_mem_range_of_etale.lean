import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.Sites.Etale
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Sites.BigZariski
import Mathlib.AlgebraicGeometry.Sites.Small
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Elements
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Sites.Point.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_affine_etale_cover_factor_of_forall_mem_range_of_etale

set_option autoImplicit false

universe v u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {T N : Scheme.{u}} [IsAffine T] (y : T ⟶ N)
    {ι : Type v} (X : ι → Scheme.{u}) (h : ∀ i, X i ⟶ N) [∀ i, Etale (h i)]
    (hsurj : ∀ z : N, ∃ i, z ∈ Set.range (h i)) :
    ∃ (n : ℕ) (i : Fin n → ι) (T' : Fin n → Scheme.{u}) (_ : ∀ j, IsAffine (T' j))
      (c : ∀ j, T' j ⟶ T) (_ : ∀ j, Etale (c j)) (w : ∀ j, T' j ⟶ X (i j)),
      (∀ t : T, ∃ j, t ∈ Set.range (c j)) ∧ ∀ j, w j ≫ h (i j) = c j ≫ y := by
  classical

  let P : ι → Scheme.{u} := fun i => pullback (h i) y
  let 𝒰 : ∀ i, (P i).OpenCover := fun i => (P i).affineCover

  let J := Σ i, (𝒰 i).I₀
  let piece : J → Scheme.{u} := fun a => (𝒰 a.1).X a.2
  let cJ : ∀ a : J, piece a ⟶ T := fun a => (𝒰 a.1).f a.2 ≫ pullback.snd (h a.1) y
  let wJ : ∀ a : J, piece a ⟶ X a.1 := fun a => (𝒰 a.1).f a.2 ≫ pullback.fst (h a.1) y
  have hcJ_etale : ∀ a : J, Etale (cJ a) := fun a => inferInstance
  have hwJ : ∀ a : J, wJ a ≫ h a.1 = cJ a ≫ y := by
    intro a
    simp only [wJ, cJ, Category.assoc, pullback.condition]

  have hopen : ∀ a : J, IsOpen (Set.range (cJ a)) := fun a => (cJ a).isOpenMap.isOpen_range
  have hcover : (Set.univ : Set T) ⊆ ⋃ a : J, Set.range (cJ a) := by
    intro t _
    obtain ⟨i, x, hx⟩ := hsurj (y t)

    have ht : t ∈ Set.range (pullback.snd (h i) y) := by
      rw [Scheme.Pullback.range_snd]
      exact ⟨x, hx⟩
    obtain ⟨s, rfl⟩ := ht
    obtain ⟨u, hu⟩ := (𝒰 i).covers s
    refine Set.mem_iUnion.mpr ⟨⟨i, (𝒰 i).idx s⟩, ⟨u, ?_⟩⟩
    simp only [cJ, Scheme.Hom.comp_apply, hu]
  obtain ⟨F, hF⟩ := (isCompact_univ (X := T)).elim_finite_subcover (fun a : J => Set.range (cJ a)) hopen hcover

  let n := F.card
  let e : Fin n ≃ { a // a ∈ F } := (F.equivFin).symm
  refine ⟨n, fun j => (e j).1.1, fun j => piece (e j).1, fun j => ?_, fun j => cJ (e j).1, fun j => hcJ_etale _,
    fun j => wJ (e j).1, ?_, fun j => hwJ _⟩
  · change IsAffine ((𝒰 (e j).1.1).X (e j).1.2)
    infer_instance
  · intro t
    have ht := hF (Set.mem_univ t)
    simp only [Set.mem_iUnion] at ht
    obtain ⟨a, ha, hta⟩ := ht
    refine ⟨e.symm ⟨a, ha⟩, ?_⟩
    have hea : (e (e.symm ⟨a, ha⟩)).1 = a := by rw [Equiv.apply_symm_apply]
    have key : ∀ b : J, b = a → t ∈ Set.range (cJ b) := by
      rintro b rfl; exact hta
    exact key _ hea

end S_AlgebraicGeometry_exists_affine_etale_cover_factor_of_forall_mem_range_of_etale
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_affine_etale_cover_factor_of_forall_mem_range_of_etale.lean
section
set_option autoImplicit false

universe v u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_affine_etale_cover_factor_of_forall_mem_range_of_etale
    {T N : Scheme.{u}} [IsAffine T] (y : T ⟶ N)
    {ι : Type v} (X : ι → Scheme.{u}) (h : ∀ i, X i ⟶ N) [∀ i, Etale (h i)]
    (hsurj : ∀ z : N, ∃ i, z ∈ Set.range (h i)) :
    ∃ (n : ℕ) (i : Fin n → ι) (T' : Fin n → Scheme.{u}) (_ : ∀ j, IsAffine (T' j))
      (c : ∀ j, T' j ⟶ T) (_ : ∀ j, Etale (c j)) (w : ∀ j, T' j ⟶ X (i j)),
      (∀ t : T, ∃ j, t ∈ Set.range (c j)) ∧ ∀ j, w j ≫ h (i j) = c j ≫ y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_affine_etale_cover_factor_of_forall_mem_range_of_etale.solution

end
