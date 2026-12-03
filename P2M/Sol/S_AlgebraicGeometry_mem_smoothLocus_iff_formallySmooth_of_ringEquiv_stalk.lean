import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    {R : Type} [CommRing R] {X : Scheme.{0}} (f : X ⟶ Spec (CommRingCat.of R)) [LocallyOfFinitePresentation f]
    (x : X) {S : Type} [CommRing S] [Algebra R S] (e : X.presheaf.stalk x ≃+* S)
    (he : ∀ r : R, e ((X.presheaf.germ ⊤ x trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) =
      algebraMap R S r) :
    x ∈ f.smoothLocus ↔ Algebra.FormallySmooth R S := by
  classical
  set p : PrimeSpectrum R := f.base x with hp

  letI algRp : Algebra R ((Spec (CommRingCat.of R)).presheaf.stalk p) := StructureSheaf.stalkAlgebra R p
  haveI : IsLocalization.AtPrime ((Spec (CommRingCat.of R)).presheaf.stalk p) p.asIdeal :=
    StructureSheaf.IsLocalization.to_stalk R p
  letI algT : Algebra ((Spec (CommRingCat.of R)).presheaf.stalk p) (X.presheaf.stalk x) := (f.stalkMap x).hom.toAlgebra

  let c : R →+* X.presheaf.stalk x :=
    (X.presheaf.germ ⊤ x trivial).hom.comp (f.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom)
  letI algRT : Algebra R (X.presheaf.stalk x) := c.toAlgebra
  have hchain : ∀ r : R, (f.stalkMap x).hom (algebraMap R ((Spec (CommRingCat.of R)).presheaf.stalk p) r) = c r := by
    intro r
    have h1 : algebraMap R ((Spec (CommRingCat.of R)).presheaf.stalk p) r =
        ((Spec (CommRingCat.of R)).presheaf.germ ⊤ (f.base x) trivial).hom
          ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r) := rfl
    rw [h1, Scheme.Hom.germ_stalkMap_apply]
    rfl
  haveI : IsScalarTower R ((Spec (CommRingCat.of R)).presheaf.stalk p) (X.presheaf.stalk x) :=
    IsScalarTower.of_algebraMap_eq fun r => (hchain r).symm

  letI algS' : Algebra R S := inferInstance
  let eA : X.presheaf.stalk x ≃ₐ[R] S := AlgEquiv.ofRingEquiv (f := e) (fun r => he r)
  have key : (f.stalkMap x).hom.FormallySmooth ↔
      Algebra.FormallySmooth ((Spec (CommRingCat.of R)).presheaf.stalk p) (X.presheaf.stalk x) :=
    RingHom.formallySmooth_algebraMap
  rw [Scheme.Hom.mem_smoothLocus, key]
  constructor
  · intro h
    haveI := h
    haveI : Algebra.FormallySmooth R ((Spec (CommRingCat.of R)).presheaf.stalk p) :=
      Algebra.FormallySmooth.of_isLocalization p.asIdeal.primeCompl
    haveI : Algebra.FormallySmooth R (X.presheaf.stalk x) :=
      Algebra.FormallySmooth.comp R ((Spec (CommRingCat.of R)).presheaf.stalk p) (X.presheaf.stalk x)
    exact Algebra.FormallySmooth.of_equiv eA
  · intro h
    haveI := h
    haveI : Algebra.FormallySmooth R (X.presheaf.stalk x) := Algebra.FormallySmooth.of_equiv eA.symm
    exact Algebra.FormallySmooth.localization_base p.asIdeal.primeCompl

end S_AlgebraicGeometry_mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk
    {R : Type} [CommRing R] {X : Scheme.{0}} (f : X ⟶ Spec (CommRingCat.of R)) [LocallyOfFinitePresentation f]
    (x : X) {S : Type} [CommRing S] [Algebra R S] (e : X.presheaf.stalk x ≃+* S)
    (he : ∀ r : R, e ((X.presheaf.germ ⊤ x trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) =
      algebraMap R S r) :
    x ∈ f.smoothLocus ↔ Algebra.FormallySmooth R S := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_mem_smoothLocus_iff_formallySmooth_of_ringEquiv_stalk.solution

end
