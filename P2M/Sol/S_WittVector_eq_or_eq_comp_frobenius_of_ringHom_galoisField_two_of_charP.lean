import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Complete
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP

set_option autoImplicit false

universe u

namespace FrobAmbiguity

open WittVector

variable (p : ℕ) [hp : Fact p.Prime]

local notation "𝔽" => GaloisField p 2
local notation "𝕎" => WittVector p (GaloisField p 2)

theorem exists_factor (K : Type u) [Field K] [CharP K p] (a : 𝕎 →+* K) :
    ∃ abar : 𝔽 →+* K, a = abar.comp (constantCoeff : 𝕎 →+* 𝔽) := by
  have hker : Ideal.span {(p : 𝕎)} ≤ RingHom.ker a := by
    rw [Ideal.span_le]
    intro x hx
    rw [Set.mem_singleton_iff] at hx
    subst hx
    rw [SetLike.mem_coe, RingHom.mem_ker, map_natCast, CharP.cast_eq_zero]
  let abar₀ : 𝕎 ⧸ Ideal.span {(p : 𝕎)} →+* K := Ideal.Quotient.lift _ a (fun x hx => hker hx)
  refine ⟨abar₀.comp (quotientPEquiv (p := p) (k := 𝔽)).symm.toRingHom, ?_⟩
  ext x
  have hx : (quotientPEquiv (p := p) (k := 𝔽)).symm (constantCoeff x) = Ideal.Quotient.mk _ x := by
    apply (quotientPEquiv (p := p) (k := 𝔽)).injective
    rw [RingEquiv.apply_symm_apply]
    rfl
  show a x = abar₀ ((quotientPEquiv (p := p) (k := 𝔽)).symm (constantCoeff x))
  rw [hx]
  rfl

theorem eq_or_eq_comp_frobenius_field (K : Type u) [Field K] [CharP K p] (a b : 𝔽 →+* K) :
    a = b ∨ a = b.comp (frobenius 𝔽 p) := by
  letI : Algebra (ZMod p) K := ZMod.algebra K p
  letI algFK : Algebra 𝔽 K := b.toAlgebra
  haveI : IsScalarTower (ZMod p) 𝔽 K := by
    refine IsScalarTower.of_algebraMap_eq (fun x => ?_)
    have h : (algebraMap 𝔽 K).comp (algebraMap (ZMod p) 𝔽) = algebraMap (ZMod p) K := Subsingleton.elim _ _
    exact (RingHom.congr_fun h x).symm

  let a' : 𝔽 →ₐ[ZMod p] K :=
    { toRingHom := a
      commutes' := fun x => by
        have h : a.comp (algebraMap (ZMod p) 𝔽) = algebraMap (ZMod p) K := Subsingleton.elim _ _
        exact RingHom.congr_fun h x }

  let g : 𝔽 →ₐ[ZMod p] 𝔽 := a'.restrictNormal 𝔽
  have hg : ∀ x, b (g x) = a x := fun x => by
    have := AlgHom.restrictNormal_commutes a' 𝔽 x
    rw [Algebra.algebraMap_self, RingHom.id_apply] at this
    exact this

  haveI : Fintype (ZMod p) := ZMod.fintype p
  obtain ⟨⟨n, hn⟩, hgn⟩ := (FiniteField.bijective_frobeniusAlgHom_pow (ZMod p) 𝔽).2 g
  rw [GaloisField.finrank p (n := 2) two_ne_zero] at hn
  have hfrob : ∀ x : 𝔽, FiniteField.frobeniusAlgHom (ZMod p) 𝔽 x = x ^ p := fun x => by
    rw [FiniteField.coe_frobeniusAlgHom, ZMod.card]
  interval_cases n
  · left
    ext x
    rw [← hg x, ← hgn]
    simp
  · right
    ext x
    rw [← hg x, ← hgn]
    simp only [pow_one, RingHom.coe_comp, Function.comp_apply, frobenius_def]
    rw [hfrob]

theorem main (K : Type u) [Field K] [CharP K p] (a b : 𝕎 →+* K) :
    a = b ∨ a = b.comp (WittVector.frobenius : 𝕎 →+* 𝕎) := by
  obtain ⟨abar, ha⟩ := exists_factor p K a
  obtain ⟨bbar, hb⟩ := exists_factor p K b
  rcases eq_or_eq_comp_frobenius_field p K abar bbar with h | h
  · left; rw [ha, hb, h]
  · right
    rw [ha, hb, h]
    ext x
    simp only [RingHom.coe_comp, Function.comp_apply, frobenius_def]
    congr 1
    show (constantCoeff x) ^ p = constantCoeff (WittVector.frobenius x)
    simp [WittVector.constantCoeff_apply, WittVector.coeff_frobenius_charP]

end FrobAmbiguity

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [CharP K p]
    (a b : WittVector p (GaloisField p 2) →+* K) :
    a = b ∨
      a = b.comp (WittVector.frobenius : WittVector p (GaloisField p 2) →+* WittVector p (GaloisField p 2)) :=
  FrobAmbiguity.main p K a b

end S_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP
end P2MW

-- merged from Theorems/Thm_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP.lean
section
set_option autoImplicit false

universe u

theorem WittVector.eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP
    (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [CharP K p]
    (a b : WittVector p (GaloisField p 2) →+* K) :
    a = b ∨
      a = b.comp (WittVector.frobenius : WittVector p (GaloisField p 2) →+* WittVector p (GaloisField p 2)) := by p2m_exact_reverting @_root_.P2MW.S_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP.solution

end
