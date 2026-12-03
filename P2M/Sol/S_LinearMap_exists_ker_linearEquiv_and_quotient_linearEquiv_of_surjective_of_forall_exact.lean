import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_exists_ker_linearEquiv_and_quotient_linearEquiv_of_surjective_of_forall_exact

set_option autoImplicit false

universe u v

namespace P2mAcyclicKer

variable {R : Type u} [CommRing R] {C D : ℕ → Type v}
  [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)] [∀ n, AddCommGroup (D n)] [∀ n, Module R (D n)]
  (dC : ∀ n, C n →ₗ[R] C (n + 1)) (dD : ∀ n, D n →ₗ[R] D (n + 1)) (f : ∀ n, C n →ₗ[R] D n)
  (hf : ∀ (n : ℕ) (x : C n), f (n + 1) (dC n x) = dD n (f n x))
  (hdC : ∀ (n : ℕ) (x : C n), dC (n + 1) (dC n x) = 0)
  (hsurj : ∀ n, Function.Surjective (f n))
  (hex0 : ∀ x : C 0, f 0 x = 0 → dC 0 x = 0 → x = 0)
  (hexS : ∀ (n : ℕ) (x : C (n + 1)), f (n + 1) x = 0 → dC (n + 1) x = 0 →
    ∃ y : C n, f n y = 0 ∧ dC n y = x)

include hf

theorem map_mem_ker (n : ℕ) (x : C n) (hx : x ∈ LinearMap.ker (dC n)) : f n x ∈ LinearMap.ker (dD n) := by
  rw [LinearMap.mem_ker] at hx ⊢
  cases n with
  | zero => rw [← hf, hx, map_zero]
  | succ n => rw [← hf, hx, map_zero]

def kerMap (n : ℕ) : LinearMap.ker (dC n) →ₗ[R] LinearMap.ker (dD n) :=
  (f n).restrict fun x hx => map_mem_ker dC dD f hf n x hx

theorem kerMap_apply (n : ℕ) (x : LinearMap.ker (dC n)) : (kerMap dC dD f hf n x : D n) = f n x := rfl

include hex0 hdC hsurj hexS in
theorem kerMap_zero_bijective : Function.Bijective (kerMap dC dD f hf 0) := by
  constructor
  · intro x y hxy
    have h : f 0 (x - y : C 0) = 0 := by
      have := congrArg (fun z : LinearMap.ker (dD 0) => (z : D 0)) hxy
      simp only [kerMap_apply] at this
      rw [map_sub, this, sub_self]
    have hd : dC 0 (x - y : C 0) = 0 := by
      rw [map_sub, (LinearMap.mem_ker.mp x.2), (LinearMap.mem_ker.mp y.2), sub_self]
    have := hex0 _ h hd
    exact Subtype.ext (sub_eq_zero.mp this)
  · intro y
    obtain ⟨x', hx'⟩ := hsurj 0 (y : D 0)
    have h1 : f 1 (dC 0 x') = 0 := by rw [hf, hx', LinearMap.mem_ker.mp y.2]
    obtain ⟨y1, hy1f, hy1d⟩ := hexS 0 (dC 0 x') h1 (hdC 0 x')
    refine ⟨⟨x' - y1, ?_⟩, ?_⟩
    · rw [LinearMap.mem_ker, map_sub, hy1d, sub_self]
    · apply Subtype.ext
      rw [kerMap_apply]
      change f 0 (x' - y1) = (y : D 0)
      rw [map_sub, hy1f, sub_zero, hx']

abbrev bd (d : ∀ n, C n →ₗ[R] C (n + 1)) (n : ℕ) : Submodule R (LinearMap.ker (d (n + 1))) :=
  (LinearMap.range (d n)).comap (LinearMap.ker (d (n + 1))).subtype

theorem bd_le_comap (n : ℕ) :
    bd dC n ≤ (bd dD n).comap (kerMap dC dD f hf (n + 1)) := by
  intro x hx
  simp only [Submodule.mem_comap, Submodule.coe_subtype, LinearMap.mem_range, kerMap_apply] at hx ⊢
  obtain ⟨w, hw⟩ := hx
  exact ⟨f n w, by rw [← hf, hw]⟩

def quotMap (n : ℕ) :
    (LinearMap.ker (dC (n + 1)) ⧸ bd dC n) →ₗ[R] (LinearMap.ker (dD (n + 1)) ⧸ bd dD n) :=
  Submodule.mapQ (bd dC n) (bd dD n) (kerMap dC dD f hf (n + 1)) (bd_le_comap dC dD f hf n)

theorem quotMap_mk (n : ℕ) (x : LinearMap.ker (dC (n + 1))) :
    quotMap dC dD f hf n (Submodule.Quotient.mk x) = Submodule.Quotient.mk (kerMap dC dD f hf (n + 1) x) :=
  rfl

include hdC hsurj hexS in
theorem quotMap_bijective (n : ℕ) : Function.Bijective (quotMap dC dD f hf n) := by
  constructor
  ·
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro q hq
    induction q using Submodule.Quotient.induction_on with
    | H x =>
      rw [LinearMap.mem_ker, quotMap_mk, Submodule.Quotient.mk_eq_zero] at hq
      simp only [Submodule.mem_comap, Submodule.coe_subtype, LinearMap.mem_range, kerMap_apply] at hq
      obtain ⟨z, hz⟩ := hq
      obtain ⟨w, hw⟩ := hsurj n z

      have hfx : f (n + 1) ((x : C (n + 1)) - dC n w) = 0 := by
        rw [map_sub, hf, hw, hz, sub_self]
      have hdx : dC (n + 1) ((x : C (n + 1)) - dC n w) = 0 := by
        rw [map_sub, LinearMap.mem_ker.mp x.2, hdC, sub_zero]
      obtain ⟨y, -, hy⟩ := hexS n _ hfx hdx
      rw [Submodule.mem_bot, Submodule.Quotient.mk_eq_zero]
      simp only [Submodule.mem_comap, Submodule.coe_subtype, LinearMap.mem_range]
      exact ⟨y + w, by rw [map_add, hy, sub_add_cancel]⟩
  · intro q
    induction q using Submodule.Quotient.induction_on with
    | H y =>
      obtain ⟨x', hx'⟩ := hsurj (n + 1) (y : D (n + 1))
      have h2 : f (n + 2) (dC (n + 1) x') = 0 := by rw [hf, hx', LinearMap.mem_ker.mp y.2]
      obtain ⟨v, hvf, hvd⟩ := hexS (n + 1) (dC (n + 1) x') h2 (hdC (n + 1) x')
      refine ⟨Submodule.Quotient.mk ⟨x' - v, ?_⟩, ?_⟩
      · rw [LinearMap.mem_ker, map_sub, hvd, sub_self]
      · rw [quotMap_mk]
        congr 1
        apply Subtype.ext
        rw [kerMap_apply]
        change f (n + 1) (x' - v) = (y : D (n + 1))
        rw [map_sub, hvf, sub_zero, hx']

include hdC hsurj hex0 hexS in
theorem main :
    (∃ e : LinearMap.ker (dC 0) ≃ₗ[R] LinearMap.ker (dD 0), ∀ x : LinearMap.ker (dC 0), (e x : D 0) = f 0 x) ∧
    ∀ n : ℕ, ∃ e : (LinearMap.ker (dC (n + 1)) ⧸
        (LinearMap.range (dC n)).comap (LinearMap.ker (dC (n + 1))).subtype) ≃ₗ[R]
      (LinearMap.ker (dD (n + 1)) ⧸ (LinearMap.range (dD n)).comap (LinearMap.ker (dD (n + 1))).subtype),
      ∀ (x : LinearMap.ker (dC (n + 1))) (y : LinearMap.ker (dD (n + 1))), (y : D (n + 1)) = f (n + 1) x →
        e (Submodule.Quotient.mk x) = Submodule.Quotient.mk y := by
  refine ⟨⟨LinearEquiv.ofBijective _ (kerMap_zero_bijective dC dD f hf hdC hsurj hex0 hexS), fun x => rfl⟩,
    fun n => ⟨LinearEquiv.ofBijective _ (quotMap_bijective dC dD f hf hdC hsurj hexS n), fun x y hxy => ?_⟩⟩
  rw [LinearEquiv.ofBijective_apply, quotMap_mk]
  congr 1
  exact Subtype.ext hxy.symm

end P2mAcyclicKer

theorem solution
    {R : Type u} [CommRing R] {C D : ℕ → Type v}
    [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)] [∀ n, AddCommGroup (D n)] [∀ n, Module R (D n)]
    (dC : ∀ n, C n →ₗ[R] C (n + 1)) (dD : ∀ n, D n →ₗ[R] D (n + 1)) (f : ∀ n, C n →ₗ[R] D n)
    (hf : ∀ (n : ℕ) (x : C n), f (n + 1) (dC n x) = dD n (f n x))
    (hdC : ∀ (n : ℕ) (x : C n), dC (n + 1) (dC n x) = 0)
    (hsurj : ∀ n, Function.Surjective (f n))
    (hex0 : ∀ x : C 0, f 0 x = 0 → dC 0 x = 0 → x = 0)
    (hexS : ∀ (n : ℕ) (x : C (n + 1)), f (n + 1) x = 0 → dC (n + 1) x = 0 →
      ∃ y : C n, f n y = 0 ∧ dC n y = x) :
    (∃ e : LinearMap.ker (dC 0) ≃ₗ[R] LinearMap.ker (dD 0), ∀ x : LinearMap.ker (dC 0), (e x : D 0) = f 0 x) ∧
    ∀ n : ℕ, ∃ e : (LinearMap.ker (dC (n + 1)) ⧸
        (LinearMap.range (dC n)).comap (LinearMap.ker (dC (n + 1))).subtype) ≃ₗ[R]
      (LinearMap.ker (dD (n + 1)) ⧸ (LinearMap.range (dD n)).comap (LinearMap.ker (dD (n + 1))).subtype),
      ∀ (x : LinearMap.ker (dC (n + 1))) (y : LinearMap.ker (dD (n + 1))), (y : D (n + 1)) = f (n + 1) x →
        e (Submodule.Quotient.mk x) = Submodule.Quotient.mk y :=
  P2mAcyclicKer.main dC dD f hf hdC hsurj hex0 hexS

end S_LinearMap_exists_ker_linearEquiv_and_quotient_linearEquiv_of_surjective_of_forall_exact
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_ker_linearEquiv_and_quotient_linearEquiv_of_surjective_of_forall_exact.lean
section
set_option autoImplicit false

universe u v

theorem LinearMap.exists_ker_linearEquiv_and_quotient_linearEquiv_of_surjective_of_forall_exact
    {R : Type u} [CommRing R] {C D : ℕ → Type v}
    [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)] [∀ n, AddCommGroup (D n)] [∀ n, Module R (D n)]
    (dC : ∀ n, C n →ₗ[R] C (n + 1)) (dD : ∀ n, D n →ₗ[R] D (n + 1)) (f : ∀ n, C n →ₗ[R] D n)
    (hf : ∀ (n : ℕ) (x : C n), f (n + 1) (dC n x) = dD n (f n x))
    (hdC : ∀ (n : ℕ) (x : C n), dC (n + 1) (dC n x) = 0)
    (hsurj : ∀ n, Function.Surjective (f n))
    (hex0 : ∀ x : C 0, f 0 x = 0 → dC 0 x = 0 → x = 0)
    (hexS : ∀ (n : ℕ) (x : C (n + 1)), f (n + 1) x = 0 → dC (n + 1) x = 0 →
      ∃ y : C n, f n y = 0 ∧ dC n y = x) :
    (∃ e : LinearMap.ker (dC 0) ≃ₗ[R] LinearMap.ker (dD 0), ∀ x : LinearMap.ker (dC 0), (e x : D 0) = f 0 x) ∧
    ∀ n : ℕ, ∃ e : (LinearMap.ker (dC (n + 1)) ⧸
        (LinearMap.range (dC n)).comap (LinearMap.ker (dC (n + 1))).subtype) ≃ₗ[R]
      (LinearMap.ker (dD (n + 1)) ⧸ (LinearMap.range (dD n)).comap (LinearMap.ker (dD (n + 1))).subtype),
      ∀ (x : LinearMap.ker (dC (n + 1))) (y : LinearMap.ker (dD (n + 1))), (y : D (n + 1)) = f (n + 1) x →
        e (Submodule.Quotient.mk x) = Submodule.Quotient.mk y := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_ker_linearEquiv_and_quotient_linearEquiv_of_surjective_of_forall_exact.solution

end
