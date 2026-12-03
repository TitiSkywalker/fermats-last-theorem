import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.TrivSqZeroExt.Ideal
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_snd_apply_eq_zero_of_mem_minimalPrimes_of_isMaximal

set_option autoImplicit false

theorem solution
    (L : Type) [Field L] [CharZero L] (R : Type) [CommRing R] [Algebra L R] [IsReduced R]
    (𝔭 : Ideal R) (h𝔭 : 𝔭 ∈ (⊥ : Ideal R).minimalPrimes) (h𝔭' : 𝔭.IsMaximal)
    [Module.Finite L (R ⧸ 𝔭)]
    (K : Type) [Field K] [Algebra L K]
    (φ : R →ₐ[L] DualNumber K)
    (hφ : RingHom.ker ((TrivSqZeroExt.fstHom L K K).comp φ).toRingHom = 𝔭) :
    ∀ r : R, (φ r).snd = 0 := by
  classical
  haveI h𝔭p : 𝔭.IsPrime := h𝔭.1.1

  have hfst : ∀ r : R, (φ r).fst = 0 ↔ r ∈ 𝔭 := by
    intro r
    rw [← hφ, RingHom.mem_ker]
    rfl
  have hkill : ∀ p ∈ 𝔭, φ p = 0 := by
    intro p hp

    have hrad := IsLocalization.AtPrime.radical_map_of_mem_minimalPrimes (A := Localization.AtPrime 𝔭) 𝔭 ⊥ h𝔭
    have hmem : algebraMap R (Localization.AtPrime 𝔭) p ∈ (Ideal.map (algebraMap R (Localization.AtPrime 𝔭)) ⊥).radical := by
      rw [hrad]; exact Ideal.mem_map_of_mem _ hp
    rw [Ideal.map_bot] at hmem
    obtain ⟨n, hn⟩ := hmem
    rw [Ideal.mem_bot] at hn
    have hnil : IsNilpotent (algebraMap R (Localization.AtPrime 𝔭) p) := ⟨n, hn⟩
    have h0 : algebraMap R (Localization.AtPrime 𝔭) p = 0 := hnil.eq_zero
    obtain ⟨⟨s, hs⟩, hsp⟩ := (IsLocalization.map_eq_zero_iff 𝔭.primeCompl (Localization.AtPrime 𝔭) p).mp h0

    have hs' : (φ s).fst ≠ 0 := fun h => hs ((hfst s).mp h)
    have hprod : φ s * φ p = 0 := by rw [← map_mul, hsp, map_zero]
    have h1 : (φ p).fst = 0 := by
      have := congrArg TrivSqZeroExt.fst hprod
      rw [TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_zero] at this
      exact (mul_eq_zero.mp this).resolve_left hs'
    have h2 : (φ p).snd = 0 := by
      have := congrArg TrivSqZeroExt.snd hprod
      rw [DualNumber.snd_mul, h1, mul_zero, add_zero, TrivSqZeroExt.snd_zero] at this
      exact (mul_eq_zero.mp this).resolve_left hs'
    exact TrivSqZeroExt.ext h1 h2

  haveI : 𝔭.IsMaximal := h𝔭'
  letI : Field (R ⧸ 𝔭) := Ideal.Quotient.field 𝔭
  let φ' : (R ⧸ 𝔭) →ₐ[L] DualNumber K := Ideal.Quotient.liftₐ 𝔭 φ hkill
  have hφ' : ∀ r : R, φ' (Ideal.Quotient.mk 𝔭 r) = φ r := fun r => rfl
  haveI : Algebra.IsIntegral L (R ⧸ 𝔭) := Algebra.IsIntegral.of_finite L (R ⧸ 𝔭)
  haveI : Algebra.IsSeparable L (R ⧸ 𝔭) := Algebra.IsSeparable.of_integral L (R ⧸ 𝔭)
  haveI : Algebra.FormallyUnramified L (R ⧸ 𝔭) := Algebra.FormallyUnramified.of_isSeparable L (R ⧸ 𝔭)

  let I : Ideal (DualNumber K) := TrivSqZeroExt.kerIdeal K K
  have hI : IsNilpotent I := ⟨2, TrivSqZeroExt.kerIdeal_sq K K⟩
  let g₂ : (R ⧸ 𝔭) →ₐ[L] DualNumber K :=
    (TrivSqZeroExt.inlAlgHom L K K).comp ((TrivSqZeroExt.fstHom L K K).comp φ')
  have hg₂ : ∀ x, g₂ x = TrivSqZeroExt.inl (φ' x).fst := fun x => rfl
  have heq : φ' = g₂ := by
    refine Algebra.FormallyUnramified.ext I hI (fun x => ?_)
    rw [Ideal.Quotient.eq, hg₂]
    show φ' x - TrivSqZeroExt.inl (φ' x).fst ∈ RingHom.ker (TrivSqZeroExt.fstHom K K K)
    rw [RingHom.mem_ker, map_sub]
    show (φ' x).fst - (TrivSqZeroExt.inl (φ' x).fst : DualNumber K).fst = 0
    rw [TrivSqZeroExt.fst_inl, sub_self]

  intro r
  rw [← hφ', heq, hg₂, TrivSqZeroExt.snd_inl]

end S_Ideal_snd_apply_eq_zero_of_mem_minimalPrimes_of_isMaximal
end P2MW

-- merged from Theorems/Thm_Ideal_snd_apply_eq_zero_of_mem_minimalPrimes_of_isMaximal.lean
section
set_option autoImplicit false

theorem Ideal.snd_apply_eq_zero_of_mem_minimalPrimes_of_isMaximal
    (L : Type) [Field L] [CharZero L] (R : Type) [CommRing R] [Algebra L R] [IsReduced R]
    (𝔭 : Ideal R) (h𝔭 : 𝔭 ∈ (⊥ : Ideal R).minimalPrimes) (h𝔭' : 𝔭.IsMaximal)
    [Module.Finite L (R ⧸ 𝔭)]
    (K : Type) [Field K] [Algebra L K]
    (φ : R →ₐ[L] DualNumber K)
    (hφ : RingHom.ker ((TrivSqZeroExt.fstHom L K K).comp φ).toRingHom = 𝔭) :
    ∀ r : R, (φ r).snd = 0 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_snd_apply_eq_zero_of_mem_minimalPrimes_of_isMaximal.solution

end
