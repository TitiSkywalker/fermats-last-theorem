import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subring_exists_valuationSubring_mem_maximalIdeal_iff_apply_eq_zero

set_option autoImplicit false

theorem solution
    (K Kbar : Type) [Field K] [Field Kbar] [Algebra K Kbar] (B : Subring K)
    (Ω : Type) [Field Ω] (ψ : ↥B →+* Ω) :
    ∃ (O : ValuationSubring Kbar) (hB : ∀ b : ↥B, algebraMap K Kbar (b : K) ∈ O),
      ∀ b : ↥B, (⟨algebraMap K Kbar (b : K), hB b⟩ : ↥O) ∈ IsLocalRing.maximalIdeal ↥O ↔ ψ b = 0 := by
  classical
  set p : Ideal ↥B := RingHom.ker ψ with hp
  haveI hprime : p.IsPrime := RingHom.ker_isPrime ψ

  set g : ↥B →+* Kbar := (algebraMap K Kbar).comp B.subtype with hg
  have hgapp : ∀ b : ↥B, g b = algebraMap K Kbar (b : K) := fun b => rfl
  have hgunit : ∀ y : ↥p.primeCompl, IsUnit (g (y : ↥B)) := by
    intro y
    rw [isUnit_iff_ne_zero, hgapp, map_ne_zero_iff _ (algebraMap K Kbar).injective]
    intro hy0
    have hy : (y : ↥B) ∉ p := y.2
    apply hy
    show (y : ↥B) ∈ RingHom.ker ψ
    rw [RingHom.mem_ker, show (y : ↥B) = 0 from Subtype.ext hy0, map_zero]
  set f : Localization.AtPrime p →+* Kbar := IsLocalization.lift (M := p.primeCompl) hgunit with hf
  have hfalg : ∀ b : ↥B, f (algebraMap ↥B (Localization.AtPrime p) b) = algebraMap K Kbar (b : K) :=
    fun b => IsLocalization.lift_eq hgunit b

  obtain ⟨O, hO, hloc⟩ := IsLocalRing.exists_factor_valuationRing f
  have hB : ∀ b : ↥B, algebraMap K Kbar (b : K) ∈ O := by
    intro b
    rw [← hfalg, ← ValuationSubring.mem_toSubring]
    exact hO _
  refine ⟨O, hB, fun b => ?_⟩

  have hel : (⟨algebraMap K Kbar (b : K), hB b⟩ : ↥O) =
      ⟨(f.codRestrict O.toSubring hO) (algebraMap ↥B (Localization.AtPrime p) b), (hO _)⟩ := by
    apply Subtype.ext
    show algebraMap K Kbar (b : K) = f (algebraMap ↥B (Localization.AtPrime p) b)
    rw [hfalg]
  constructor
  ·
    intro hm
    by_contra hb
    have hbp : b ∈ p.primeCompl := (fun hb' => hb ((RingHom.mem_ker).mp hb') : b ∉ p)
    have hu : IsUnit (algebraMap ↥B (Localization.AtPrime p) b) :=
      (IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime p) p b).mpr hbp
    have hu' : IsUnit ((f.codRestrict O.toSubring hO) (algebraMap ↥B (Localization.AtPrime p) b)) := hu.map _
    have hu'' : IsUnit (⟨algebraMap K Kbar (b : K), hB b⟩ : ↥O) := by
      rw [hel]; exact hu'
    exact (IsLocalRing.mem_maximalIdeal _).mp hm hu''
  ·
    intro hb
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have hnot : ¬ IsUnit (algebraMap ↥B (Localization.AtPrime p) b) := by
      rw [IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime p) p b]
      intro hbp; exact (hbp : b ∉ p) ((RingHom.mem_ker).mpr hb)
    apply hnot
    apply hloc.map_nonunit
    rw [hel] at hu
    exact hu

end S_Subring_exists_valuationSubring_mem_maximalIdeal_iff_apply_eq_zero
end P2MW

-- merged from Theorems/Thm_Subring_exists_valuationSubring_mem_maximalIdeal_iff_apply_eq_zero.lean
section
set_option autoImplicit false

theorem Subring.exists_valuationSubring_mem_maximalIdeal_iff_apply_eq_zero
    (K Kbar : Type) [Field K] [Field Kbar] [Algebra K Kbar] (B : Subring K)
    (Ω : Type) [Field Ω] (ψ : ↥B →+* Ω) :
    ∃ (O : ValuationSubring Kbar) (hB : ∀ b : ↥B, algebraMap K Kbar (b : K) ∈ O),
      ∀ b : ↥B, (⟨algebraMap K Kbar (b : K), hB b⟩ : ↥O) ∈ IsLocalRing.maximalIdeal ↥O ↔ ψ b = 0 := by p2m_exact_reverting @_root_.P2MW.S_Subring_exists_valuationSubring_mem_maximalIdeal_iff_apply_eq_zero.solution

end
