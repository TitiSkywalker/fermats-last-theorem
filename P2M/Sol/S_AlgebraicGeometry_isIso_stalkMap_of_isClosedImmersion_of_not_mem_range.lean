import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Proper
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Finite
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
import Mathlib.Order.Category.PartOrd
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

namespace P2MW.S_AlgebraicGeometry_isIso_stalkMap_of_isClosedImmersion_of_not_mem_range

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace ResidueOrdAux

theorem isIso_of_isClosedImmersion_of_surjective_of_isReduced {Z Y : Scheme.{u}} (f : Z ⟶ Y)
    [IsClosedImmersion f] [IsReduced Y] (hf : Function.Surjective f.base) : IsIso f := by
  rw [IsClosedImmersion.isIso_iff_ker_eq_bot, ← le_bot_iff, ← Scheme.nilradical_eq_bot (X := Y),
    ← Scheme.IdealSheafData.vanishingIdeal_top, ← Scheme.IdealSheafData.le_support_iff_le_vanishingIdeal]
  have h : ((f.ker).support : Set Y) = Set.univ := by
    rw [Scheme.Hom.support_ker, Set.range_eq_univ.mpr hf, closure_univ]
  intro z _
  show z ∈ ((f.ker).support : Set Y)
  rw [h]; trivial

theorem isIso_stalkMap_of_isClosedImmersion_of_not_mem_range {Z M₁ M₂ : Scheme.{u}} [IsReduced Z]
    (i₁ : M₁ ⟶ Z) (i₂ : M₂ ⟶ Z) [IsClosedImmersion i₁] [IsClosedImmersion i₂]
    (hcover : ∀ z : Z, z ∈ Set.range i₁.base ∨ z ∈ Set.range i₂.base)
    (y : M₁) (hy : i₁.base y ∉ Set.range i₂.base) : IsIso (i₁.stalkMap y) := by
  let Ω : Z.Opens := ⟨(Set.range i₂.base)ᶜ, (IsClosedImmersion.isClosedEmbedding i₂).isClosed_range.isOpen_compl⟩
  haveI : IsReduced (Ω : Scheme.{u}) := isReduced_of_isOpenImmersion Ω.ι
  have hf : Function.Surjective (pullback.snd i₁ Ω.ι).base := by
    intro z
    have hz : Ω.ι.base z ∈ Set.range i₁.base := by
      rcases hcover (Ω.ι.base z) with h | h
      · exact h
      · exact absurd h z.2
    obtain ⟨m, hm⟩ := hz
    obtain ⟨w, -, hw⟩ := Scheme.Pullback.exists_preimage_pullback m z hm
    exact ⟨w, hw⟩
  haveI : IsIso (pullback.snd i₁ Ω.ι) := isIso_of_isClosedImmersion_of_surjective_of_isReduced _ hf

  obtain ⟨w, hw, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := i₁) (g := Ω.ι) y ⟨i₁.base y, hy⟩ rfl
  subst hw
  haveI hs : IsIso ((pullback.snd i₁ Ω.ι).stalkMap w) := inferInstance
  haveI hΩι : IsOpenImmersion Ω.ι := inferInstance
  haveI hΩ : IsIso (Ω.ι.stalkMap ((pullback.snd i₁ Ω.ι).base w)) :=
    inferInstanceAs (IsIso (Ω.ι.toLRSHom.stalkMap ((pullback.snd i₁ Ω.ι).base w)))
  have h1 : IsIso ((pullback.fst i₁ Ω.ι ≫ i₁).stalkMap w) := by
    rw [pullback.condition, Scheme.Hom.stalkMap_comp]
    exact @IsIso.comp_isIso _ _ _ _ _ (Ω.ι.stalkMap ((pullback.snd i₁ Ω.ι).base w))
      ((pullback.snd i₁ Ω.ι).stalkMap w) hΩ hs
  rw [Scheme.Hom.stalkMap_comp] at h1
  haveI hf : IsIso ((pullback.fst i₁ Ω.ι).stalkMap w) := inferInstance
  exact @IsIso.of_isIso_comp_right _ _ _ _ _ (i₁.stalkMap ((pullback.fst i₁ Ω.ι).base w))
    ((pullback.fst i₁ Ω.ι).stalkMap w) hf h1

end ResidueOrdAux

theorem solution
    {Z M₁ M₂ : Scheme.{u}} [IsReduced Z]
    (i₁ : M₁ ⟶ Z) (i₂ : M₂ ⟶ Z) [IsClosedImmersion i₁] [IsClosedImmersion i₂]
    (hcover : ∀ z : Z, z ∈ Set.range i₁.base ∨ z ∈ Set.range i₂.base)
    (y : M₁) (hy : i₁.base y ∉ Set.range i₂.base) :
    IsIso (i₁.stalkMap y) :=
  ResidueOrdAux.isIso_stalkMap_of_isClosedImmersion_of_not_mem_range i₁ i₂ hcover y hy

end S_AlgebraicGeometry_isIso_stalkMap_of_isClosedImmersion_of_not_mem_range
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIso_stalkMap_of_isClosedImmersion_of_not_mem_range.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isIso_stalkMap_of_isClosedImmersion_of_not_mem_range
    {Z M₁ M₂ : Scheme.{u}} [IsReduced Z]
    (i₁ : M₁ ⟶ Z) (i₂ : M₂ ⟶ Z) [IsClosedImmersion i₁] [IsClosedImmersion i₂]
    (hcover : ∀ z : Z, z ∈ Set.range i₁.base ∨ z ∈ Set.range i₂.base)
    (y : M₁) (hy : i₁.base y ∉ Set.range i₂.base) :
    IsIso (i₁.stalkMap y) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIso_stalkMap_of_isClosedImmersion_of_not_mem_range.solution

end
