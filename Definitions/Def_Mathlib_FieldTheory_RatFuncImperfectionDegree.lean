import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.Relrank
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Algebra.LinearMapCompletion

set_option autoImplicit false

noncomputable section

open Polynomial

section Bridges

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

theorem IntermediateField.finrank_toSubfield_eq (E : IntermediateField K L) :
    Module.finrank E.toSubfield L = Module.finrank E L :=
  Algebra.finrank_eq_of_equiv_equiv
    (⟨⟨fun x => ⟨x.1, x.2⟩, fun x => ⟨x.1, x.2⟩, fun _ => rfl, fun _ => rfl⟩,
      fun _ _ => rfl, fun _ _ => rfl⟩ : E.toSubfield ≃+* E)
    (RingEquiv.refl L) (by ext x; rfl)

theorem IntermediateField.aeval_mem_adjoin_singleton (y : L) (r : Polynomial K) :
    Polynomial.aeval y r ∈ IntermediateField.adjoin K {y} :=
  IntermediateField.algebra_adjoin_le_adjoin K {y}
    (by rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨r, rfl⟩)

theorem finrank_fieldRange_algebraMap (K L : Type*) [Field K] [Field L] [Algebra K L] :
    Module.finrank (algebraMap K L).fieldRange L = Module.finrank K L :=
  (Algebra.finrank_eq_of_equiv_equiv (algebraMap K L).rangeRestrictFieldEquiv
    (RingEquiv.refl L) (by ext x; rfl)).symm

end Bridges

section Transport

variable {F F' : Type*} [Field F] [Field F'] (ℓ : ℕ) [Fact ℓ.Prime]

end Transport

section Engine

variable (K F : Type*) [Field K] [Field F] [Algebra K F]
variable (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ] [CharP F ℓ]

theorem finrank_fieldRange_frobenius_eq_of_finiteDimensional [FiniteDimensional K F] :
    Module.finrank (frobenius F ℓ).fieldRange F
      = Module.finrank (frobenius K ℓ).fieldRange K := by

  set i : K →+* F := algebraMap K F with hi

  set KF : Subfield F := i.fieldRange with hKF

  set Kp : Subfield F := KF.map (frobenius F ℓ) with hKp

  have hcomm : (frobenius F ℓ).comp i = i.comp (frobenius K ℓ) := by
    ext x
    simp only [RingHom.comp_apply, frobenius_def, map_pow]

  have hKpKF : Kp ≤ KF := by
    rintro y hy
    rw [hKp, Subfield.mem_map] at hy
    obtain ⟨z, hz, rfl⟩ := hy
    rw [hKF, RingHom.mem_fieldRange] at hz ⊢
    obtain ⟨x, rfl⟩ := hz
    exact ⟨x ^ ℓ, by rw [map_pow]; rfl⟩
  have hKpFp : Kp ≤ (frobenius F ℓ).fieldRange := by
    rintro y hy
    rw [hKp, Subfield.mem_map] at hy
    obtain ⟨z, _, rfl⟩ := hy
    exact ⟨z, rfl⟩

  have T1 := Subfield.relfinrank_mul_finrank_top hKpKF
  have T2 := Subfield.relfinrank_mul_finrank_top hKpFp

  have S3 : Subfield.relfinrank Kp (frobenius F ℓ).fieldRange = Module.finrank KF F := by
    rw [hKp, RingHom.fieldRange_eq_map (frobenius F ℓ), Subfield.relfinrank_map_map,
      Subfield.relfinrank_top_right]

  have hKp' : Kp = ((frobenius K ℓ).fieldRange).map i := by
    rw [hKp, hKF, RingHom.fieldRange_eq_map i, Subfield.map_map, hcomm, ← Subfield.map_map,
      ← RingHom.fieldRange_eq_map]
  have hKF' : KF = (⊤ : Subfield K).map i := by
    rw [hKF, RingHom.fieldRange_eq_map]
  have S4 : Subfield.relfinrank Kp KF = Module.finrank (frobenius K ℓ).fieldRange K := by
    rw [hKp', hKF', Subfield.relfinrank_map_map, Subfield.relfinrank_top_right]

  have S5 : Module.finrank KF F = Module.finrank K F := by
    rw [hKF, hi]
    exact finrank_fieldRange_algebraMap K F
  have hpos : 0 < Module.finrank KF F := by
    rw [S5]
    exact Module.finrank_pos

  have h1 := T1.trans T2.symm
  rw [S3, S4] at h1

  rw [mul_comm (Module.finrank (frobenius K ℓ).fieldRange K)] at h1
  exact (Nat.eq_of_mul_eq_mul_left hpos h1).symm

end Engine

namespace RatFunc

section AnyField

variable (K : Type*) [Field K]

@[simp]
theorem num_X_pow (n : ℕ) : (RatFunc.X ^ n : RatFunc K).num = Polynomial.X ^ n := by
  rw [← RatFunc.algebraMap_X, ← map_pow, RatFunc.num_algebraMap]

@[simp]
theorem denom_X_pow (n : ℕ) : (RatFunc.X ^ n : RatFunc K).denom = 1 := by
  rw [← RatFunc.algebraMap_X, ← map_pow, RatFunc.denom_algebraMap]

@[simp]
theorem intDegree_X_pow (n : ℕ) : (RatFunc.X ^ n : RatFunc K).intDegree = n := by
  rw [← RatFunc.algebraMap_X, ← map_pow, RatFunc.intDegree_polynomial,
    Polynomial.natDegree_X_pow]

theorem X_pow_ne_C {n : ℕ} (hn : n ≠ 0) (c : K) : (RatFunc.X ^ n : RatFunc K) ≠ RatFunc.C c := by
  intro h
  have hd := congrArg RatFunc.intDegree h
  rw [intDegree_X_pow, RatFunc.intDegree_C] at hd
  exact hn (by exact_mod_cast hd)

theorem finrank_adjoin_X_pow (n : ℕ) :
    Module.finrank (IntermediateField.adjoin K {(RatFunc.X ^ n : RatFunc K)}) (RatFunc K)
      = n := by
  rw [RatFunc.finrank_eq_max_natDegree (RatFunc.X ^ n : RatFunc K), num_X_pow, denom_X_pow,
    Polynomial.natDegree_X_pow, Polynomial.natDegree_one]
  exact Nat.max_eq_left (Nat.zero_le n)

theorem isIntegral_adjoin_X_pow (n : ℕ) (hn : n ≠ 0) :
    IsIntegral (IntermediateField.adjoin K {(RatFunc.X ^ n : RatFunc K)})
      (RatFunc.X : RatFunc K) :=
  (RatFunc.isAlgebraic_adjoin_simple_X (RatFunc.X ^ n)
    (fun ⟨c, hc⟩ => X_pow_ne_C K hn c hc)).isIntegral

noncomputable def powerBasisAdjoinXPow (n : ℕ) (hn : n ≠ 0) :
    PowerBasis (IntermediateField.adjoin K {(RatFunc.X ^ n : RatFunc K)}) (RatFunc K) :=
  (IntermediateField.adjoin.powerBasis (isIntegral_adjoin_X_pow K n hn)).map
    (RatFunc.IntermediateField.adjoinXEquiv
      (IntermediateField.adjoin K {(RatFunc.X ^ n : RatFunc K)}))

@[simp]
theorem powerBasisAdjoinXPow_gen (n : ℕ) (hn : n ≠ 0) :
    (powerBasisAdjoinXPow K n hn).gen = RatFunc.X := by
  simp only [powerBasisAdjoinXPow, PowerBasis.map_gen,
    IntermediateField.adjoin.powerBasis_gen]
  rfl

@[simp]
theorem powerBasisAdjoinXPow_dim (n : ℕ) (hn : n ≠ 0) :
    (powerBasisAdjoinXPow K n hn).dim = n := by
  rw [← (powerBasisAdjoinXPow K n hn).finrank, finrank_adjoin_X_pow K n]

end AnyField

section NotAPower

variable (K : Type*) [Field K]

variable (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ]

end NotAPower

section PerfectConstants

variable (K : Type*) [Field K] (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ]

theorem pow_char_aeval_X (r : Polynomial K) :
    (Polynomial.aeval (RatFunc.X : RatFunc K) r) ^ ℓ
      = Polynomial.aeval ((RatFunc.X ^ ℓ : RatFunc K)) (r.map (frobenius K ℓ)) := by
  rw [← map_pow, ← Polynomial.map_frobenius_expand (p := ℓ) r, Polynomial.map_expand,
    Polynomial.expand_aeval]

variable [PerfectRing K ℓ]

theorem mem_fieldRange_frobenius_iff (z : RatFunc K) :
    z ∈ (frobenius (RatFunc K) ℓ).fieldRange
      ↔ z ∈ IntermediateField.adjoin K {(RatFunc.X ^ ℓ : RatFunc K)} := by
  constructor
  ·
    intro hz
    obtain ⟨g, rfl⟩ := RingHom.mem_fieldRange.mp hz
    have hg : g ∈ IntermediateField.adjoin K {(RatFunc.X : RatFunc K)} := by
      rw [RatFunc.adjoin_X]
      exact IntermediateField.mem_top
    obtain ⟨r, s, rfl⟩ := (IntermediateField.mem_adjoin_simple_iff K g).mp hg
    rw [frobenius_def, div_pow, pow_char_aeval_X K ℓ r, pow_char_aeval_X K ℓ s]
    exact div_mem (IntermediateField.aeval_mem_adjoin_singleton _ _)
      (IntermediateField.aeval_mem_adjoin_singleton _ _)
  ·
    intro hz
    obtain ⟨r, s, rfl⟩ := (IntermediateField.mem_adjoin_simple_iff K z).mp hz
    have key : ∀ t : Polynomial K,
        Polynomial.aeval ((RatFunc.X ^ ℓ : RatFunc K)) t
          ∈ (frobenius (RatFunc K) ℓ).fieldRange := by
      intro t

      have hcomp : (frobenius K ℓ).comp ((frobeniusEquiv K ℓ).symm : K →+* K)
          = RingHom.id K := by
        ext x
        exact (frobeniusEquiv K ℓ).apply_symm_apply x
      have ht : (t.map ((frobeniusEquiv K ℓ).symm : K →+* K)).map (frobenius K ℓ) = t := by
        rw [Polynomial.map_map, hcomp, Polynomial.map_id]
      rw [RingHom.mem_fieldRange]
      refine ⟨Polynomial.aeval (RatFunc.X : RatFunc K)
        (t.map ((frobeniusEquiv K ℓ).symm : K →+* K)), ?_⟩
      rw [frobenius_def, pow_char_aeval_X K ℓ, ht]
    exact div_mem (key r) (key s)

theorem fieldRange_frobenius_eq_toSubfield_adjoin :
    (frobenius (RatFunc K) ℓ).fieldRange
      = (IntermediateField.adjoin K {(RatFunc.X ^ ℓ : RatFunc K)}).toSubfield := by
  ext z
  rw [IntermediateField.mem_toSubfield]
  exact mem_fieldRange_frobenius_iff K ℓ z

theorem finrank_fieldRange_frobenius :
    Module.finrank (frobenius (RatFunc K) ℓ).fieldRange (RatFunc K) = ℓ := by
  rw [fieldRange_frobenius_eq_toSubfield_adjoin K ℓ, IntermediateField.finrank_toSubfield_eq,
    finrank_adjoin_X_pow K ℓ]

end PerfectConstants

end RatFunc

section Consumer

variable {K₀ F : Type*} [Field K₀] [Field F] [Algebra K₀ F]
variable {ℓ : ℕ} [Fact ℓ.Prime] [CharP F ℓ]

end Consumer

section Gates

end Gates

end

