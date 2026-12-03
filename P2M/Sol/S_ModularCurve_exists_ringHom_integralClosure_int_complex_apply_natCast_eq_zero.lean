import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_exists_ringHom_integralClosure_int_complex_apply_natCast_eq_zero

set_option autoImplicit false

namespace P2mIntegralClosureRedHom

open Polynomial

theorem nonempty_ringHom_of_charP_of_integral (F : Type*) [Field F] (K : Type*) [Field K]
    [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP F p] [CharP K p]
    (hint : ∀ x : F, ∃ f : ℤ[X], f.Monic ∧ f.eval₂ (Int.castRingHom F) x = 0) :
    Nonempty (F →+* K) := by
  letI algF : Algebra (ZMod p) F := ZMod.algebra F p
  letI algK : Algebra (ZMod p) K := ZMod.algebra K p
  haveI : Algebra.IsIntegral (ZMod p) F := by
    refine ⟨fun x => ?_⟩
    obtain ⟨f, hfm, hf⟩ := hint x
    refine ⟨f.map (Int.castRingHom (ZMod p)), hfm.map _, ?_⟩
    rw [Polynomial.eval₂_map]
    have hcomp : (algebraMap (ZMod p) F).comp (Int.castRingHom (ZMod p)) = Int.castRingHom F :=
      RingHom.ext_int _ _
    rw [hcomp, hf]
  let ψ : F →ₐ[ZMod p] K := IsAlgClosed.lift
  exact ⟨ψ.toRingHom⟩

theorem span_natCast_int_isMaximal (p : ℕ) [hp : Fact p.Prime] :
    (Ideal.span {(p : ℤ)}).IsMaximal :=
  PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.mp hp.out).irreducible

theorem ker_algebraMap_int_integralClosure_le (I : Ideal ℤ) :
    RingHom.ker (algebraMap ℤ ↥(integralClosure ℤ ℂ)) ≤ I := by
  intro n hn
  rw [RingHom.mem_ker] at hn
  have h1 : ((algebraMap ℤ ↥(integralClosure ℤ ℂ) n : ↥(integralClosure ℤ ℂ)) : ℂ) = 0 := by
    rw [hn]; rfl
  have h3 : ((algebraMap ℤ ↥(integralClosure ℤ ℂ) n : ↥(integralClosure ℤ ℂ)) : ℂ) = (n : ℂ) := by
    simp
  rw [h3] at h1
  have : n = 0 := by exact_mod_cast h1
  subst this
  exact I.zero_mem

theorem exists_isMaximal_comap_eq (p : ℕ) [Fact p.Prime] :
    ∃ Q : Ideal ↥(integralClosure ℤ ℂ), Q.IsMaximal ∧
      Q.comap (algebraMap ℤ ↥(integralClosure ℤ ℂ)) = Ideal.span {(p : ℤ)} := by
  haveI := span_natCast_int_isMaximal p
  exact Ideal.exists_ideal_over_maximal_of_isIntegral (S := ↥(integralClosure ℤ ℂ))
    (Ideal.span {(p : ℤ)}) (ker_algebraMap_int_integralClosure_le _)

theorem nonempty_ringHom (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [hp : Fact p.Prime]
    [CharP K p] : Nonempty (↥(integralClosure ℤ ℂ) →+* K) := by
  obtain ⟨Q, hQmax, hQ⟩ := exists_isMaximal_comap_eq p

  letI : Field (↥(integralClosure ℤ ℂ) ⧸ Q) := Ideal.Quotient.field Q

  have hpQ : ((p : ↥(integralClosure ℤ ℂ))) ∈ Q := by
    have h1 : (p : ℤ) ∈ Q.comap (algebraMap ℤ ↥(integralClosure ℤ ℂ)) := by
      rw [hQ]; exact Ideal.mem_span_singleton_self _
    rw [Ideal.mem_comap] at h1
    simpa using h1

  have hp0 : ((p : ↥(integralClosure ℤ ℂ) ⧸ Q)) = 0 := by
    rw [← map_natCast (Ideal.Quotient.mk Q) p]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hpQ
  haveI hchar : CharP (↥(integralClosure ℤ ℂ) ⧸ Q) p :=
    (CharP.charP_iff_prime_eq_zero hp.out).mpr hp0

  have hint : ∀ x : ↥(integralClosure ℤ ℂ) ⧸ Q, ∃ f : ℤ[X], f.Monic ∧
      f.eval₂ (Int.castRingHom (↥(integralClosure ℤ ℂ) ⧸ Q)) x = 0 := by
    intro x
    obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective x
    have hy : IsIntegral ℤ y := Algebra.IsIntegral.isIntegral y
    obtain ⟨f, hfm, hf⟩ := hy
    refine ⟨f, hfm, ?_⟩
    have hcomp : Int.castRingHom (↥(integralClosure ℤ ℂ) ⧸ Q)
        = (Ideal.Quotient.mk Q).comp (algebraMap ℤ ↥(integralClosure ℤ ℂ)) :=
      RingHom.ext_int _ _
    rw [hcomp, ← Polynomial.hom_eval₂, hf, map_zero]
  obtain ⟨ψ⟩ := nonempty_ringHom_of_charP_of_integral (↥(integralClosure ℤ ℂ) ⧸ Q) K p hint
  exact ⟨ψ.comp (Ideal.Quotient.mk Q)⟩

end P2mIntegralClosureRedHom

theorem solution
    (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP K p] :
    ∃ φ : ↥(integralClosure ℤ ℂ) →+* K, φ (p : ↥(integralClosure ℤ ℂ)) = 0 := by
  obtain ⟨φ⟩ := P2mIntegralClosureRedHom.nonempty_ringHom K p
  exact ⟨φ, by rw [map_natCast]; exact CharP.cast_eq_zero K p⟩

end S_ModularCurve_exists_ringHom_integralClosure_int_complex_apply_natCast_eq_zero
end P2MW

-- merged from Theorems/Thm_ModularCurve_exists_ringHom_integralClosure_int_complex_apply_natCast_eq_zero.lean
section
set_option autoImplicit false

theorem ModularCurve.exists_ringHom_integralClosure_int_complex_apply_natCast_eq_zero
    (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP K p] :
    ∃ φ : ↥(integralClosure ℤ ℂ) →+* K, φ (p : ↥(integralClosure ℤ ℂ)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_ringHom_integralClosure_int_complex_apply_natCast_eq_zero.solution

end
