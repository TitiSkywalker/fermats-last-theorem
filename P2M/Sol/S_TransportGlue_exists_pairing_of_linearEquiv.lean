import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TransportGlue_exists_pairing_of_linearEquiv
set_option autoImplicit false

namespace TransportGlue

theorem exists_pairing_of_linearEquiv'
    {𝒪 A A' M N : Type} [CommRing 𝒪] [CommRing A] [CommRing A'] [Algebra 𝒪 A] [Algebra 𝒪 A']
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [AddCommGroup N] [Module 𝒪 N] [Module A' N] [IsScalarTower 𝒪 A' N]
    (s : M ≃ₗ[𝒪] N) (φ : A → A') (hφ : Function.Surjective φ) (hs : ∀ (a : A) (m : M), s (a • m) = φ a • s m)
    (B : M →ₗ[𝒪] M →ₗ[𝒪] 𝒪) (hB : ∀ (a : A) (m n : M), B (a • m) n = B m (a • n)) (hBbij : Function.Bijective B) :
    ∃ B' : N →ₗ[𝒪] N →ₗ[𝒪] 𝒪, (∀ n n' : N, B' n n' = B (s.symm n) (s.symm n')) ∧
      (∀ (a' : A') (n n' : N), B' (a' • n) n' = B' n (a' • n')) ∧ Function.Bijective B' := by
  let B' : N →ₗ[𝒪] N →ₗ[𝒪] 𝒪 := (B.comp (s.symm : N →ₗ[𝒪] M)).compl₂ (s.symm : N →ₗ[𝒪] M)
  have hB' : ∀ n n' : N, B' n n' = B (s.symm n) (s.symm n') := fun _ _ => rfl
  refine ⟨B', hB', ?_, ?_⟩
  · intro a' n n'
    obtain ⟨a, rfl⟩ := hφ a'
    have h1 : s.symm (φ a • n) = a • s.symm n := by
      apply s.injective; rw [hs, s.apply_symm_apply, s.apply_symm_apply]
    have h2 : s.symm (φ a • n') = a • s.symm n' := by
      apply s.injective; rw [hs, s.apply_symm_apply, s.apply_symm_apply]
    rw [hB', hB', h1, h2, hB]
  ·
    have hfac : (B' : N → (N →ₗ[𝒪] 𝒪)) = (fun f : M →ₗ[𝒪] 𝒪 => f.comp (s.symm : N →ₗ[𝒪] M)) ∘ B ∘ s.symm := by
      funext n; apply LinearMap.ext; intro n'; rfl
    rw [hfac]
    refine (Function.Bijective.comp ?_ (hBbij.comp s.symm.bijective))
    refine Function.bijective_iff_has_inverse.mpr ⟨fun g : N →ₗ[𝒪] 𝒪 => g.comp (s : M →ₗ[𝒪] N), fun f => ?_, fun g => ?_⟩
    · apply LinearMap.ext; intro m; simp
    · apply LinearMap.ext; intro n; simp

end TransportGlue

theorem solution
    {𝒪 A A' M N : Type} [CommRing 𝒪] [CommRing A] [CommRing A'] [Algebra 𝒪 A] [Algebra 𝒪 A']
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [AddCommGroup N] [Module 𝒪 N] [Module A' N] [IsScalarTower 𝒪 A' N]
    (s : M ≃ₗ[𝒪] N) (φ : A → A') (hφ : Function.Surjective φ) (hs : ∀ (a : A) (m : M), s (a • m) = φ a • s m)
    (B : M →ₗ[𝒪] M →ₗ[𝒪] 𝒪) (hB : ∀ (a : A) (m n : M), B (a • m) n = B m (a • n)) (hBbij : Function.Bijective B) :
    ∃ B' : N →ₗ[𝒪] N →ₗ[𝒪] 𝒪, (∀ n n' : N, B' n n' = B (s.symm n) (s.symm n')) ∧
      (∀ (a' : A') (n n' : N), B' (a' • n) n' = B' n (a' • n')) ∧ Function.Bijective B' :=
  TransportGlue.exists_pairing_of_linearEquiv' s φ hφ hs B hB hBbij

end S_TransportGlue_exists_pairing_of_linearEquiv
end P2MW

-- merged from Theorems/Thm_TransportGlue_exists_pairing_of_linearEquiv.lean
section
set_option autoImplicit false

theorem TransportGlue.exists_pairing_of_linearEquiv
    {𝒪 A A' M N : Type} [CommRing 𝒪] [CommRing A] [CommRing A'] [Algebra 𝒪 A] [Algebra 𝒪 A']
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [AddCommGroup N] [Module 𝒪 N] [Module A' N] [IsScalarTower 𝒪 A' N]
    (s : M ≃ₗ[𝒪] N) (φ : A → A') (hφ : Function.Surjective φ) (hs : ∀ (a : A) (m : M), s (a • m) = φ a • s m)
    (B : M →ₗ[𝒪] M →ₗ[𝒪] 𝒪) (hB : ∀ (a : A) (m n : M), B (a • m) n = B m (a • n)) (hBbij : Function.Bijective B) :
    ∃ B' : N →ₗ[𝒪] N →ₗ[𝒪] 𝒪, (∀ n n' : N, B' n n' = B (s.symm n) (s.symm n')) ∧
      (∀ (a' : A') (n n' : N), B' (a' • n) n' = B' n (a' • n')) ∧ Function.Bijective B' := by p2m_exact_reverting @_root_.P2MW.S_TransportGlue_exists_pairing_of_linearEquiv.solution

end
