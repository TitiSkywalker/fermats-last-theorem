import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.SmallObject.Construction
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.AlgebraicTopology.RelativeCellComplex.AttachCells
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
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
import Mathlib.RingTheory.Bialgebra.Equiv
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

namespace P2MW.S_AlgebraicGeometry_Scheme_singleton_sigma_mem_fppfPrecoverage

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R : CommRingCat.{u}} {ι : Type u} [Finite ι] (A : ι → CommRingCat.{u}) (φ : ∀ i, R ⟶ A i)
    (h : Presieve.ofArrows (fun i => Spec (A i)) (fun i => Spec.map (φ i)) ∈ Scheme.fppfPrecoverage (Spec R)) :
    Presieve.singleton (Spec.map (CommRingCat.ofHom (RingHom.pi fun i => (φ i).hom))) ∈
      Scheme.fppfPrecoverage (Spec R) := by
  classical
  change Presieve.ofArrows _ _ ∈ Scheme.precoverage (@Flat ⊓ @LocallyOfFinitePresentation) (Spec R) at h
  rw [Scheme.ofArrows_mem_precoverage_iff] at h
  obtain ⟨hsurj, hP⟩ := h
  set F : Spec (CommRingCat.of (Π i, A i)) ⟶ Spec R :=
    Spec.map (CommRingCat.ofHom (RingHom.pi fun i => (φ i).hom)) with hF

  have hcomp : sigmaSpec A ≫ F = Sigma.desc (fun i => Spec.map (φ i)) := by
    refine Sigma.hom_ext _ _ fun i => ?_
    rw [ι_sigmaSpec_assoc, Sigma.ι_desc, hF, ← Spec.map_comp]
    rfl
  change Presieve.singleton F ∈ Scheme.precoverage (@Flat ⊓ @LocallyOfFinitePresentation) (Spec R)
  rw [Scheme.singleton_mem_precoverage_iff]
  refine ⟨fun s => ?_, ?_, ?_⟩
  · obtain ⟨i, y, rfl⟩ := hsurj s
    refine ⟨(Sigma.ι (fun i => Spec (A i)) i ≫ sigmaSpec A).base y, ?_⟩
    change ((Sigma.ι (fun i => Spec (A i)) i ≫ sigmaSpec A) ≫ F).base y = _
    rw [Category.assoc, hcomp, Sigma.ι_desc]
  · have : Flat (Sigma.desc fun i => Spec.map (φ i)) := IsZariskiLocalAtSource.sigmaDesc fun i => (hP i).1
    rw [← hcomp] at this
    exact (MorphismProperty.cancel_left_of_respectsIso @Flat (sigmaSpec A) F).mp this
  · have : LocallyOfFinitePresentation (Sigma.desc fun i => Spec.map (φ i)) :=
      IsZariskiLocalAtSource.sigmaDesc fun i => (hP i).2
    rw [← hcomp] at this
    exact (MorphismProperty.cancel_left_of_respectsIso @LocallyOfFinitePresentation (sigmaSpec A) F).mp this

end S_AlgebraicGeometry_Scheme_singleton_sigma_mem_fppfPrecoverage
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_singleton_sigma_mem_fppfPrecoverage.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.singleton_sigma_mem_fppfPrecoverage
    {R : CommRingCat.{u}} {ι : Type u} [Finite ι] (A : ι → CommRingCat.{u}) (φ : ∀ i, R ⟶ A i)
    (h : Presieve.ofArrows (fun i => Spec (A i)) (fun i => Spec.map (φ i)) ∈ Scheme.fppfPrecoverage (Spec R)) :
    Presieve.singleton (Spec.map (CommRingCat.ofHom (RingHom.pi fun i => (φ i).hom))) ∈
      Scheme.fppfPrecoverage (Spec R) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_singleton_sigma_mem_fppfPrecoverage.solution

end
