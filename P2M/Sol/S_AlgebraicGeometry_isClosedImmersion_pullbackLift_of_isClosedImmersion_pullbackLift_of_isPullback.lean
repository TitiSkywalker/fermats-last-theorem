import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme
import Mathlib.AlgebraicGeometry.Morphisms.AffineAnd
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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

namespace P2MW.S_AlgebraicGeometry_isClosedImmersion_pullbackLift_of_isClosedImmersion_pullbackLift_of_isPullback

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {G S : Scheme.{u}} (g : G ⟶ S)
    {R k L A : Type u} [CommRing R] [CommRing k] [CommRing L] [CommRing A] [Algebra R k] [Algebra R L]
    (sR : Spec (CommRingCat.of R) ⟶ S)

    (ι : Spec (CommRingCat.of L) ⟶ G)
    (h1 : ι ≫ g = Spec.map (CommRingCat.ofHom (algebraMap R L)) ≫ sR)
    (hcl : IsClosedImmersion (pullback.lift (f := g) (g := sR) ι (Spec.map (CommRingCat.ofHom (algebraMap R L))) h1))

    (s : Spec (CommRingCat.of k) ⟶ S) (hs : s = Spec.map (CommRingCat.ofHom (algebraMap R k)) ≫ sR)
    (a : L →+* A) (c : k →+* A)
    (hA : IsPullback (Spec.map (CommRingCat.ofHom a)) (Spec.map (CommRingCat.ofHom c))
      (Spec.map (CommRingCat.ofHom (algebraMap R L))) (Spec.map (CommRingCat.ofHom (algebraMap R k))))
    (hsq : (Spec.map (CommRingCat.ofHom a) ≫ ι) ≫ g = Spec.map (CommRingCat.ofHom c) ≫ s) :
    IsClosedImmersion (pullback.lift (f := g) (g := s) (Spec.map (CommRingCat.ofHom a) ≫ ι) (Spec.map (CommRingCat.ofHom c)) hsq) := by
  subst hs
  haveI := hcl
  set j := pullback.lift (f := g) (g := sR) ι (Spec.map (CommRingCat.ofHom (algebraMap R L))) h1 with hj
  have hjfst : j ≫ pullback.fst g sR = ι := pullback.lift_fst _ _ _
  have hjsnd : j ≫ pullback.snd g sR = Spec.map (CommRingCat.ofHom (algebraMap R L)) := pullback.lift_snd _ _ _

  have hwcond : (Spec.map (CommRingCat.ofHom a) ≫ j) ≫ pullback.snd g sR =
      Spec.map (CommRingCat.ofHom c) ≫ Spec.map (CommRingCat.ofHom (algebraMap R k)) := by
    rw [Category.assoc, hjsnd]
    exact hA.w
  set w := pullback.lift (f := pullback.snd g sR) (g := Spec.map (CommRingCat.ofHom (algebraMap R k)))
    (Spec.map (CommRingCat.ofHom a) ≫ j) (Spec.map (CommRingCat.ofHom c)) hwcond with hw

  have hright : IsPullback (pullback.fst (pullback.snd g sR) (Spec.map (CommRingCat.ofHom (algebraMap R k))))
      (pullback.snd (pullback.snd g sR) (Spec.map (CommRingCat.ofHom (algebraMap R k))))
      (pullback.snd g sR) (Spec.map (CommRingCat.ofHom (algebraMap R k))) := IsPullback.of_hasPullback _ _
  have houter : IsPullback (w ≫ pullback.snd (pullback.snd g sR) (Spec.map (CommRingCat.ofHom (algebraMap R k))))
      (Spec.map (CommRingCat.ofHom a)) (Spec.map (CommRingCat.ofHom (algebraMap R k)))
      (j ≫ pullback.snd g sR) := by
    rw [hw, pullback.lift_snd, hjsnd]
    exact hA.flip
  have hleft : IsPullback w (Spec.map (CommRingCat.ofHom a))
      (pullback.fst (pullback.snd g sR) (Spec.map (CommRingCat.ofHom (algebraMap R k)))) j := by
    refine IsPullback.of_right houter ?_ hright.flip
    rw [hw, pullback.lift_fst]
  haveI : IsClosedImmersion w :=
    MorphismProperty.of_isPullback (P := @IsClosedImmersion) hleft.flip inferInstance

  have heq : pullback.lift (f := g) (g := Spec.map (CommRingCat.ofHom (algebraMap R k)) ≫ sR)
        (Spec.map (CommRingCat.ofHom a) ≫ ι) (Spec.map (CommRingCat.ofHom c)) hsq =
      w ≫ (pullbackLeftPullbackSndIso g sR (Spec.map (CommRingCat.ofHom (algebraMap R k)))).hom := by
    apply pullback.hom_ext
    · rw [pullback.lift_fst, Category.assoc, pullbackLeftPullbackSndIso_hom_fst, ← Category.assoc, hw, pullback.lift_fst,
        Category.assoc, hjfst]
    · rw [pullback.lift_snd, Category.assoc, pullbackLeftPullbackSndIso_hom_snd, hw, pullback.lift_snd]
  rw [heq]
  infer_instance

end S_AlgebraicGeometry_isClosedImmersion_pullbackLift_of_isClosedImmersion_pullbackLift_of_isPullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isClosedImmersion_pullbackLift_of_isClosedImmersion_pullbackLift_of_isPullback.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isClosedImmersion_pullbackLift_of_isClosedImmersion_pullbackLift_of_isPullback
    {G S : Scheme.{u}} (g : G ⟶ S)
    {R k L A : Type u} [CommRing R] [CommRing k] [CommRing L] [CommRing A] [Algebra R k] [Algebra R L]
    (sR : Spec (CommRingCat.of R) ⟶ S)

    (ι : Spec (CommRingCat.of L) ⟶ G)
    (h1 : ι ≫ g = Spec.map (CommRingCat.ofHom (algebraMap R L)) ≫ sR)
    (hcl : IsClosedImmersion (pullback.lift (f := g) (g := sR) ι (Spec.map (CommRingCat.ofHom (algebraMap R L))) h1))

    (s : Spec (CommRingCat.of k) ⟶ S) (hs : s = Spec.map (CommRingCat.ofHom (algebraMap R k)) ≫ sR)
    (a : L →+* A) (c : k →+* A)
    (hA : IsPullback (Spec.map (CommRingCat.ofHom a)) (Spec.map (CommRingCat.ofHom c))
      (Spec.map (CommRingCat.ofHom (algebraMap R L))) (Spec.map (CommRingCat.ofHom (algebraMap R k))))
    (hsq : (Spec.map (CommRingCat.ofHom a) ≫ ι) ≫ g = Spec.map (CommRingCat.ofHom c) ≫ s) :
    IsClosedImmersion (pullback.lift (f := g) (g := s) (Spec.map (CommRingCat.ofHom a) ≫ ι) (Spec.map (CommRingCat.ofHom c)) hsq) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isClosedImmersion_pullbackLift_of_isClosedImmersion_pullbackLift_of_isPullback.solution

end
