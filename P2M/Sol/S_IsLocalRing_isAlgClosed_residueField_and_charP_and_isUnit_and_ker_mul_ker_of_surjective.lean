import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_isAlgClosed_residueField_and_charP_and_isUnit_and_ker_mul_ker_of_surjective

set_option autoImplicit false

open IsLocalRing

universe u

theorem solution
    {B B' : Type u} [CommRing B] [IsLocalRing B] [CommRing B'] [IsLocalRing B']
    (σ : B' →+* B) (hσ : Function.Surjective σ) (hsmall : RingHom.ker σ * maximalIdeal B' = ⊥)
    (p : ℕ) [Fact p.Prime] [CharP (ResidueField B) p] [IsAlgClosed (ResidueField B)]
    (q q' : ℕ) [Fact q.Prime] [Fact q'.Prime] (hpq : p ≠ q) (hpq' : p ≠ q') :
    IsAlgClosed (ResidueField B') ∧ CharP (ResidueField B') p ∧
      IsUnit ((q * q' : ℕ) : B') ∧ RingHom.ker σ * RingHom.ker σ = ⊥ := by
  haveI : IsLocalHom σ := IsLocalHom.of_surjective σ hσ

  let ρ : ResidueField B' →+* ResidueField B := ResidueField.map σ
  have hρsurj : Function.Surjective ρ := by
    intro y
    obtain ⟨b, rfl⟩ := residue_surjective y
    obtain ⟨b', rfl⟩ := hσ b
    exact ⟨residue B' b', rfl⟩
  have hρbij : Function.Bijective ρ := ⟨ρ.injective, hρsurj⟩
  let e : ResidueField B' ≃+* ResidueField B := RingEquiv.ofBijective ρ hρbij
  have hchar : CharP (ResidueField B') p := (RingHom.charP_iff_charP ρ p).mpr inferInstance
  refine ⟨IsAlgClosed.of_ringEquiv (ResidueField B) (ResidueField B') e.symm, hchar, ?_, ?_⟩
  ·
    haveI := hchar
    rw [← residue_ne_zero_iff_isUnit, map_natCast, Nat.cast_mul]
    have hq : ((q : ℕ) : ResidueField B') ≠ 0 := by
      rw [Ne, CharP.cast_eq_zero_iff (ResidueField B') p q]
      exact fun h => hpq ((Nat.prime_dvd_prime_iff_eq (Fact.out) (Fact.out)).mp h)
    have hq' : ((q' : ℕ) : ResidueField B') ≠ 0 := by
      rw [Ne, CharP.cast_eq_zero_iff (ResidueField B') p q']
      exact fun h => hpq' ((Nat.prime_dvd_prime_iff_eq (Fact.out) (Fact.out)).mp h)
    exact mul_ne_zero hq hq'
  ·
    have hle : RingHom.ker σ ≤ maximalIdeal B' := le_maximalIdeal (RingHom.ker_ne_top σ)
    refine le_bot_iff.mp ?_
    calc RingHom.ker σ * RingHom.ker σ ≤ RingHom.ker σ * maximalIdeal B' := Ideal.mul_mono_right hle
      _ = ⊥ := hsmall

end S_IsLocalRing_isAlgClosed_residueField_and_charP_and_isUnit_and_ker_mul_ker_of_surjective
end P2MW

-- merged from Theorems/Thm_IsLocalRing_isAlgClosed_residueField_and_charP_and_isUnit_and_ker_mul_ker_of_surjective.lean
section
set_option autoImplicit false

open IsLocalRing

universe u

theorem IsLocalRing.isAlgClosed_residueField_and_charP_and_isUnit_and_ker_mul_ker_of_surjective
    {B B' : Type u} [CommRing B] [IsLocalRing B] [CommRing B'] [IsLocalRing B']
    (σ : B' →+* B) (hσ : Function.Surjective σ) (hsmall : RingHom.ker σ * maximalIdeal B' = ⊥)
    (p : ℕ) [Fact p.Prime] [CharP (ResidueField B) p] [IsAlgClosed (ResidueField B)]
    (q q' : ℕ) [Fact q.Prime] [Fact q'.Prime] (hpq : p ≠ q) (hpq' : p ≠ q') :
    IsAlgClosed (ResidueField B') ∧ CharP (ResidueField B') p ∧
      IsUnit ((q * q' : ℕ) : B') ∧ RingHom.ker σ * RingHom.ker σ = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isAlgClosed_residueField_and_charP_and_isUnit_and_ker_mul_ker_of_surjective.solution

end
