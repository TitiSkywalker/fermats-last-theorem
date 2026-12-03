import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_ringHom_integralClosure_int_apply_eq_of_isPrimitiveRoot

set_option autoImplicit false
set_option linter.unusedVariables false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 8000000

open Polynomial

namespace RedIntClosure

local notation "ℤ̄" => (integralClosure ℤ ℂ)

theorem main (ℓ : ℕ) [Fact ℓ.Prime] (M : ℕ) [NeZero M] (hℓM : ¬ ℓ ∣ M)
    (K : Type*) [Field K] [IsAlgClosed K] [CharP K ℓ]
    (ζ : K) (hζ : IsPrimitiveRoot ζ M) :
    ∃ φ : ℤ̄ →+* K, ∀ z : ℤ̄, (z : ℂ) = Complex.exp (2 * Real.pi * Complex.I / M) → φ z = ζ := by
  classical
  haveI hMK : NeZero (M : K) := ⟨by
    intro h
    rw [CharP.cast_eq_zero_iff K ℓ] at h
    exact hℓM h⟩

  set μ : ℂ := Complex.exp (2 * Real.pi * Complex.I / M) with hμdef
  have hμ : IsPrimitiveRoot μ M := Complex.isPrimitiveRoot_exp M (NeZero.ne M)
  have hμint : IsIntegral ℤ μ := hμ.isIntegral (NeZero.pos M)
  set z : ℤ̄ := ⟨μ, hμint⟩ with hzdef
  have hval : Function.Injective (algebraMap ℤ̄ ℂ) := Subtype.val_injective
  have hz : IsIntegral ℤ z := (isIntegral_algHom_iff (integralClosure ℤ ℂ).val hval).mp hμint
  have hmin : minpoly ℤ z = cyclotomic M ℤ := by
    rw [← minpoly.algebraMap_eq hval z]
    exact (cyclotomic_eq_minpoly hμ (NeZero.pos M)).symm

  have hζroot : Polynomial.eval₂ (Int.castRingHom K) ζ (minpoly ℤ z) = 0 := by
    rw [hmin, eval₂_eq_eval_map, map_cyclotomic_int, ← IsRoot.def, isRoot_cyclotomic_iff]
    exact hζ
  set A₀ : Subalgebra ℤ ℤ̄ := Algebra.adjoin ℤ ({z} : Set ℤ̄) with hA₀
  set φ₁ : A₀ →+* K :=
    (AdjoinRoot.lift (Int.castRingHom K) ζ hζroot).comp
      (minpoly.equivAdjoin hz).symm.toRingEquiv.toRingHom with hφ₁
  have hzA₀ : z ∈ A₀ := Algebra.self_mem_adjoin_singleton ℤ z
  have hφ₁z : φ₁ ⟨z, hzA₀⟩ = ζ := by
    have e : (minpoly.equivAdjoin hz).symm ⟨z, hzA₀⟩ = AdjoinRoot.root (minpoly ℤ z) := by
      rw [AlgEquiv.symm_apply_eq]
      apply Subtype.ext
      rw [minpoly.coe_equivAdjoin]
      exact (AdjoinRoot.Minpoly.coe_toAdjoin_mk_X).symm
    rw [hφ₁, RingHom.comp_apply]
    change AdjoinRoot.lift (Int.castRingHom K) ζ hζroot ((minpoly.equivAdjoin hz).symm ⟨z, hzA₀⟩) = ζ
    rw [e, AdjoinRoot.lift_root]

  set 𝔭 : Ideal A₀ := RingHom.ker φ₁ with h𝔭
  haveI : 𝔭.IsPrime := RingHom.ker_isPrime φ₁
  haveI : Algebra.IsIntegral A₀ ℤ̄ := Algebra.IsIntegral.tower_top (R := ℤ)
  have hinjA : Function.Injective (algebraMap A₀ ℤ̄) := Subtype.val_injective
  obtain ⟨𝔔, -, h𝔔, hcomap⟩ := Ideal.exists_ideal_over_prime_of_isIntegral 𝔭 (⊥ : Ideal ℤ̄) (by
    intro a ha
    rw [Ideal.mem_comap, Ideal.mem_bot] at ha
    have : a = 0 := hinjA (by rw [ha, map_zero])
    rw [this]; exact zero_mem _)
  haveI := h𝔔

  set k₀ : Type _ := A₀ ⧸ 𝔔.comap (algebraMap A₀ ℤ̄) with hk₀
  set ι : (A₀ ⧸ 𝔔.comap (algebraMap A₀ ℤ̄)) →+* K :=
    Ideal.Quotient.lift _ φ₁ (fun a ha => by rwa [hcomap] at ha) with hι
  have hιinj : Function.Injective ι := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective a
    rw [hι, Ideal.Quotient.lift_mk] at ha
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (by rw [hcomap]; exact ha)
  letI algK : Algebra k₀ K := ι.toAlgebra
  letI algQ : Algebra k₀ (ℤ̄ ⧸ 𝔔) := Ideal.quotientAlgebra
  letI smulK : SMul k₀ K := algK.toSMul
  letI smulQ : SMul k₀ (ℤ̄ ⧸ 𝔔) := algQ.toSMul
  letI modK : Module k₀ K := algK.toModule
  letI modQ : Module k₀ (ℤ̄ ⧸ 𝔔) := algQ.toModule
  haveI : IsDomain (ℤ̄ ⧸ 𝔔) := Ideal.Quotient.isDomain 𝔔
  haveI domk₀ : IsDomain k₀ := Ideal.Quotient.isDomain _
  haveI fQ : FaithfulSMul k₀ (ℤ̄ ⧸ 𝔔) :=
    (faithfulSMul_iff_algebraMap_injective k₀ (ℤ̄ ⧸ 𝔔)).mpr Ideal.algebraMap_quotient_injective
  haveI fK : FaithfulSMul k₀ K := (faithfulSMul_iff_algebraMap_injective k₀ K).mpr hιinj
  haveI tQ : Module.IsTorsionFree k₀ (ℤ̄ ⧸ 𝔔) := FaithfulSMul.to_isTorsionFree k₀ (ℤ̄ ⧸ 𝔔)
  haveI tK : Module.IsTorsionFree k₀ K := FaithfulSMul.to_isTorsionFree k₀ K
  haveI hint : Algebra.IsIntegral k₀ (ℤ̄ ⧸ 𝔔) := Algebra.IsIntegral.quotient
  haveI halg : Algebra.IsAlgebraic k₀ (ℤ̄ ⧸ 𝔔) := Algebra.IsIntegral.isAlgebraic

  set Λ : (ℤ̄ ⧸ 𝔔) →ₐ[k₀] K := IsAlgClosed.lift (M := K) (R := k₀) (S := ℤ̄ ⧸ 𝔔) with hΛ
  refine ⟨Λ.toRingHom.comp (Ideal.Quotient.mk 𝔔), fun w hw => ?_⟩
  have hwz : w = z := Subtype.ext hw
  rw [hwz, RingHom.comp_apply]
  have e1 : Ideal.Quotient.mk 𝔔 z = @algebraMap k₀ (ℤ̄ ⧸ 𝔔) _ _ algQ (Ideal.Quotient.mk _ ⟨z, hzA₀⟩) := by
    rw [show @algebraMap k₀ (ℤ̄ ⧸ 𝔔) _ _ algQ = Ideal.quotientMap 𝔔 (algebraMap A₀ ℤ̄) le_rfl from rfl,
      Ideal.quotientMap_mk]
    rfl
  rw [e1, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, AlgHom.commutes]
  change ι (Ideal.Quotient.mk _ ⟨z, hzA₀⟩) = ζ
  rw [hι, Ideal.Quotient.lift_mk, hφ₁z]

end RedIntClosure

theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (M : ℕ) [NeZero M] (hℓM : ¬ ℓ ∣ M)
    (K : Type*) [Field K] [IsAlgClosed K] [CharP K ℓ]
    (ζ : K) (hζ : IsPrimitiveRoot ζ M) :
    ∃ φ : integralClosure ℤ ℂ →+* K,
      ∀ z : integralClosure ℤ ℂ,
        (z : ℂ) = Complex.exp (2 * Real.pi * Complex.I / M) → φ z = ζ :=
  RedIntClosure.main ℓ M hℓM K ζ hζ

end S_Complex_exists_ringHom_integralClosure_int_apply_eq_of_isPrimitiveRoot
end P2MW

-- merged from Theorems/Thm_Complex_exists_ringHom_integralClosure_int_apply_eq_of_isPrimitiveRoot.lean
section
theorem Complex.exists_ringHom_integralClosure_int_apply_eq_of_isPrimitiveRoot
    (ℓ : ℕ) [Fact ℓ.Prime] (M : ℕ) [NeZero M] (hℓM : ¬ ℓ ∣ M)
    (K : Type*) [Field K] [IsAlgClosed K] [CharP K ℓ]
    (ζ : K) (hζ : IsPrimitiveRoot ζ M) :
    ∃ φ : integralClosure ℤ ℂ →+* K,
      ∀ z : integralClosure ℤ ℂ,
        (z : ℂ) = Complex.exp (2 * Real.pi * Complex.I / M) → φ z = ζ := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_ringHom_integralClosure_int_apply_eq_of_isPrimitiveRoot.solution

end
