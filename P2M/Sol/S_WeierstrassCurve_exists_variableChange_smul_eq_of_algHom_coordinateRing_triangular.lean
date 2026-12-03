import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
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
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Coalgebra.Equiv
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

namespace P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular

set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 6400000

open Polynomial
open scoped Polynomial.Bivariate

namespace VarChangeAlgAux

variable {T : Type} [CommRing T]

noncomputable def φ₁ (v₁ r : T) : T[X] →+* T[X] := eval₂RingHom C (C v₁ * X + C r)

@[scoped simp] theorem φ₁_C (v₁ r a : T) : φ₁ v₁ r (C a) = C a := by simp [φ₁]
@[scoped simp] theorem φ₁_X (v₁ r : T) : φ₁ v₁ r X = C v₁ * X + C r := by simp [φ₁]

noncomputable def σ (v₁ v₂ r s' t : T) : T[X][Y] →+* T[X][Y] :=
  eval₂RingHom (C.comp (φ₁ v₁ r)) (C (C v₂) * X + C (C s' * X + C t))

@[scoped simp] theorem σ_C (v₁ v₂ r s' t : T) (p : T[X]) : σ v₁ v₂ r s' t (C p) = C (φ₁ v₁ r p) := by simp [σ]
@[scoped simp] theorem σ_X (v₁ v₂ r s' t : T) : σ v₁ v₂ r s' t X = C (C v₂) * X + C (C s' * X + C t) := by simp [σ]

noncomputable def Lpoly (W : WeierstrassCurve T) (v₁ v₂ r s' t : T) : T[X] :=
  C v₂ * (2 * (C s' * X + C t) + (C W.a₁ * (C v₁ * X + C r) + C W.a₃))
noncomputable def Kpoly (W : WeierstrassCurve T) (v₁ v₂ r s' t : T) : T[X] :=
  (C s' * X + C t) ^ 2 + (C W.a₁ * (C v₁ * X + C r) + C W.a₃) * (C s' * X + C t)
    - ((C v₁ * X + C r) ^ 3 + C W.a₂ * (C v₁ * X + C r) ^ 2 + C W.a₄ * (C v₁ * X + C r) + C W.a₆)

theorem σ_polynomial (W : WeierstrassCurve T) (v₁ v₂ r s' t : T) :
    σ v₁ v₂ r s' t W.toAffine.polynomial =
      C (C v₂ ^ 2) * X ^ 2 + C (Lpoly W v₁ v₂ r s' t) * X + C (Kpoly W v₁ v₂ r s' t) := by
  simp only [WeierstrassCurve.Affine.polynomial, map_add, map_sub, map_mul, map_pow, σ_C, σ_X, φ₁_C, φ₁_X,
    Lpoly, Kpoly, map_ofNat]
  ring

end VarChangeAlgAux
p2m_reactivate "P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular.VarChangeAlgAux"

namespace VarChangeAlgAux

theorem coeffs_eq_zero_of_cubic {T : Type} [CommRing T] (k₀ k₁ k₂ k₃ : T)
    (h : C k₀ + C k₁ * X + C k₂ * X ^ 2 + C k₃ * X ^ 3 = (0 : T[X])) :
    k₀ = 0 ∧ k₁ = 0 ∧ k₂ = 0 ∧ k₃ = 0 := by
  have h0 := congrArg (fun p : T[X] => p.coeff 0) h
  have h1 := congrArg (fun p : T[X] => p.coeff 1) h
  have h2 := congrArg (fun p : T[X] => p.coeff 2) h
  have h3 := congrArg (fun p : T[X] => p.coeff 3) h
  simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, coeff_zero] at h0 h1 h2 h3
  norm_num at h0 h1 h2 h3
  exact ⟨h0, h1, h2, h3⟩

theorem coeffs_eq_zero_of_linear {T : Type} [CommRing T] (k₀ k₁ : T)
    (h : C k₀ + C k₁ * X = (0 : T[X])) : k₀ = 0 ∧ k₁ = 0 := by
  have := coeffs_eq_zero_of_cubic k₀ k₁ 0 0 (by rw [h]; simp)
  exact ⟨this.1, this.2.1⟩

end VarChangeAlgAux
p2m_reactivate "P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular.VarChangeAlgAux"

open VarChangeAlgAux in
theorem solution
    (T : Type) [CommRing T] (W W' : WeierstrassCurve T)
    (g : W.toAffine.CoordinateRing →ₐ[T] W'.toAffine.CoordinateRing)
    (v₁ v₂ : Tˣ) (r s' t : T)
    (hx : g (WeierstrassCurve.Affine.CoordinateRing.mk W (C X)) =
      (v₁ : T) • WeierstrassCurve.Affine.CoordinateRing.mk W' (C X) + algebraMap T _ r)
    (hy : g (WeierstrassCurve.Affine.CoordinateRing.mk W X) =
      (v₂ : T) • WeierstrassCurve.Affine.CoordinateRing.mk W' X +
        s' • WeierstrassCurve.Affine.CoordinateRing.mk W' (C X) + algebraMap T _ t) :
    ∃ C : WeierstrassCurve.VariableChange T,
      C • W = W' ∧ ((C.u : T) ^ 2 = v₁ ∧ (C.u : T) ^ 3 = v₂) ∧ C.r = r ∧ (C.u : T) ^ 2 * C.s = s' ∧ C.t = t := by
  classical
  rcases subsingleton_or_nontrivial T with hT | hT
  · refine ⟨⟨v₁, r, 0, t⟩, ?_, ⟨?_, ?_⟩, rfl, ?_, rfl⟩ <;> first | exact Subsingleton.elim _ _ | skip
    exact WeierstrassCurve.ext (Subsingleton.elim _ _) (Subsingleton.elim _ _) (Subsingleton.elim _ _)
      (Subsingleton.elim _ _) (Subsingleton.elim _ _)

  set σ' := σ (v₁ : T) (v₂ : T) r s' t with hσ'
  have hmkC : ∀ (V : WeierstrassCurve T) (a : T),
      WeierstrassCurve.Affine.CoordinateRing.mk V (C (C a)) = algebraMap T V.toAffine.CoordinateRing a := by
    intro V a; rfl
  have key : g.toRingHom.comp (WeierstrassCurve.Affine.CoordinateRing.mk W) =
      (WeierstrassCurve.Affine.CoordinateRing.mk W').comp σ' := by
    apply Polynomial.ringHom_ext
    · intro p

      revert p
      suffices h : (g.toRingHom.comp (WeierstrassCurve.Affine.CoordinateRing.mk W)).comp C =
          ((WeierstrassCurve.Affine.CoordinateRing.mk W').comp σ').comp C from fun p => RingHom.congr_fun h p
      apply Polynomial.ringHom_ext
      · intro a
        simp only [RingHom.comp_apply, hσ', σ_C, φ₁_C, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, hmkC,
          AlgHom.commutes]
      · simp only [RingHom.comp_apply, hσ', σ_C, φ₁_X, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, hx,
          map_add, map_mul, hmkC, Algebra.smul_def]
    · simp only [RingHom.comp_apply, hσ', σ_X, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, hy, map_add,
        map_mul, hmkC, Algebra.smul_def]
      ring

  have hdvd : W'.toAffine.polynomial ∣ σ' W.toAffine.polynomial := by
    rw [← AdjoinRoot.mk_eq_zero]
    have := RingHom.congr_fun key W.toAffine.polynomial
    simp only [RingHom.comp_apply, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom] at this
    rw [show WeierstrassCurve.Affine.CoordinateRing.mk W' = AdjoinRoot.mk _ from rfl] at this
    rw [← this, show WeierstrassCurve.Affine.CoordinateRing.mk W = AdjoinRoot.mk _ from rfl, AdjoinRoot.mk_self,
      map_zero]

  obtain ⟨Q, hQ⟩ := hdvd
  rw [hσ', σ_polynomial] at hQ
  set L := Lpoly W (v₁ : T) (v₂ : T) r s' t with hL
  set K := Kpoly W (v₁ : T) (v₂ : T) r s' t with hK
  set A₁ : T[X] := L - C (v₂ : T) ^ 2 * (C W'.a₁ * X + C W'.a₃) with hA₁
  set A₀ : T[X] := K + C (v₂ : T) ^ 2 * (X ^ 3 + C W'.a₂ * X ^ 2 + C W'.a₄ * X + C W'.a₆) with hA₀
  have hmon : W'.toAffine.polynomial.Monic := WeierstrassCurve.Affine.monic_polynomial
  have hsplit : (C A₁ * X + C A₀) + W'.toAffine.polynomial * C (C (v₂ : T) ^ 2) =
      C (C (v₂ : T) ^ 2) * X ^ 2 + C L * X + C K := by
    simp only [hA₁, hA₀, WeierstrassCurve.Affine.polynomial, map_add, map_sub, map_mul, map_pow]
    ring
  have hdeg2 : W'.toAffine.polynomial.degree = 2 := by
    rw [Polynomial.degree_eq_natDegree hmon.ne_zero, WeierstrassCurve.Affine.natDegree_polynomial]; rfl
  have hdegr : (C A₁ * X + C A₀).degree < W'.toAffine.polynomial.degree := by
    rw [hdeg2]
    refine lt_of_le_of_lt (degree_add_le _ _) ?_
    refine max_lt ?_ ?_
    · exact lt_of_le_of_lt (degree_C_mul_X_le _) (by norm_num)
    · exact lt_of_le_of_lt degree_C_le (by norm_num)
  have hu1 := Polynomial.div_modByMonic_unique (C (C (v₂ : T) ^ 2)) (C A₁ * X + C A₀) hmon ⟨hsplit, hdegr⟩
  have hu2 := Polynomial.div_modByMonic_unique (f := C (C (v₂ : T) ^ 2) * X ^ 2 + C L * X + C K) Q 0 hmon
    ⟨by rw [zero_add]; exact hQ.symm, by
    rw [degree_zero, hdeg2]; exact WithBot.bot_lt_coe _⟩
  have hrem : C A₁ * X + C A₀ = 0 := hu1.2.symm.trans hu2.2
  have hA : A₀ = 0 ∧ A₁ = 0 := by
    have := VarChangeAlgAux.coeffs_eq_zero_of_linear A₀ A₁ (by rw [← hrem]; ring)
    exact this
  obtain ⟨hA₀0, hA₁0⟩ := hA

  have hLin : C ((v₂ : T) * (2 * t + W.a₁ * r + W.a₃) - (v₂ : T) ^ 2 * W'.a₃) +
      C ((v₂ : T) * (2 * s' + W.a₁ * v₁) - (v₂ : T) ^ 2 * W'.a₁) * X = (0 : T[X]) := by
    rw [← hA₁0, hA₁, hL, Lpoly]
    simp only [Polynomial.C_mul, Polynomial.C_add, Polynomial.C_sub, Polynomial.C_pow, map_ofNat]
    ring
  obtain ⟨e₃, e₁⟩ := VarChangeAlgAux.coeffs_eq_zero_of_linear _ _ hLin
  have hCub : C (t ^ 2 + (W.a₁ * r + W.a₃) * t - (r ^ 3 + W.a₂ * r ^ 2 + W.a₄ * r + W.a₆) + (v₂ : T) ^ 2 * W'.a₆) +
      C (2 * s' * t + W.a₁ * (v₁ : T) * t + (W.a₁ * r + W.a₃) * s' - (3 * (v₁ : T) * r ^ 2 + 2 * W.a₂ * v₁ * r + W.a₄ * v₁)
        + (v₂ : T) ^ 2 * W'.a₄) * X +
      C (s' ^ 2 + W.a₁ * (v₁ : T) * s' - (3 * (v₁ : T) ^ 2 * r + W.a₂ * (v₁ : T) ^ 2) + (v₂ : T) ^ 2 * W'.a₂) * X ^ 2 +
      C (-(v₁ : T) ^ 3 + (v₂ : T) ^ 2) * X ^ 3 = (0 : T[X]) := by
    rw [← hA₀0, hA₀, hK, Kpoly]
    simp only [Polynomial.C_mul, Polynomial.C_add, Polynomial.C_sub, Polynomial.C_pow, Polynomial.C_neg, map_ofNat]
    ring
  obtain ⟨e₆, e₄, e₂, e₀⟩ := VarChangeAlgAux.coeffs_eq_zero_of_cubic _ _ _ _ hCub

  set w₁ : T := ↑v₁⁻¹ with hw₁
  set w₂ : T := ↑v₂⁻¹ with hw₂
  have hv₁ : (v₁ : T) * w₁ = 1 := by rw [hw₁]; exact Units.mul_inv v₁
  have hv₂ : (v₂ : T) * w₂ = 1 := by rw [hw₂]; exact Units.mul_inv v₂
  have hrel : (v₁ : T) ^ 3 = (v₂ : T) ^ 2 := by linear_combination (-1 : T) * e₀
  have f₁ : W'.a₁ = w₂ * (2 * s' + W.a₁ * v₁) := by
    linear_combination (-w₂ ^ 2) * e₁ + (w₂ * (2 * s' + W.a₁ * v₁) - W'.a₁ * ((v₂ : T) * w₂ - 1) - 2 * W'.a₁) * hv₂
  have f₃ : W'.a₃ = w₂ * (2 * t + W.a₁ * r + W.a₃) := by
    linear_combination (-w₂ ^ 2) * e₃ + (w₂ * (2 * t + W.a₁ * r + W.a₃) - W'.a₃ * ((v₂ : T) * w₂ - 1) - 2 * W'.a₃) * hv₂
  have f₂ : W'.a₂ = w₂ ^ 2 * (3 * (v₁ : T) ^ 2 * r + W.a₂ * (v₁ : T) ^ 2 - s' ^ 2 - W.a₁ * v₁ * s') := by
    linear_combination (w₂ ^ 2) * e₂ + (-(W'.a₂) * ((v₂ : T) * w₂ - 1) - 2 * W'.a₂) * hv₂
  have f₄ : W'.a₄ = w₂ ^ 2 * (3 * (v₁ : T) * r ^ 2 + 2 * W.a₂ * v₁ * r + W.a₄ * v₁ - 2 * s' * t - W.a₁ * v₁ * t
      - (W.a₁ * r + W.a₃) * s') := by
    linear_combination (w₂ ^ 2) * e₄ + (-(W'.a₄) * ((v₂ : T) * w₂ - 1) - 2 * W'.a₄) * hv₂
  have f₆ : W'.a₆ = w₂ ^ 2 * (r ^ 3 + W.a₂ * r ^ 2 + W.a₄ * r + W.a₆ - t ^ 2 - (W.a₁ * r + W.a₃) * t) := by
    linear_combination (w₂ ^ 2) * e₆ + (-(W'.a₆) * ((v₂ : T) * w₂ - 1) - 2 * W'.a₆) * hv₂
  have hu : (((v₂ * v₁⁻¹ : Tˣ))⁻¹ : Tˣ) = v₁ * v₂⁻¹ := by rw [mul_inv_rev, inv_inv]
  refine ⟨⟨v₂ * v₁⁻¹, r, s' * w₁, t⟩, ?_, ⟨?_, ?_⟩, rfl, ?_, rfl⟩
  · apply WeierstrassCurve.ext
    · simp only [WeierstrassCurve.variableChange_a₁, hu, Units.val_mul, ← hw₂]
      linear_combination (-1 : T) * f₁ + (2 * w₂ * s') * hv₁
    · simp only [WeierstrassCurve.variableChange_a₂, hu, Units.val_mul, ← hw₂]
      linear_combination (-1 : T) * f₂ + (w₂ ^ 2 * (-((v₁ : T) * s' * W.a₁) - s' ^ 2 * ((v₁ : T) * w₁ + 1))) * hv₁
    · simp only [WeierstrassCurve.variableChange_a₃, hu, Units.val_mul, ← hw₂]
      linear_combination (-1 : T) * f₃ + ((W.a₃ + r * W.a₁ + 2 * t) * w₂ ^ 3) * hrel
        + ((W.a₃ + r * W.a₁ + 2 * t) * w₂ * ((v₂ : T) * w₂ + 1)) * hv₂
    · simp only [WeierstrassCurve.variableChange_a₄, hu, Units.val_mul, ← hw₂]
      linear_combination (-1 : T) * f₄
        + ((W.a₄ - s' * w₁ * W.a₃ + 2 * r * W.a₂ - (t + r * (s' * w₁)) * W.a₁ + 3 * r ^ 2 - 2 * (s' * w₁) * t)
            * (v₁ : T) * w₂ ^ 4) * hrel
        + ((W.a₄ - s' * w₁ * W.a₃ + 2 * r * W.a₂ - (t + r * (s' * w₁)) * W.a₁ + 3 * r ^ 2 - 2 * (s' * w₁) * t)
            * (v₁ : T) * w₂ ^ 2 * ((v₂ : T) * w₂ + 1)) * hv₂
        + (w₂ ^ 2 * (-(s' * W.a₃) - r * s' * W.a₁ - 2 * s' * t)) * hv₁
    · simp only [WeierstrassCurve.variableChange_a₆, hu, Units.val_mul, ← hw₂]
      linear_combination (-1 : T) * f₆
        + ((W.a₆ + r * W.a₄ + r ^ 2 * W.a₂ + r ^ 3 - t * W.a₃ - t ^ 2 - r * t * W.a₁) * w₂ ^ 6
            * ((v₁ : T) ^ 3 + (v₂ : T) ^ 2)) * hrel
        + ((W.a₆ + r * W.a₄ + r ^ 2 * W.a₂ + r ^ 3 - t * W.a₃ - t ^ 2 - r * t * W.a₁) * w₂ ^ 2
            * (((v₂ : T) * w₂) ^ 3 + ((v₂ : T) * w₂) ^ 2 + (v₂ : T) * w₂ + 1)) * hv₂
  · rw [Units.val_mul, mul_pow]
    linear_combination (-w₁ ^ 2) * hrel + ((v₁ : T) * ((v₁ : T) * w₁ + 1)) * hv₁
  · rw [Units.val_mul, mul_pow]
    linear_combination (-(v₂ : T) * w₁ ^ 3) * hrel + ((v₂ : T) * (((v₁ : T) * w₁) ^ 2 + (v₁ : T) * w₁ + 1)) * hv₁
  · rw [Units.val_mul]
    linear_combination (-(s') * w₁ ^ 3) * hrel + (s' * (((v₁ : T) * w₁) ^ 2 + (v₁ : T) * w₁ + 1)) * hv₁

end S_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular.lean
section
set_option autoImplicit false

open Polynomial

theorem WeierstrassCurve.exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular
    (T : Type) [CommRing T] (W W' : WeierstrassCurve T)
    (g : W.toAffine.CoordinateRing →ₐ[T] W'.toAffine.CoordinateRing)
    (v₁ v₂ : Tˣ) (r s' t : T)
    (hx : g (WeierstrassCurve.Affine.CoordinateRing.mk W (C X)) =
      (v₁ : T) • WeierstrassCurve.Affine.CoordinateRing.mk W' (C X) + algebraMap T _ r)
    (hy : g (WeierstrassCurve.Affine.CoordinateRing.mk W X) =
      (v₂ : T) • WeierstrassCurve.Affine.CoordinateRing.mk W' X +
        s' • WeierstrassCurve.Affine.CoordinateRing.mk W' (C X) + algebraMap T _ t) :
    ∃ C : WeierstrassCurve.VariableChange T,
      C • W = W' ∧ ((C.u : T) ^ 2 = v₁ ∧ (C.u : T) ^ 3 = v₂) ∧ C.r = r ∧ (C.u : T) ^ 2 * C.s = s' ∧ C.t = t := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_of_algHom_coordinateRing_triangular.solution

end
