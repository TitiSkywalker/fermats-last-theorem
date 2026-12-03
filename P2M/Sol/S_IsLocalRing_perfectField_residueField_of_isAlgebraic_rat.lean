import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_perfectField_residueField_of_isAlgebraic_rat

set_option autoImplicit false

open Polynomial in
theorem solution
    (L₀ : Type) [Field L₀] [CharZero L₀] [Algebra.IsAlgebraic ℚ L₀]
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsLocalRing A₀] [Algebra A₀ L₀]
    (hinj : Function.Injective (algebraMap A₀ L₀))
    (p : ℕ) [Fact p.Prime] (hp : (p : A₀) ∈ IsLocalRing.maximalIdeal A₀) :
    PerfectField (IsLocalRing.ResidueField A₀) := by
  classical
  have hpκ : ((p : ℕ) : IsLocalRing.ResidueField A₀) = 0 := by
    have : IsLocalRing.residue A₀ (p : A₀) = 0 := by
      rwa [← RingHom.mem_ker, IsLocalRing.ker_residue]
    simpa using this
  haveI : CharP (IsLocalRing.ResidueField A₀) p :=
    (CharP.charP_iff_prime_eq_zero (Fact.out : p.Prime)).mpr hpκ
  letI : Algebra (ZMod p) (IsLocalRing.ResidueField A₀) := ZMod.algebra _ p
  haveI : Algebra.IsAlgebraic (ZMod p) (IsLocalRing.ResidueField A₀) := by
    refine ⟨fun x => ?_⟩
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective x
    have haL : IsAlgebraic ℚ (algebraMap A₀ L₀ a) := Algebra.IsAlgebraic.isAlgebraic _
    have haZ : IsAlgebraic ℤ (algebraMap A₀ L₀ a) := (IsFractionRing.isAlgebraic_iff ℤ ℚ L₀).mpr haL
    obtain ⟨f, hf0, hf⟩ := haZ
    set g : ℤ[X] := f.primPart with hg
    have hgprim : g.IsPrimitive := f.isPrimitive_primPart

    have heval : ∀ {S T : Type} [CommRing S] [CommRing T] (φ : S →+* T) (s : S) (r : ℤ[X]),
        φ (aeval s r) = aeval (φ s) r := by
      intro S T _ _ φ s r
      rw [aeval_def, aeval_def, hom_eval₂]
      congr 1
      ext n
      simp
    have hgL : aeval (algebraMap A₀ L₀ a) g = 0 := by
      have h1 : aeval (algebraMap A₀ L₀ a) f = algebraMap ℤ L₀ f.content * aeval (algebraMap A₀ L₀ a) g := by
        conv_lhs => rw [f.eq_C_content_mul_primPart]
        rw [map_mul, aeval_C]
      rw [hf] at h1
      have hc : (algebraMap ℤ L₀ f.content) ≠ 0 := by
        rw [ne_eq, map_eq_zero_iff _ (algebraMap ℤ L₀).injective_int, content_eq_zero_iff]
        exact hf0
      exact (mul_eq_zero.mp h1.symm).resolve_left hc
    have hgA : aeval a g = 0 := by
      apply hinj
      rw [heval, hgL, map_zero]
    have hgκ : aeval (IsLocalRing.residue A₀ a) g = 0 := by
      have h := heval (IsLocalRing.residue A₀) a g
      rw [hgA, map_zero] at h
      exact h.symm

    have hgp : g.map (Int.castRingHom (ZMod p)) ≠ 0 := by
      intro h0
      have hdvd : C (p : ℤ) ∣ g := by
        rw [C_dvd_iff_dvd_coeff]
        intro i
        have : ((g.coeff i : ℤ) : ZMod p) = 0 := by
          have := congrArg (fun r => r.coeff i) h0
          simpa [coeff_map] using this
        exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp this
      have hu := (isPrimitive_iff_isUnit_of_C_dvd.mp hgprim) (p : ℤ) hdvd
      rw [Int.isUnit_iff_natAbs_eq, Int.natAbs_natCast] at hu
      exact (Fact.out : p.Prime).one_lt.ne' hu
    refine ⟨g.map (Int.castRingHom (ZMod p)), hgp, ?_⟩
    rw [aeval_def, eval₂_map,
      RingHom.ext_int ((algebraMap (ZMod p) (IsLocalRing.ResidueField A₀)).comp (Int.castRingHom (ZMod p)))
        (algebraMap ℤ (IsLocalRing.ResidueField A₀)), ← aeval_def]
    exact hgκ
  exact Algebra.IsAlgebraic.perfectField (K := ZMod p)

end S_IsLocalRing_perfectField_residueField_of_isAlgebraic_rat
end P2MW

-- merged from Theorems/Thm_IsLocalRing_perfectField_residueField_of_isAlgebraic_rat.lean
section
set_option autoImplicit false

theorem IsLocalRing.perfectField_residueField_of_isAlgebraic_rat
    (L₀ : Type) [Field L₀] [CharZero L₀] [Algebra.IsAlgebraic ℚ L₀]
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsLocalRing A₀] [Algebra A₀ L₀]
    (hinj : Function.Injective (algebraMap A₀ L₀))
    (p : ℕ) [Fact p.Prime] (hp : (p : A₀) ∈ IsLocalRing.maximalIdeal A₀) :
    PerfectField (IsLocalRing.ResidueField A₀) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_perfectField_residueField_of_isAlgebraic_rat.solution

end
