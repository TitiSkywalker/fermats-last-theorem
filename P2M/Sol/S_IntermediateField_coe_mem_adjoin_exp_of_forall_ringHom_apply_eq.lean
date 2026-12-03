import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UnitDisc.Basic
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_IntermediateField_coe_mem_adjoin_exp_of_forall_ringHom_apply_eq

set_option autoImplicit false

open IntermediateField

theorem solution
    (N p : ℕ) [NeZero N] (hp : p ∣ N)
    (z : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)))
    (hz : ∀ s : ℕ, s.Coprime N → s ≡ 1 [MOD p] →
      ∀ φ : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)) →+* ℂ,
        (∀ w : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)),
            (w : ℂ) = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ)) →
            φ w = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ)) ^ s) →
        φ z = z) :
    (z : ℂ) ∈ IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (p : ℂ))} : Set ℂ) := by
  classical
  let ζN : ℂ := Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))
  let K : IntermediateField ℚ ℂ := IntermediateField.adjoin ℚ ({ζN} : Set ℂ)
  change ((z : K) : ℂ) ∈ _
  have hN0 : N ≠ 0 := NeZero.ne N
  have hζ : IsPrimitiveRoot ζN N := Complex.isPrimitiveRoot_exp N hN0
  obtain ⟨M, hM⟩ := hp
  have hp0 : p ≠ 0 := by rintro rfl; simp at hM; exact hN0 hM
  have hM0 : M ≠ 0 := by rintro rfl; simp at hM; exact hN0 hM

  have hint : IsIntegral ℚ ζN := (hζ.isIntegral (Nat.pos_of_ne_zero hN0)).tower_top
  haveI : IsCyclotomicExtension {N} ℚ K := by
    have h1 : IsCyclotomicExtension {N} ℚ ↥(Algebra.adjoin ℚ ({ζN} : Set ℂ)) := IsPrimitiveRoot.adjoin_isCyclotomicExtension ℚ hζ
    have heq : Algebra.adjoin ℚ ({ζN} : Set ℂ) = K.toSubalgebra :=
      (IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hint.isAlgebraic).symm
    haveI := h1
    exact IsCyclotomicExtension.equiv {N} ℚ ↥(Algebra.adjoin ℚ ({ζN} : Set ℂ)) (Subalgebra.equivOfEq _ _ heq)
  haveI : FiniteDimensional ℚ K := IntermediateField.adjoin.finiteDimensional hint
  haveI : IsGalois ℚ K := IsCyclotomicExtension.isGalois {N} ℚ K

  let ζK : K := ⟨ζN, IntermediateField.mem_adjoin_simple_self ℚ ζN⟩
  have hζK : IsPrimitiveRoot ζK N := hζ.of_map_of_injective (f := (algebraMap K ℂ)) (algebraMap K ℂ).injective
  let ζpK : K := ζK ^ M
  have hζp : ((ζpK : K) : ℂ) = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (p : ℂ)) := by
    show Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ)) ^ M = _
    rw [← Complex.exp_nat_mul, hM]
    congr 1
    have : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp0
    have : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM0
    push_cast
    field_simp
  let E : IntermediateField ℚ K := IntermediateField.adjoin ℚ ({ζpK} : Set K)

  have hfix : z ∈ IntermediateField.fixedField E.fixingSubgroup := by
    rw [IntermediateField.mem_fixedField_iff]
    intro σ hσ
    have hσp : σ ζpK = ζpK := by
      have := (IntermediateField.mem_fixingSubgroup_iff _ _).mp hσ
      exact this ζpK (IntermediateField.mem_adjoin_simple_self ℚ ζpK)

    have hσζ : IsPrimitiveRoot (σ ζK) N := hζK.map_of_injective σ.injective
    obtain ⟨s, hsN, hs⟩ := hζK.eq_pow_of_pow_eq_one hσζ.pow_eq_one
    have hscop : s.Coprime N := by
      have := hs ▸ hσζ
      exact (hζK.pow_iff_coprime (Nat.pos_of_ne_zero hN0) s).mp this

    have hs1 : s ≡ 1 [MOD p] := by
      have h1 : ζK ^ (M * s) = ζK ^ M := by
        rw [pow_mul', hs, ← map_pow]; exact hσp
      rcases Nat.eq_zero_or_pos s with rfl | hspos
      ·
        have hN1 : N = 1 := by simpa using hscop
        have hp1 : p = 1 := Nat.eq_one_of_mul_eq_one_right (hM.symm.trans hN1)
        subst hp1
        exact Nat.modEq_one
      · have h2 : ζK ^ (M * (s - 1)) = 1 := by
          have hsplit : M * s = M * (s - 1) + M := by
            rw [Nat.mul_sub, Nat.mul_one, Nat.sub_add_cancel (Nat.le_mul_of_pos_right M hspos)]
          rw [hsplit, pow_add] at h1
          exact (mul_eq_right₀ (pow_ne_zero _ (hζK.ne_zero hN0))).mp h1
        have h3 : N ∣ M * (s - 1) := (hζK.pow_eq_one_iff_dvd _).mp h2
        rw [hM] at h3
        have h4 : p ∣ s - 1 := by
          obtain ⟨t, ht⟩ := h3
          refine ⟨t, Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hM0) ?_⟩
          rw [ht]; ring
        exact ((Nat.modEq_iff_dvd' hspos).mpr h4).symm

    have := hz s hscop hs1 ((algebraMap K ℂ).comp σ.toAlgHom.toRingHom) (by
      intro w hw
      have : w = ζK := Subtype.ext hw
      subst this
      show ((σ ζK : K) : ℂ) = ζN ^ s
      rw [← hs]; rfl)
    exact Subtype.ext this
  rw [IsGalois.fixedField_fixingSubgroup] at hfix

  have hmap : ((z : K) : ℂ) ∈ (ℚ⟮ζpK⟯).map (IntermediateField.val K) := ⟨z, hfix, rfl⟩
  erw [IntermediateField.adjoin_map] at hmap
  have hmem : ((z : K) : ℂ) ∈ ℚ⟮((ζpK : K) : ℂ)⟯ := by simpa using hmap
  rwa [hζp] at hmem

end S_IntermediateField_coe_mem_adjoin_exp_of_forall_ringHom_apply_eq
end P2MW

-- merged from Theorems/Thm_IntermediateField_coe_mem_adjoin_exp_of_forall_ringHom_apply_eq.lean
section
set_option autoImplicit false

theorem IntermediateField.coe_mem_adjoin_exp_of_forall_ringHom_apply_eq
    (N p : ℕ) [NeZero N] (hp : p ∣ N)
    (z : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)))
    (hz : ∀ s : ℕ, s.Coprime N → s ≡ 1 [MOD p] →
      ∀ φ : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)) →+* ℂ,
        (∀ w : ↥(IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ))} : Set ℂ)),
            (w : ℂ) = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ)) →
            φ w = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (N : ℂ)) ^ s) →
        φ z = z) :
    (z : ℂ) ∈ IntermediateField.adjoin ℚ ({Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (p : ℂ))} : Set ℂ) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_coe_mem_adjoin_exp_of_forall_ringHom_apply_eq.solution

end
