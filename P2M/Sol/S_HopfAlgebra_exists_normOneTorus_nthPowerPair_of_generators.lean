import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_normOneTorus_nthPowerPair_of_generators

open scoped TensorProduct

set_option maxHeartbeats 12000000 in
theorem solution
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c)
    (B₀ : Type) [CommRing B₀] [HopfAlgebra K B₀] (hcc₀ : Coalgebra.IsCocomm K B₀)
    (u₀ v₀ : B₀)
    (hgen₀ : Algebra.adjoin K {u₀, v₀} = ⊤)
    (hrel₀ : u₀ ^ 2 - algebraMap K B₀ c * v₀ ^ 2 = 1)
    (hcu₀ : Coalgebra.comul (R := K) u₀ = u₀ ⊗ₜ[K] u₀ + c • (v₀ ⊗ₜ[K] v₀))
    (hcv₀ : Coalgebra.comul (R := K) v₀ = u₀ ⊗ₜ[K] v₀ + v₀ ⊗ₜ[K] u₀)
    (hlift₀ : ∀ (w z : AlgebraicClosure K),
      w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
      ∃! g : B₀ →ₐ[K] AlgebraicClosure K, g u₀ = w ∧ g v₀ = z) :
    ∃ (P Q : B₀),
      (P ^ 2 - algebraMap K B₀ c * Q ^ 2 = 1) ∧
      (Coalgebra.comul (R := K) P = P ⊗ₜ[K] P + c • (Q ⊗ₜ[K] Q)) ∧
      (Coalgebra.comul (R := K) Q = P ⊗ₜ[K] Q + Q ⊗ₜ[K] P) ∧
      (Coalgebra.counit (R := K) P = 1) ∧
      (Coalgebra.counit (R := K) Q = 0) ∧
      (∀ f : B₀ →ₐ[K] AlgebraicClosure K,
        f P + f Q * δ = (f u₀ + f v₀ * δ) ^ n ∧
        f P - f Q * δ = (f u₀ - f v₀ * δ) ^ n) := by
  classical
  set ε : B₀ →ₐ[K] K := Bialgebra.counitAlgHom K B₀ with hε_def
  set Δ : B₀ →ₐ[K] B₀ ⊗[K] B₀ := Bialgebra.comulAlgHom K B₀ with hΔ_def
  have hε_eq : ∀ x, Coalgebra.counit (R := K) x = ε x := fun x => rfl
  have hΔ_eq : ∀ x, Coalgebra.comul (R := K) x = Δ x := fun x => rfl

  have hεuv : ε u₀ = 1 ∧ ε v₀ = 0 := by
    obtain ⟨g₁, ⟨hgu, hgv⟩, -⟩ := hlift₀ 1 0 (by ring)
    have ax : ∀ x : B₀, (TensorProduct.lid K B₀)
        ((Coalgebra.counit (R := K)).rTensor B₀ (Coalgebra.comul (R := K) x)) = x := by
      intro x; rw [Coalgebra.rTensor_counit_comul]; simp
    have eq1 : (ε u₀) • u₀ + (c * ε v₀) • v₀ = u₀ := by
      have := ax u₀; rw [hcu₀] at this
      simpa only [map_add, map_smul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul,
        hε_eq, smul_smul] using this
    have eq2 : (ε v₀) • u₀ + (ε u₀) • v₀ = v₀ := by
      have := ax v₀; rw [hcv₀] at this
      have h := this
      simp only [map_add, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, hε_eq] at h
      linear_combination (norm := module) h
    have inj : Function.Injective (algebraMap K (AlgebraicClosure K)) :=
      FaithfulSMul.algebraMap_injective K (AlgebraicClosure K)
    constructor
    · apply inj
      have := congrArg g₁ eq1
      simp only [map_add, map_smul, hgu, hgv, smul_zero, add_zero] at this
      rw [Algebra.smul_def, mul_one] at this
      simpa using this
    · apply inj
      have := congrArg g₁ eq2
      simp only [map_add, map_smul, hgu, hgv, smul_zero, add_zero] at this
      rw [Algebra.smul_def, mul_one] at this
      simpa using this
  obtain ⟨hεu₀, hεv₀⟩ := hεuv

  set cB : B₀ := algebraMap K B₀ c with hcB
  let PQ : ℕ → B₀ × B₀ := fun k =>
    Nat.rec (1, 0) (fun _ pq => (u₀ * pq.1 + cB * v₀ * pq.2, u₀ * pq.2 + v₀ * pq.1)) k
  let P : ℕ → B₀ := fun k => (PQ k).1
  let Q : ℕ → B₀ := fun k => (PQ k).2
  have hP0 : P 0 = 1 := rfl
  have hQ0 : Q 0 = 0 := rfl
  have hPsucc : ∀ k, P (k+1) = u₀ * P k + cB * v₀ * Q k := fun k => rfl
  have hQsucc : ∀ k, Q (k+1) = u₀ * Q k + v₀ * P k := fun k => rfl

  let L : B₀ →ₐ[K] B₀ ⊗[K] B₀ := Algebra.TensorProduct.includeLeft
  let R : B₀ →ₐ[K] B₀ ⊗[K] B₀ := Algebra.TensorProduct.includeRight
  have hLR : ∀ x y : B₀, x ⊗ₜ[K] y = L x * R y := by
    intro x y
    simp only [L, R, Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  have hLcB : L cB = algebraMap K (B₀ ⊗[K] B₀) c := by rw [hcB]; exact L.commutes c
  have hRcB : R cB = algebraMap K (B₀ ⊗[K] B₀) c := by rw [hcB]; exact R.commutes c
  have hΔc : Δ cB = algebraMap K (B₀ ⊗[K] B₀) c := by rw [hcB]; exact Δ.commutes c

  have main : ∀ k,
      (P k ^ 2 - cB * Q k ^ 2 = 1) ∧
      (Δ (P k) = P k ⊗ₜ[K] P k + c • (Q k ⊗ₜ[K] Q k)) ∧
      (Δ (Q k) = P k ⊗ₜ[K] Q k + Q k ⊗ₜ[K] P k) ∧
      (ε (P k) = 1) ∧ (ε (Q k) = 0) ∧
      (∀ f : B₀ →ₐ[K] AlgebraicClosure K,
        f (P k) + f (Q k) * δ = (f u₀ + f v₀ * δ) ^ k ∧
        f (P k) - f (Q k) * δ = (f u₀ - f v₀ * δ) ^ k) := by
    intro k
    induction k with
    | zero =>
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [hP0, hQ0]; ring
      · rw [hP0, hQ0]; simp [map_one, Algebra.TensorProduct.one_def]
      · rw [hP0, hQ0]; simp [map_zero]
      · rw [hP0]; exact map_one ε
      · rw [hQ0]; exact map_zero ε
      · intro f; rw [hP0, hQ0]; simp [map_one, map_zero, pow_zero]
    | succ k ih =>
      obtain ⟨ihrel, ihcP, ihcQ, ihεP, ihεQ, ihpow⟩ := ih
      have hrel₀' : u₀ * u₀ - cB * (v₀ * v₀) = 1 := by linear_combination hrel₀
      have hΔu : Δ u₀ = u₀ ⊗ₜ[K] u₀ + c • (v₀ ⊗ₜ[K] v₀) := hcu₀
      have hΔv : Δ v₀ = u₀ ⊗ₜ[K] v₀ + v₀ ⊗ₜ[K] u₀ := hcv₀
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [hPsucc, hQsucc]
        linear_combination (P k ^ 2 - cB * Q k ^ 2) * hrel₀' + ihrel
      · rw [hPsucc, hQsucc]
        simp only [map_add, map_mul, ihcP, ihcQ, hΔu, hΔv, hΔc, hLR, Algebra.smul_def,
          hLcB, hRcB, map_one]
        ring
      · rw [hPsucc, hQsucc]
        simp only [map_add, map_mul, ihcP, ihcQ, hΔu, hΔv, hΔc, hLR, Algebra.smul_def,
          hLcB, hRcB, map_one]
        ring
      · simp only [hPsucc, map_add, map_mul, ihεP, ihεQ, hεu₀, hεv₀, hcB, AlgHom.commutes,
          mul_zero, mul_one, add_zero]
      · simp only [hQsucc, map_add, map_mul, ihεP, ihεQ, hεu₀, hεv₀, mul_zero, zero_mul,
          mul_one, one_mul, add_zero, zero_add]
      · intro f
        obtain ⟨ihpow1, ihpow2⟩ := ihpow f
        have hfcB : f cB = algebraMap K (AlgebraicClosure K) c := by rw [hcB]; exact f.commutes c
        have key1 : f (P (k+1)) + f (Q (k+1)) * δ
            = (f u₀ + f v₀ * δ) * (f (P k) + f (Q k) * δ) := by
          simp only [hPsucc, hQsucc, map_add, map_mul, hfcB, ← hδ]; ring
        have key2 : f (P (k+1)) - f (Q (k+1)) * δ
            = (f u₀ - f v₀ * δ) * (f (P k) - f (Q k) * δ) := by
          simp only [hPsucc, hQsucc, map_add, map_mul, hfcB, ← hδ]; ring
        exact ⟨by rw [key1, ihpow1]; ring, by rw [key2, ihpow2]; ring⟩

  obtain ⟨hrelPQ, hcP, hcQ, hεP, hεQ, hpow⟩ := main n
  exact ⟨P n, Q n, hcB ▸ hrelPQ, hΔ_eq _ ▸ hcP, hΔ_eq _ ▸ hcQ,
    hε_eq _ ▸ hεP, hε_eq _ ▸ hεQ, hpow⟩

end S_HopfAlgebra_exists_normOneTorus_nthPowerPair_of_generators
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_normOneTorus_nthPowerPair_of_generators.lean
section
open scoped TensorProduct in
theorem HopfAlgebra.exists_normOneTorus_nthPowerPair_of_generators
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c)
    (B₀ : Type) [CommRing B₀] [HopfAlgebra K B₀] (hcc₀ : Coalgebra.IsCocomm K B₀)
    (u₀ v₀ : B₀)
    (hgen₀ : Algebra.adjoin K {u₀, v₀} = ⊤)
    (hrel₀ : u₀ ^ 2 - algebraMap K B₀ c * v₀ ^ 2 = 1)
    (hcu₀ : Coalgebra.comul (R := K) u₀ = u₀ ⊗ₜ[K] u₀ + c • (v₀ ⊗ₜ[K] v₀))
    (hcv₀ : Coalgebra.comul (R := K) v₀ = u₀ ⊗ₜ[K] v₀ + v₀ ⊗ₜ[K] u₀)
    (hlift₀ : ∀ (w z : AlgebraicClosure K),
      w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
      ∃! g : B₀ →ₐ[K] AlgebraicClosure K, g u₀ = w ∧ g v₀ = z) :
    ∃ (P Q : B₀),
      (P ^ 2 - algebraMap K B₀ c * Q ^ 2 = 1) ∧
      (Coalgebra.comul (R := K) P = P ⊗ₜ[K] P + c • (Q ⊗ₜ[K] Q)) ∧
      (Coalgebra.comul (R := K) Q = P ⊗ₜ[K] Q + Q ⊗ₜ[K] P) ∧
      (Coalgebra.counit (R := K) P = 1) ∧
      (Coalgebra.counit (R := K) Q = 0) ∧
      (∀ f : B₀ →ₐ[K] AlgebraicClosure K,
        f P + f Q * δ = (f u₀ + f v₀ * δ) ^ n ∧
        f P - f Q * δ = (f u₀ - f v₀ * δ) ^ n) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_normOneTorus_nthPowerPair_of_generators.solution

end
