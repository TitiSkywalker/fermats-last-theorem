import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_Etale_exists_isIdempotentElem_mul_eq_mul_and_not_mem_iff

set_option autoImplicit false

open scoped TensorProduct

namespace SepIdempotent

variable {S B C : Type} [CommRing S] [CommRing B] [CommRing C] [Algebra S B] [Algebra S C]

theorem elem_mul_elem [Algebra.FormallyUnramified S B] [Algebra.EssFiniteType S B] :
    Algebra.FormallyUnramified.elem S B * Algebra.FormallyUnramified.elem S B = Algebra.FormallyUnramified.elem S B := by
  set t := Algebra.FormallyUnramified.elem S B with ht
  have h1 : 1 - t ∈ KaehlerDifferential.ideal S B := by
    simp only [KaehlerDifferential.ideal, RingHom.mem_ker, map_sub, map_one]
    rw [sub_eq_zero]
    exact (Algebra.FormallyUnramified.lmul_elem (R := S) (S := B)).symm
  have hkill : ∀ z ∈ KaehlerDifferential.ideal S B, z * t = 0 := by
    intro z hz
    rw [← KaehlerDifferential.span_range_eq_ideal] at hz
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hz
    · rintro _ ⟨s, rfl⟩
      exact Algebra.FormallyUnramified.one_tmul_sub_tmul_one_mul_elem (R := S) s
    · exact zero_mul _
    · intro a b _ _ ha hb; rw [add_mul, ha, hb, add_zero]
    · intro r a _ ha; rw [smul_eq_mul, mul_assoc, ha, mul_zero]
  have := hkill _ h1
  rw [sub_mul, one_mul, sub_eq_zero] at this
  exact this.symm

end SepIdempotent

theorem solution
    {S B C : Type} [CommRing S] [CommRing B] [CommRing C] [Algebra S B] [Algebra S C] [Algebra.Etale S B]
    (x y : B →ₐ[S] C) :
    ∃ e : C, IsIdempotentElem e ∧ (∀ b : B, e * x b = e * y b) ∧
      (algebraMap C (Localization.Away e)).comp x.toRingHom = (algebraMap C (Localization.Away e)).comp y.toRingHom ∧
      (∀ 𝔭 : Ideal C, 𝔭.IsPrime → (e ∉ 𝔭 ↔ ∀ b : B, x b - y b ∈ 𝔭)) ∧
      (∀ (k : Type) [Field k] (χ : C →+* k), χ.comp x.toRingHom = χ.comp y.toRingHom → χ e = 1) := by
  classical
  haveI : Algebra.FormallyUnramified S B := inferInstance
  haveI : Algebra.EssFiniteType S B := inferInstance
  set t := Algebra.FormallyUnramified.elem S B with ht
  let Φ : B ⊗[S] B →ₐ[S] C := Algebra.TensorProduct.productMap x y

  have hidem : IsIdempotentElem (Φ t) := by
    show Φ t * Φ t = Φ t
    rw [← map_mul, SepIdempotent.elem_mul_elem]

  have hxy : ∀ b : B, Φ t * x b = Φ t * y b := by
    intro b
    have h1 : Φ (t * (b ⊗ₜ[S] (1 : B))) = Φ t * x b := by
      rw [map_mul, Algebra.TensorProduct.productMap_left_apply]
    have h2 : Φ (t * ((1 : B) ⊗ₜ[S] b)) = Φ t * y b := by
      rw [map_mul, Algebra.TensorProduct.productMap_right_apply]
    rw [← h1, ← h2, mul_comm t, mul_comm t, Algebra.FormallyUnramified.one_tmul_mul_elem]

  have hcrit : ∀ 𝔭 : Ideal C, 𝔭.IsPrime → (Φ t ∉ 𝔭 ↔ ∀ b : B, x b - y b ∈ 𝔭) := by
    intro 𝔭 h𝔭
    constructor
    · intro he b
      have h0 : Φ t * (x b - y b) ∈ 𝔭 := by rw [mul_sub, hxy b, sub_self]; exact 𝔭.zero_mem
      rcases h𝔭.mem_or_mem h0 with h | h
      · exact absurd h he
      · exact h
    · intro hb he

      apply h𝔭.ne_top
      rw [Ideal.eq_top_iff_one]
      let q : C →+* C ⧸ 𝔭 := Ideal.Quotient.mk 𝔭
      have hq : ∀ z : B ⊗[S] B, q (Φ z) = q (x (Algebra.TensorProduct.lmul' S z)) := by
        intro z
        induction z using TensorProduct.induction_on with
        | zero => simp
        | tmul a b =>
          rw [Algebra.TensorProduct.productMap_apply_tmul, Algebra.TensorProduct.lmul'_apply_tmul, map_mul, map_mul,
            map_mul]
          congr 1
          exact (Ideal.Quotient.eq.mpr (hb b)).symm
        | add a b ha hb' => simp only [map_add, ha, hb']
      have h1 : q (Φ t) = 1 := by rw [hq, Algebra.FormallyUnramified.lmul_elem, map_one, map_one]
      have h0 : q (Φ t) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr he
      rw [h0] at h1
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_one]
      exact h1.symm
  refine ⟨Φ t, hidem, hxy, ?_, hcrit, ?_⟩
  ·
    ext b
    show algebraMap C (Localization.Away (Φ t)) (x b) = algebraMap C (Localization.Away (Φ t)) (y b)
    have hu : IsUnit (algebraMap C (Localization.Away (Φ t)) (Φ t)) := IsLocalization.Away.algebraMap_isUnit (Φ t)
    apply hu.mul_left_cancel
    rw [← map_mul, ← map_mul, hxy b]
  ·
    intro k _ χ hχ
    have hker : ∀ b : B, x b - y b ∈ RingHom.ker χ := by
      intro b
      rw [RingHom.mem_ker, map_sub, sub_eq_zero]
      exact congrArg (fun f : B →+* k => f b) hχ
    have hne : Φ t ∉ RingHom.ker χ := (hcrit _ (RingHom.ker_isPrime χ)).mpr hker
    rw [RingHom.mem_ker] at hne
    have hid : IsIdempotentElem (χ (Φ t)) := hidem.map χ
    rcases IsIdempotentElem.iff_eq_zero_or_one.mp hid with h | h
    · exact absurd h hne
    · exact h

end S_Algebra_Etale_exists_isIdempotentElem_mul_eq_mul_and_not_mem_iff
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_exists_isIdempotentElem_mul_eq_mul_and_not_mem_iff.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.Etale.exists_isIdempotentElem_mul_eq_mul_and_not_mem_iff
    {S B C : Type} [CommRing S] [CommRing B] [CommRing C] [Algebra S B] [Algebra S C] [Algebra.Etale S B]
    (x y : B →ₐ[S] C) :
    ∃ e : C, IsIdempotentElem e ∧ (∀ b : B, e * x b = e * y b) ∧
      (algebraMap C (Localization.Away e)).comp x.toRingHom = (algebraMap C (Localization.Away e)).comp y.toRingHom ∧
      (∀ 𝔭 : Ideal C, 𝔭.IsPrime → (e ∉ 𝔭 ↔ ∀ b : B, x b - y b ∈ 𝔭)) ∧
      (∀ (k : Type) [Field k] (χ : C →+* k), χ.comp x.toRingHom = χ.comp y.toRingHom → χ e = 1) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_exists_isIdempotentElem_mul_eq_mul_and_not_mem_iff.solution

end
