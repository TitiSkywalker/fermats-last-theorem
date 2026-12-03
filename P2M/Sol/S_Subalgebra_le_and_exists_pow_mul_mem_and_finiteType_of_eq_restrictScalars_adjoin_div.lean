import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_le_and_exists_pow_mul_mem_and_finiteType_of_eq_restrictScalars_adjoin_div

set_option autoImplicit false

namespace BlowupChartBasic

variable {A K : Type*} [CommRing A] [Field K] [Algebra A K]

def genSet (C : Subalgebra A K) (J : Ideal ↥C) (t : A) : Set K :=
  {x : K | ∃ i ∈ J, x * algebraMap A K t = ((i : ↥C) : K)}

theorem coe_mem_adjoin (C : Subalgebra A K) (S : Set K) (c : ↥C) :
    (c : K) ∈ Algebra.adjoin (↥C) S :=
  Subalgebra.algebraMap_mem (Algebra.adjoin (↥C) S) c

theorem exists_pow_mul_mem (C : Subalgebra A K) (J : Ideal ↥C) (t : A) {b : K}
    (hb : b ∈ Algebra.adjoin (↥C) (genSet C J t)) :
    ∃ n : ℕ, algebraMap A K t ^ n * b ∈ C := by
  induction hb using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, -, hi⟩ := hx
    exact ⟨1, by rw [pow_one, mul_comm, hi]; exact i.2⟩
  | algebraMap c => exact ⟨0, by rw [pow_zero, one_mul]; exact c.2⟩
  | add x y _ _ hx hy =>
    obtain ⟨m, hm⟩ := hx
    obtain ⟨n, hn⟩ := hy
    refine ⟨m + n, ?_⟩
    have : algebraMap A K t ^ (m + n) * (x + y) =
        algebraMap A K t ^ n * (algebraMap A K t ^ m * x) +
          algebraMap A K t ^ m * (algebraMap A K t ^ n * y) := by ring
    rw [this]
    exact add_mem (mul_mem (pow_mem (C.algebraMap_mem t) n) hm)
      (mul_mem (pow_mem (C.algebraMap_mem t) m) hn)
  | mul x y _ _ hx hy =>
    obtain ⟨m, hm⟩ := hx
    obtain ⟨n, hn⟩ := hy
    refine ⟨m + n, ?_⟩
    have : algebraMap A K t ^ (m + n) * (x * y) =
        (algebraMap A K t ^ m * x) * (algebraMap A K t ^ n * y) := by ring
    rw [this]
    exact mul_mem hm hn

theorem div_mem_genSet {C : Subalgebra A K} {J : Ideal ↥C} {t : A}
    (ht0 : algebraMap A K t ≠ 0) {i : ↥C} (hi : i ∈ J) :
    ((i : ↥C) : K) * (algebraMap A K t)⁻¹ ∈ genSet C J t :=
  ⟨i, hi, by rw [mul_assoc, inv_mul_cancel₀ ht0, mul_one]⟩

theorem adjoin_genSet_eq_adjoin_image {C : Subalgebra A K} {J : Ideal ↥C} {t : A}
    (ht0 : algebraMap A K t ≠ 0) (s : Set ↥C) (hs : Ideal.span s = J) :
    Algebra.adjoin (↥C) (genSet C J t) =
      Algebra.adjoin (↥C) ((fun i : ↥C => ((i : ↥C) : K) * (algebraMap A K t)⁻¹) '' s) := by
  apply le_antisymm
  · refine Algebra.adjoin_le ?_
    rintro x ⟨i, hi, hx⟩
    have hx' : x = ((i : ↥C) : K) * (algebraMap A K t)⁻¹ := by
      rw [← hx, mul_assoc, mul_inv_cancel₀ ht0, mul_one]
    rw [hx']
    rw [← hs] at hi
    clear hx hx'

    induction hi using Submodule.span_induction with
    | mem y hy => exact Algebra.subset_adjoin ⟨y, hy, rfl⟩
    | zero => rw [ZeroMemClass.coe_zero, zero_mul]; exact zero_mem _
    | add y z _ _ hy hz =>
      rw [Subalgebra.coe_add, add_mul]; exact add_mem hy hz
    | smul c y _ hy =>
      rw [smul_eq_mul, Subalgebra.coe_mul, mul_assoc]
      have : (c : K) * (((y : ↥C) : K) * (algebraMap A K t)⁻¹) =
          c • (((y : ↥C) : K) * (algebraMap A K t)⁻¹) := rfl
      rw [this]
      exact Subalgebra.smul_mem _ hy c
  · refine Algebra.adjoin_le ?_
    rintro x ⟨i, hi, rfl⟩
    exact Algebra.subset_adjoin (div_mem_genSet ht0 (hs ▸ Ideal.subset_span hi))

theorem finiteType_adjoin_genSet {C : Subalgebra A K} {J : Ideal ↥C} {t : A}
    (ht0 : algebraMap A K t ≠ 0) (hJ : J.FG) :
    Algebra.FiniteType (↥C) ↥(Algebra.adjoin (↥C) (genSet C J t)) := by
  classical
  obtain ⟨s, hs⟩ := hJ
  rw [adjoin_genSet_eq_adjoin_image ht0 (s : Set ↥C) hs, ← Finset.coe_image]
  exact (Subalgebra.fg_iff_finiteType _).mp (Subalgebra.fg_adjoin_finset _)

end BlowupChartBasic

open BlowupChartBasic in

theorem solution
    {A K : Type*} [CommRing A] [Field K] [Algebra A K]
    (C : Subalgebra A K) (J : Ideal ↥C) (t : A)
    (ht0 : algebraMap A K t ≠ 0)
    (B : Subalgebra A K)
    (hB : B = (Algebra.adjoin ↥C {x : K | ∃ i ∈ J, x * algebraMap A K t = ((i : ↥C) : K)}).restrictScalars A) :

    C ≤ B ∧

    (∀ b : K, b ∈ B → ∃ n : ℕ, algebraMap A K t ^ n * b ∈ C) ∧

    ((∀ f : K, ∃ g h : ↥C, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) →
      ∀ f : K, ∃ g h : ↥B, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) ∧

    (J.FG → Algebra.FiniteType A ↥C → Algebra.FiniteType A ↥B) ∧

    (∀ i : ↥C, i ∈ J → ∃ b : K, b ∈ B ∧ ((i : ↥C) : K) = algebraMap A K t * b) ∧

    (∀ Q : Ideal ↥B, algebraMap A ↥B t ∈ Q →
      ∀ i : ↥C, i ∈ J → ∀ hiB : ((i : ↥C) : K) ∈ B, (⟨((i : ↥C) : K), hiB⟩ : ↥B) ∈ Q) := by
  have hmem : ∀ b : K, b ∈ B ↔ b ∈ Algebra.adjoin (↥C) (genSet C J t) := by
    intro b; rw [hB]; rfl
  have h1 : C ≤ B := fun c hc => (hmem c).mpr (coe_mem_adjoin C _ ⟨c, hc⟩)
  have h5 : ∀ i : ↥C, i ∈ J → ∃ b : K, b ∈ B ∧ ((i : ↥C) : K) = algebraMap A K t * b := by
    intro i hi
    refine ⟨((i : ↥C) : K) * (algebraMap A K t)⁻¹, (hmem _).mpr (Algebra.subset_adjoin (div_mem_genSet ht0 hi)), ?_⟩
    rw [mul_comm, mul_assoc, inv_mul_cancel₀ ht0, mul_one]
  refine ⟨h1, ?_, ?_, ?_, h5, ?_⟩
  · intro b hb
    exact exists_pow_mul_mem C J t ((hmem b).mp hb)
  · intro hfrac f
    obtain ⟨g, h, hh, hf⟩ := hfrac f
    exact ⟨⟨(g : K), h1 g.2⟩, ⟨(h : K), h1 h.2⟩, hh, hf⟩
  · intro hJ hC
    haveI := hC
    haveI : Algebra.FiniteType (↥C) ↥(Algebra.adjoin (↥C) (genSet C J t)) := finiteType_adjoin_genSet ht0 hJ
    have hAB' : Algebra.FiniteType A ↥(Algebra.adjoin (↥C) (genSet C J t)) :=
      Algebra.FiniteType.trans (S := ↥C) hC inferInstance

    subst hB
    let e : ↥(Algebra.adjoin (↥C) (genSet C J t)) →ₐ[A]
        ↥((Algebra.adjoin (↥C) (genSet C J t)).restrictScalars A) :=
      { toFun := fun x => ⟨x.1, x.2⟩
        map_one' := rfl
        map_mul' := fun _ _ => rfl
        map_zero' := rfl
        map_add' := fun _ _ => rfl
        commutes' := fun _ => rfl }
    exact hAB'.of_surjective e (fun y => ⟨⟨y.1, y.2⟩, rfl⟩)
  · intro Q htQ i hi hiB
    obtain ⟨b, hbB, hib⟩ := h5 i hi
    have : (⟨((i : ↥C) : K), hiB⟩ : ↥B) = algebraMap A ↥B t * ⟨b, hbB⟩ := by
      apply Subtype.ext
      rw [Subalgebra.coe_mul, Subalgebra.coe_algebraMap]
      exact hib
    rw [this]
    exact Ideal.mul_mem_right _ _ htQ

end S_Subalgebra_le_and_exists_pow_mul_mem_and_finiteType_of_eq_restrictScalars_adjoin_div
end P2MW

-- merged from Theorems/Thm_Subalgebra_le_and_exists_pow_mul_mem_and_finiteType_of_eq_restrictScalars_adjoin_div.lean
section
set_option autoImplicit false

theorem Subalgebra.le_and_exists_pow_mul_mem_and_finiteType_of_eq_restrictScalars_adjoin_div
    {A K : Type*} [CommRing A] [Field K] [Algebra A K]
    (C : Subalgebra A K) (J : Ideal ↥C) (t : A)
    (ht0 : algebraMap A K t ≠ 0)
    (B : Subalgebra A K)
    (hB : B = (Algebra.adjoin ↥C {x : K | ∃ i ∈ J, x * algebraMap A K t = ((i : ↥C) : K)}).restrictScalars A) :

    C ≤ B ∧

    (∀ b : K, b ∈ B → ∃ n : ℕ, algebraMap A K t ^ n * b ∈ C) ∧

    ((∀ f : K, ∃ g h : ↥C, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) →
      ∀ f : K, ∃ g h : ↥B, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) ∧

    (J.FG → Algebra.FiniteType A ↥C → Algebra.FiniteType A ↥B) ∧

    (∀ i : ↥C, i ∈ J → ∃ b : K, b ∈ B ∧ ((i : ↥C) : K) = algebraMap A K t * b) ∧

    (∀ Q : Ideal ↥B, algebraMap A ↥B t ∈ Q →
      ∀ i : ↥C, i ∈ J → ∀ hiB : ((i : ↥C) : K) ∈ B, (⟨((i : ↥C) : K), hiB⟩ : ↥B) ∈ Q) := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_le_and_exists_pow_mul_mem_and_finiteType_of_eq_restrictScalars_adjoin_div.solution

end
