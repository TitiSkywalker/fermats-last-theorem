import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_existsUnique_compatible_lift_of_range_eq_ker_of_ker_le_pow_smul

set_option autoImplicit false

universe u

theorem solution
    {R : Type u} [CommRing R] (I : Ideal R)
    (E : ℕ → Type u) [∀ k, AddCommGroup (E k)] [∀ k, Module R (E k)]
    (τ : ∀ k, E (k + 1) →ₗ[R] E k) (hτs : ∀ k, Function.Surjective (τ k))
    (hτk : ∀ k, LinearMap.ker (τ k) = I ^ (k + 1) • (⊤ : Submodule R (E (k + 1))))
    (P : ℕ → Type u) [∀ k, AddCommGroup (P k)] [∀ k, Module R (P k)] (π : ∀ k, P (k + 1) →ₗ[R] P k)
    (C : ℕ → Type u) [∀ k, AddCommGroup (C k)] [∀ k, Module R (C k)] (θ : ∀ k, P k →ₗ[R] C k)
    (u : ∀ k, E k →ₗ[R] P k) (huc : ∀ k, π k ∘ₗ u (k + 1) = u k ∘ₗ τ k)
    (hur : ∀ k, LinearMap.range (u k) = LinearMap.ker (θ k))
    (hui : ∃ c : ℕ, ∀ k : ℕ, LinearMap.ker (u (k + c)) ≤ I ^ (k + 1) • (⊤ : Submodule R (E (k + c))))
    (p : ∀ k, P k) (hp : ∀ k, π k (p (k + 1)) = p k) (hpθ : ∀ k, θ k (p k) = 0) :
    ∃! e : ∀ k, E k, (∀ k, τ k (e (k + 1)) = e k) ∧ ∀ k, u k (e k) = p k := by
  classical
  obtain ⟨c, hc⟩ := hui

  let T : (∀ k, E k) →ₗ[R] (∀ k, E k) := LinearMap.pi fun k => τ k ∘ₗ LinearMap.proj (k + 1)
  let S : (∀ k, P k) →ₗ[R] (∀ k, P k) := LinearMap.pi fun k => π k ∘ₗ LinearMap.proj (k + 1)
  let U : (∀ k, E k) →ₗ[R] (∀ k, P k) := LinearMap.pi fun k => u k ∘ₗ LinearMap.proj k
  have hT : ∀ (x : ∀ k, E k) (k : ℕ), T x k = τ k (x (k + 1)) := fun x k => rfl
  have hS : ∀ (y : ∀ k, P k) (k : ℕ), S y k = π k (y (k + 1)) := fun y k => rfl
  have hU : ∀ (x : ∀ k, E k) (k : ℕ), U x k = u k (x k) := fun x k => rfl

  have hkill : ∀ (k : ℕ) (x : E k), x ∈ (I ^ (k + 1) • ⊤ : Submodule R (E k)) → x = 0 := by
    intro k x hx
    refine Submodule.smul_induction_on hx (fun a ha y _ => ?_) (fun x y hx hy => by rw [hx, hy, add_zero])
    obtain ⟨z, rfl⟩ := hτs k y
    rw [← map_smul]
    have hz : a • z ∈ LinearMap.ker (τ k) := by
      rw [hτk k]; exact Submodule.smul_mem_smul ha Submodule.mem_top
    exact LinearMap.mem_ker.mp hz

  have hinv : ∀ (j : ℕ) (x : ∀ k, E k), (∀ k, x k ∈ (I ^ (k + 1 + j - c) • ⊤ : Submodule R (E k))) →
      ∀ k, T x k ∈ (I ^ (k + 1 + (j + 1) - c) • ⊤ : Submodule R (E k)) := by
    intro j x hx k
    rw [hT]
    have h1 : x (k + 1) ∈ (I ^ (k + 1 + 1 + j - c) • ⊤ : Submodule R (E (k + 1))) := hx (k + 1)
    have h2 : Submodule.map (τ k) (I ^ (k + 1 + 1 + j - c) • ⊤ : Submodule R (E (k + 1))) ≤
        (I ^ (k + 1 + (j + 1) - c) • ⊤ : Submodule R (E k)) := by
      rw [Submodule.map_smul'', show k + 1 + 1 + j - c = k + 1 + (j + 1) - c by omega]
      exact smul_mono_right _ le_top
    exact h2 ⟨_, h1, rfl⟩
  have hiter : ∀ (j : ℕ) (x : ∀ k, E k), (∀ k, x k ∈ (I ^ (k + 1 - c) • ⊤ : Submodule R (E k))) →
      ∀ k, (T ^ j) x k ∈ (I ^ (k + 1 + j - c) • ⊤ : Submodule R (E k)) := by
    intro j
    induction j with
    | zero =>
      intro x hx k
      rw [pow_zero, Module.End.one_apply, show k + 1 + 0 - c = k + 1 - c by omega]
      exact hx k
    | succ j ih =>
      intro x hx k
      rw [pow_succ', Module.End.mul_apply]
      exact hinv j _ (ih x hx) k
  have hvanish : ∀ x : ∀ k, E k, U x = 0 → (T ^ c) x = 0 := by
    intro x hx
    have hx' : ∀ k, x k ∈ (I ^ (k + 1 - c) • ⊤ : Submodule R (E k)) := by
      intro k
      by_cases hk : c ≤ k
      · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
        have hxk : x (m + c) ∈ LinearMap.ker (u (m + c)) := by
          have := congrFun hx (m + c)
          rw [hU] at this
          exact this
        have := hc m hxk
        rwa [show m + c + 1 - c = m + 1 by omega]
      · rw [show k + 1 - c = 0 by omega, pow_zero, Ideal.one_eq_top, Submodule.top_smul]
        trivial
    funext k
    have := hiter c x hx' k
    rw [show k + 1 + c - c = k + 1 by omega] at this
    exact hkill k _ this

  have hUT : ∀ x, U (T x) = S (U x) := by
    intro x; funext k
    rw [hU, hT, hS, hU]
    exact (LinearMap.congr_fun (huc k) (x (k + 1))).symm
  have hUTi : ∀ (j : ℕ) (x : ∀ k, E k), U ((T ^ j) x) = (S ^ j) (U x) := by
    intro j
    induction j with
    | zero => intro x; rw [pow_zero, pow_zero, Module.End.one_apply, Module.End.one_apply]
    | succ j ih => intro x; rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, hUT, ih]
  have hSp : S p = p := funext fun k => by rw [hS]; exact hp k
  have hSpi : ∀ j : ℕ, (S ^ j) p = p := by
    intro j
    induction j with
    | zero => rw [pow_zero, Module.End.one_apply]
    | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, hSp]
  have hTpow : ∀ (j : ℕ) (x : ∀ k, E k), (T ^ j) (T x) = T ((T ^ j) x) := by
    intro j x
    rw [← Module.End.mul_apply, ← pow_succ, pow_succ', Module.End.mul_apply]

  have hex : ∀ k, ∃ y : E k, u k y = p k := fun k => by
    have : p k ∈ LinearMap.range (u k) := by rw [hur k]; exact hpθ k
    exact this
  choose e' he' using hex
  have hUe' : U e' = p := funext fun k => by rw [hU]; exact he' k
  have hTe : T ((T ^ c) e') = (T ^ c) e' := by
    have h1 : (T ^ c) (T e' - e') = 0 := hvanish _ (by rw [map_sub, hUT, hUe', hSp, sub_self])
    rw [map_sub, sub_eq_zero, hTpow] at h1
    exact h1
  have hUe : U ((T ^ c) e') = p := by rw [hUTi, hUe', hSpi]
  refine ⟨(T ^ c) e', ⟨fun k => ?_, fun k => ?_⟩, ?_⟩
  · have := congrFun hTe k
    rw [hT] at this
    exact this
  · have := congrFun hUe k
    rw [hU] at this
    exact this

  · rintro e₂ ⟨h₂c, h₂u⟩
    have hTd : T (e₂ - (T ^ c) e') = e₂ - (T ^ c) e' := by
      rw [map_sub, hTe]
      congr 1
      funext k; rw [hT]; exact h₂c k
    have hUd : U (e₂ - (T ^ c) e') = 0 := by
      rw [map_sub, hUe, sub_eq_zero]
      funext k; rw [hU]; exact h₂u k
    have hfix : ∀ j : ℕ, (T ^ j) (e₂ - (T ^ c) e') = e₂ - (T ^ c) e' := by
      intro j
      induction j with
      | zero => rw [pow_zero, Module.End.one_apply]
      | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, hTd]
    have := hvanish _ hUd
    rw [hfix] at this
    exact sub_eq_zero.mp this

end S_Module_existsUnique_compatible_lift_of_range_eq_ker_of_ker_le_pow_smul
end P2MW

-- merged from Theorems/Thm_Module_existsUnique_compatible_lift_of_range_eq_ker_of_ker_le_pow_smul.lean
section
set_option autoImplicit false

universe u

theorem Module.existsUnique_compatible_lift_of_range_eq_ker_of_ker_le_pow_smul
    {R : Type u} [CommRing R] (I : Ideal R)
    (E : ℕ → Type u) [∀ k, AddCommGroup (E k)] [∀ k, Module R (E k)]
    (τ : ∀ k, E (k + 1) →ₗ[R] E k) (hτs : ∀ k, Function.Surjective (τ k))
    (hτk : ∀ k, LinearMap.ker (τ k) = I ^ (k + 1) • (⊤ : Submodule R (E (k + 1))))
    (P : ℕ → Type u) [∀ k, AddCommGroup (P k)] [∀ k, Module R (P k)] (π : ∀ k, P (k + 1) →ₗ[R] P k)
    (C : ℕ → Type u) [∀ k, AddCommGroup (C k)] [∀ k, Module R (C k)] (θ : ∀ k, P k →ₗ[R] C k)
    (u : ∀ k, E k →ₗ[R] P k) (huc : ∀ k, π k ∘ₗ u (k + 1) = u k ∘ₗ τ k)
    (hur : ∀ k, LinearMap.range (u k) = LinearMap.ker (θ k))
    (hui : ∃ c : ℕ, ∀ k : ℕ, LinearMap.ker (u (k + c)) ≤ I ^ (k + 1) • (⊤ : Submodule R (E (k + c))))
    (p : ∀ k, P k) (hp : ∀ k, π k (p (k + 1)) = p k) (hpθ : ∀ k, θ k (p k) = 0) :
    ∃! e : ∀ k, E k, (∀ k, τ k (e (k + 1)) = e k) ∧ ∀ k, u k (e k) = p k := by p2m_exact_reverting @_root_.P2MW.S_Module_existsUnique_compatible_lift_of_range_eq_ker_of_ker_le_pow_smul.solution

end
