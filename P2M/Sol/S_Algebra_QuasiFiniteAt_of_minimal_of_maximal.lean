import Mathlib.Algebra.Category.CommAlgCat.FiniteType
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.ZariskisMainTheorem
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
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.MorphismProperty.Comma
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Algebraic.StronglyTranscendental
import Mathlib.RingTheory.Conductor
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.GoingDown
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.QuasiFinite.Polynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_QuasiFiniteAt_of_minimal_of_maximal

set_option autoImplicit false

namespace P2mKcZmtIsolated

variable {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]

theorem quasiFiniteAt_of_forall_eq [Algebra.FiniteType R S] (𝔮 : Ideal S) [𝔮.IsPrime]
    (hmin : ∀ P : Ideal S, P.IsPrime → P ≤ 𝔮 →
      P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S) → P = 𝔮)
    (hmax : ∀ P : Ideal S, P.IsPrime → 𝔮 ≤ P →
      P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S) → P = 𝔮) :
    Algebra.QuasiFiniteAt R 𝔮 := by
  classical
  let q : PrimeSpectrum S := ⟨𝔮, ‹_›⟩
  let p : PrimeSpectrum R := q.comap (algebraMap R S)
  have hq : q ∈ PrimeSpectrum.comap (algebraMap R S) ⁻¹' {p} := rfl

  let x : ↥(PrimeSpectrum.comap (algebraMap R S) ⁻¹' {p}) := ⟨q, hq⟩
  have hxmax : IsMax x := by
    rintro ⟨y, hy⟩ hxy
    have hy' : PrimeSpectrum.comap (algebraMap R S) y = p := hy
    have hle : 𝔮 ≤ y.asIdeal := hxy
    have hcomap : y.asIdeal.comap (algebraMap R S) = 𝔮.comap (algebraMap R S) :=
      congrArg PrimeSpectrum.asIdeal hy'
    have := hmax y.asIdeal y.2 hle hcomap
    change y ≤ q
    exact le_of_eq (PrimeSpectrum.ext this)
  have hxmin : IsMin x := by
    rintro ⟨y, hy⟩ hyx
    have hy' : PrimeSpectrum.comap (algebraMap R S) y = p := hy
    have hle : y.asIdeal ≤ 𝔮 := hyx
    have hcomap : y.asIdeal.comap (algebraMap R S) = 𝔮.comap (algebraMap R S) :=
      congrArg PrimeSpectrum.asIdeal hy'
    have := hmin y.asIdeal y.2 hle hcomap
    change q ≤ y
    exact le_of_eq (PrimeSpectrum.ext this.symm)
  refine Algebra.QuasiFiniteAt.of_isOpen_singleton_fiber q ?_
  let e := PrimeSpectrum.preimageHomeomorphFiber R S p
  rw [← e.isOpen_image, Set.image_singleton]
  haveI : IsNoetherianRing (p.asIdeal.Fiber S) :=
    Algebra.FiniteType.isNoetherianRing p.asIdeal.ResidueField _
  haveI : IsJacobsonRing (p.asIdeal.Fiber S) :=
    isJacobsonRing_of_finiteType (A := p.asIdeal.ResidueField)
  have hex : e x = PrimeSpectrum.preimageOrderIsoFiber R S p x := rfl
  have htfae :=
    (PrimeSpectrum.isOpen_singleton_tfae_of_isNoetherian_of_isJacobsonRing (e x)).out 0 2
  rw [htfae]
  refine ⟨?_, ?_⟩
  · rw [PrimeSpectrum.isClosed_singleton_iff_isMaximal, ← PrimeSpectrum.isMax_iff, hex,
      OrderIso.isMax_apply]
    exact hxmax
  · rw [PrimeSpectrum.stableUnderGeneralization_singleton, ← PrimeSpectrum.isMin_iff, hex,
      OrderIso.isMin_apply]
    exact hxmin

theorem quasiFiniteAt_of_minimal_of_maximal [Algebra.FiniteType R S] (𝔮 : Ideal S) [𝔮.IsPrime]
    (hmin : Minimal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮)
    (hmax : Maximal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮) :
    Algebra.QuasiFiniteAt R 𝔮 :=
  quasiFiniteAt_of_forall_eq 𝔮
    (fun _ hP hle hc => le_antisymm hle (hmin.2 ⟨hP, hc⟩ hle))
    (fun _ hP hle hc => le_antisymm (hmax.2 ⟨hP, hc⟩ hle) hle)

end P2mKcZmtIsolated

theorem solution
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.FiniteType R S]
    (𝔮 : Ideal S) [𝔮.IsPrime]
    (hmin : Minimal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮)
    (hmax : Maximal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮) :
    Algebra.QuasiFiniteAt R 𝔮 :=
  P2mKcZmtIsolated.quasiFiniteAt_of_minimal_of_maximal 𝔮 hmin hmax

end S_Algebra_QuasiFiniteAt_of_minimal_of_maximal
end P2MW

-- merged from Theorems/Thm_Algebra_QuasiFiniteAt_of_minimal_of_maximal.lean
section
theorem Algebra.QuasiFiniteAt.of_minimal_of_maximal
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.FiniteType R S]
    (𝔮 : Ideal S) [𝔮.IsPrime]
    (hmin : Minimal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮)
    (hmax : Maximal
      (fun P : Ideal S => P.IsPrime ∧ P.comap (algebraMap R S) = 𝔮.comap (algebraMap R S)) 𝔮) :
    Algebra.QuasiFiniteAt R 𝔮 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_QuasiFiniteAt_of_minimal_of_maximal.solution

end
