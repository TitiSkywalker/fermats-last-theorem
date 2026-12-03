import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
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
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_exists_pow_maximalIdeal_smul_top_baseChange_eq_bot_of_isFiniteLength_of_isPrime

set_option autoImplicit false

universe u v w

open TensorProduct

theorem solution
    (S : Type u) [CommRing S] (H : Type v) [AddCommGroup H] [Module S H] (hH : IsFiniteLength S H)
    (𝔭 : Ideal S) [𝔭.IsPrime]
    (B : Type w) [CommRing B] [Algebra S B] [IsLocalization.AtPrime B 𝔭] [IsLocalRing B] :
    ∃ n : ℕ, IsLocalRing.maximalIdeal B ^ n • (⊤ : Submodule B (B ⊗[S] H)) = ⊥ := by
  classical
  obtain ⟨hNoeth, hArt⟩ := isFiniteLength_iff_isNoetherian_isArtinian.mp hH

  obtain ⟨N0, hN0mem, hN0min⟩ := IsArtinian.set_has_minimal (R := S) (M := H)
    (Set.range fun n : ℕ => (𝔭 ^ n • ⊤ : Submodule S H)) ⟨_, 0, rfl⟩
  obtain ⟨n, rfl⟩ := hN0mem
  have hle : (𝔭 ^ (n + 1) • ⊤ : Submodule S H) ≤ 𝔭 ^ n • ⊤ :=
    Submodule.smul_mono_left (Ideal.pow_le_pow_right (Nat.le_succ n))
  have hstab : (𝔭 ^ (n + 1) • ⊤ : Submodule S H) = 𝔭 ^ n • ⊤ := by
    by_contra hne
    exact hN0min _ ⟨n + 1, rfl⟩ (lt_of_le_of_ne hle hne)

  set N : Submodule S H := 𝔭 ^ n • ⊤ with hN
  have hNle : N ≤ 𝔭 • N := by
    rw [hN, ← Submodule.mul_smul, ← pow_succ', hstab]
  have hNfg : N.FG := (isNoetherian_def.mp hNoeth) N
  obtain ⟨r, hr1, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul 𝔭 N hNfg hNle
  have hrp : r ∉ 𝔭 := by
    intro h
    have : (1 : S) ∈ 𝔭 := by
      have := 𝔭.sub_mem h hr1
      rwa [sub_sub_cancel] at this
    exact Ideal.IsPrime.ne_top' ((Ideal.eq_top_iff_one 𝔭).mpr this)
  have hunit : IsUnit (algebraMap S B r) := IsLocalization.map_units B (⟨r, hrp⟩ : 𝔭.primeCompl)
  obtain ⟨u, hu⟩ := hunit
  refine ⟨n, ?_⟩

  have key : ∀ a : S, a ∈ 𝔭 ^ n → ∀ t : B ⊗[S] H, algebraMap S B a • t = 0 := by
    intro a ha t
    induction t using TensorProduct.induction_on with
    | zero => exact smul_zero _
    | add x y hx hy => rw [smul_add, hx, hy, add_zero]
    | tmul b h =>
      have hah : r • (a • h) = 0 := hr _ (Submodule.smul_mem_smul ha Submodule.mem_top)
      have hb : r • (b * ↑u⁻¹) = b := by
        rw [Algebra.smul_def, ← hu, mul_comm, mul_assoc, Units.inv_mul, mul_one]
      calc algebraMap S B a • (b ⊗ₜ[S] h) = (algebraMap S B a * b) ⊗ₜ[S] h := by
            rw [TensorProduct.smul_tmul', smul_eq_mul]
        _ = (a • b) ⊗ₜ[S] h := by rw [Algebra.smul_def]
        _ = b ⊗ₜ[S] (a • h) := TensorProduct.smul_tmul a b h
        _ = (r • (b * ↑u⁻¹)) ⊗ₜ[S] (a • h) := by rw [hb]
        _ = (b * ↑u⁻¹) ⊗ₜ[S] (r • (a • h)) := TensorProduct.smul_tmul r _ _
        _ = 0 := by rw [hah, TensorProduct.tmul_zero]
  rw [← IsLocalization.AtPrime.map_eq_maximalIdeal 𝔭 B, ← Ideal.map_pow, eq_bot_iff]
  refine Submodule.smul_le.mpr fun x hx t _ => ?_
  rw [Submodule.mem_bot]
  simp only [Ideal.map, Ideal.span] at hx
  induction hx using Submodule.span_induction with
  | mem x hx' => obtain ⟨a, ha, rfl⟩ := hx'; exact key a ha t
  | zero => exact zero_smul _ _
  | add x y _ _ hx hy => rw [add_smul, hx, hy, add_zero]
  | smul c x _ hx => rw [smul_eq_mul, mul_smul, hx, smul_zero]

end S_Module_exists_pow_maximalIdeal_smul_top_baseChange_eq_bot_of_isFiniteLength_of_isPrime
end P2MW

-- merged from Theorems/Thm_Module_exists_pow_maximalIdeal_smul_top_baseChange_eq_bot_of_isFiniteLength_of_isPrime.lean
section
set_option autoImplicit false

universe u v w

open TensorProduct

theorem Module.exists_pow_maximalIdeal_smul_top_baseChange_eq_bot_of_isFiniteLength_of_isPrime
    (S : Type u) [CommRing S] (H : Type v) [AddCommGroup H] [Module S H] (hH : IsFiniteLength S H)
    (𝔭 : Ideal S) [𝔭.IsPrime]
    (B : Type w) [CommRing B] [Algebra S B] [IsLocalization.AtPrime B 𝔭] [IsLocalRing B] :
    ∃ n : ℕ, IsLocalRing.maximalIdeal B ^ n • (⊤ : Submodule B (B ⊗[S] H)) = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_pow_maximalIdeal_smul_top_baseChange_eq_bot_of_isFiniteLength_of_isPrime.solution

end
