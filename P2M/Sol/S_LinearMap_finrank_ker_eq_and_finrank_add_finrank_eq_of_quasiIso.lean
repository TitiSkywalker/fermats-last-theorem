import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_finrank_ker_eq_and_finrank_add_finrank_eq_of_quasiIso

set_option autoImplicit false

universe u v

theorem solution
    {A : Type u} [Field A]
    (K : ℕ → Type v) [∀ i, AddCommGroup (K i)] [∀ i, Module A (K i)] [∀ i, Module.Finite A (K i)]
    (δ : ∀ i, K i →ₗ[A] K (i + 1))
    (C : ℕ → Type v) [∀ i, AddCommGroup (C i)] [∀ i, Module A (C i)] (d : ∀ i, C i →ₗ[A] C (i + 1))
    (φ : ∀ i, K i →ₗ[A] C i) (hφ : ∀ i, d i ∘ₗ φ i = φ (i + 1) ∘ₗ δ i)
    (h0inj : ∀ x : K 0, δ 0 x = 0 → φ 0 x = 0 → x = 0)
    (h0surj : ∀ y : C 0, d 0 y = 0 → ∃ x : K 0, δ 0 x = 0 ∧ φ 0 x = y)
    (hinj : ∀ (i : ℕ) (x : K (i + 1)), δ (i + 1) x = 0 → φ (i + 1) x ∈ LinearMap.range (d i) →
      x ∈ LinearMap.range (δ i))
    (hsurj : ∀ (i : ℕ) (y : C (i + 1)), d (i + 1) y = 0 →
      ∃ x : K (i + 1), δ (i + 1) x = 0 ∧ φ (i + 1) x - y ∈ LinearMap.range (d i)) :
    Module.finrank A ↥(LinearMap.ker (d 0)) = Module.finrank A ↥(LinearMap.ker (δ 0)) ∧
      ∀ (i : ℕ) (H : Type v) [AddCommGroup H] [Module A H] (ψ : ↥(LinearMap.ker (d (i + 1))) →ₗ[A] H),
        Function.Surjective ψ →
        LinearMap.ker ψ = (LinearMap.range (d i)).comap (LinearMap.ker (d (i + 1))).subtype →
        Module.finrank A H +
            Module.finrank A ↥((LinearMap.range (δ i)).comap (LinearMap.ker (δ (i + 1))).subtype) =
          Module.finrank A ↥(LinearMap.ker (δ (i + 1))) := by
  classical

  have hφ' : ∀ (i : ℕ) (x : K i), d i (φ i x) = φ (i + 1) (δ i x) := fun i x =>
    congrArg (fun f => f x) (hφ i) |>.trans rfl
  refine ⟨?_, ?_⟩
  ·
    let e0 : ↥(LinearMap.ker (δ 0)) →ₗ[A] ↥(LinearMap.ker (d 0)) :=
      { toFun := fun x => ⟨φ 0 x.1, by
          rw [LinearMap.mem_ker, hφ' 0, LinearMap.mem_ker.mp x.2, map_zero]⟩
        map_add' := fun x y => Subtype.ext (by simp)
        map_smul' := fun a x => Subtype.ext (by simp) }
    have hinj0 : Function.Injective e0 := by
      intro x y hxy
      apply Subtype.ext
      have h := congrArg Subtype.val hxy
      simp only [e0, LinearMap.coe_mk, AddHom.coe_mk] at h
      have : x.1 - y.1 = 0 := h0inj (x.1 - y.1)
        (by rw [map_sub, LinearMap.mem_ker.mp x.2, LinearMap.mem_ker.mp y.2, sub_zero]) (by rw [map_sub, h, sub_self])
      exact sub_eq_zero.mp this
    have hsurj0 : Function.Surjective e0 := by
      intro y
      obtain ⟨x, hx, hxy⟩ := h0surj y.1 (LinearMap.mem_ker.mp y.2)
      exact ⟨⟨x, LinearMap.mem_ker.mpr hx⟩, Subtype.ext hxy⟩
    exact (LinearEquiv.ofBijective e0 ⟨hinj0, hsurj0⟩).finrank_eq.symm
  · intro i H _ _ ψ hψ hker

    let r : ↥(LinearMap.ker (δ (i + 1))) →ₗ[A] ↥(LinearMap.ker (d (i + 1))) :=
      { toFun := fun x => ⟨φ (i + 1) x.1, by
          rw [LinearMap.mem_ker, hφ' (i + 1), LinearMap.mem_ker.mp x.2, map_zero]⟩
        map_add' := fun x y => Subtype.ext (by simp)
        map_smul' := fun a x => Subtype.ext (by simp) }
    let Φ : ↥(LinearMap.ker (δ (i + 1))) →ₗ[A] H := ψ ∘ₗ r
    have hΦsurj : Function.Surjective Φ := by
      intro h
      obtain ⟨y, rfl⟩ := hψ h
      obtain ⟨x, hx, hxy⟩ := hsurj i y.1 (LinearMap.mem_ker.mp y.2)
      refine ⟨⟨x, LinearMap.mem_ker.mpr hx⟩, ?_⟩
      show ψ (r ⟨x, _⟩) = ψ y
      rw [← sub_eq_zero, ← map_sub, ← LinearMap.mem_ker, hker, Submodule.mem_comap]
      exact hxy
    have hΦker : LinearMap.ker Φ = (LinearMap.range (δ i)).comap (LinearMap.ker (δ (i + 1))).subtype := by
      ext x
      rw [LinearMap.mem_ker, Submodule.mem_comap, Submodule.coe_subtype]
      show ψ (r x) = 0 ↔ x.1 ∈ LinearMap.range (δ i)
      rw [← LinearMap.mem_ker, hker, Submodule.mem_comap, Submodule.coe_subtype]
      show φ (i + 1) x.1 ∈ LinearMap.range (d i) ↔ x.1 ∈ LinearMap.range (δ i)
      constructor
      · exact hinj i x.1 (LinearMap.mem_ker.mp x.2)
      · rintro ⟨z, hz⟩
        exact ⟨φ i z, by rw [hφ' i, hz]⟩
    have hrn := LinearMap.finrank_range_add_finrank_ker Φ
    rw [LinearMap.range_eq_top.mpr hΦsurj, finrank_top, hΦker] at hrn
    exact hrn

end S_LinearMap_finrank_ker_eq_and_finrank_add_finrank_eq_of_quasiIso
end P2MW

-- merged from Theorems/Thm_LinearMap_finrank_ker_eq_and_finrank_add_finrank_eq_of_quasiIso.lean
section
set_option autoImplicit false

universe u v

theorem LinearMap.finrank_ker_eq_and_finrank_add_finrank_eq_of_quasiIso
    {A : Type u} [Field A]
    (K : ℕ → Type v) [∀ i, AddCommGroup (K i)] [∀ i, Module A (K i)] [∀ i, Module.Finite A (K i)]
    (δ : ∀ i, K i →ₗ[A] K (i + 1))
    (C : ℕ → Type v) [∀ i, AddCommGroup (C i)] [∀ i, Module A (C i)] (d : ∀ i, C i →ₗ[A] C (i + 1))
    (φ : ∀ i, K i →ₗ[A] C i) (hφ : ∀ i, d i ∘ₗ φ i = φ (i + 1) ∘ₗ δ i)
    (h0inj : ∀ x : K 0, δ 0 x = 0 → φ 0 x = 0 → x = 0)
    (h0surj : ∀ y : C 0, d 0 y = 0 → ∃ x : K 0, δ 0 x = 0 ∧ φ 0 x = y)
    (hinj : ∀ (i : ℕ) (x : K (i + 1)), δ (i + 1) x = 0 → φ (i + 1) x ∈ LinearMap.range (d i) →
      x ∈ LinearMap.range (δ i))
    (hsurj : ∀ (i : ℕ) (y : C (i + 1)), d (i + 1) y = 0 →
      ∃ x : K (i + 1), δ (i + 1) x = 0 ∧ φ (i + 1) x - y ∈ LinearMap.range (d i)) :
    Module.finrank A ↥(LinearMap.ker (d 0)) = Module.finrank A ↥(LinearMap.ker (δ 0)) ∧
      ∀ (i : ℕ) (H : Type v) [AddCommGroup H] [Module A H] (ψ : ↥(LinearMap.ker (d (i + 1))) →ₗ[A] H),
        Function.Surjective ψ →
        LinearMap.ker ψ = (LinearMap.range (d i)).comap (LinearMap.ker (d (i + 1))).subtype →
        Module.finrank A H +
            Module.finrank A ↥((LinearMap.range (δ i)).comap (LinearMap.ker (δ (i + 1))).subtype) =
          Module.finrank A ↥(LinearMap.ker (δ (i + 1))) := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_finrank_ker_eq_and_finrank_add_finrank_eq_of_quasiIso.solution

end
