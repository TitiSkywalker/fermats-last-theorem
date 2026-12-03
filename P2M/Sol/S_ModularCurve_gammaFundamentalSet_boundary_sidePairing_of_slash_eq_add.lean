import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Quaternion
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
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Cusps
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_gammaFundamentalSet_boundary_sidePairing_of_slash_eq_add

noncomputable section

open scoped MatrixGroups UpperHalfPlane
open UpperHalfPlane Complex MeasureTheory

namespace ModularCurve
namespace GammaSidePairing

variable {Γ : Subgroup SL(2, ℤ)}

structure IsSection (Γ : Subgroup SL(2, ℤ)) (R : SL(2, ℤ) ⧸ Γ → SL(2, ℤ)) : Prop where
  mk_eq : ∀ q, (QuotientGroup.mk (R q) : SL(2, ℤ) ⧸ Γ) = q

theorem isSection_out (Γ : Subgroup SL(2, ℤ)) : IsSection Γ Quotient.out :=
  ⟨fun q => QuotientGroup.out_eq' q⟩

variable {R : SL(2, ℤ) ⧸ Γ → SL(2, ℤ)}

def pairElt (R : SL(2, ℤ) ⧸ Γ → SL(2, ℤ)) (g : SL(2, ℤ)) (q : SL(2, ℤ) ⧸ Γ) : SL(2, ℤ) :=
  (R (g • q))⁻¹ * g * R q

theorem pairElt_mem (hR : IsSection Γ R) (g : SL(2, ℤ)) (q : SL(2, ℤ) ⧸ Γ) :
    pairElt R g q ∈ Γ := by
  have h : (QuotientGroup.mk (R (g • q)) : SL(2, ℤ) ⧸ Γ) = QuotientGroup.mk (g * R q) := by
    rw [hR.mk_eq]
    conv_lhs => rw [← hR.mk_eq q]
    rfl
  rw [pairElt, mul_assoc]
  exact QuotientGroup.eq.mp h

theorem inv_mul_eq_pairElt (g : SL(2, ℤ)) (q : SL(2, ℤ) ⧸ Γ) :
    (R (g • q))⁻¹ * g = pairElt R g q * (R q)⁻¹ := by
  simp [pairElt, mul_assoc]

theorem sum_comp_smul [Fintype (SL(2, ℤ) ⧸ Γ)] {M : Type*} [AddCommMonoid M]
    (g : SL(2, ℤ)) (f : SL(2, ℤ) ⧸ Γ → M) : ∑ q, f (g • q) = ∑ q, f q :=
  Fintype.sum_equiv (MulAction.toPerm g) _ _ fun _ => rfl

def D (σ : SL(2, ℤ)) (z : ℂ) : ℂ := 1 / (denom (σ : GL (Fin 2) ℝ) z) ^ 2

theorem σ_sl (τ : SL(2, ℤ)) (z : ℂ) : σ (τ : GL (Fin 2) ℝ) z = z := by simp [σ]

theorem D_mul (σ τ : SL(2, ℤ)) (w : ℍ) : D (σ * τ) w = D σ ((τ • w : ℍ) : ℂ) * D τ w := by
  unfold D
  have := denom_cocycle' (σ : GL (Fin 2) ℝ) (τ : GL (Fin 2) ℝ) w
  rw [σ_sl] at this
  have e : ((σ : GL (Fin 2) ℝ) * (τ : GL (Fin 2) ℝ)) = ((σ * τ : SL(2, ℤ)) : GL (Fin 2) ℝ) := by
    simp only [map_mul]
  rw [e] at this
  rw [ModularGroup.sl_moeb, this]
  change _ = 1 / denom _ (↑((τ : GL (Fin 2) ℝ) • w)) ^ 2 * _
  rw [UpperHalfPlane.smulAux, mul_pow, one_div_mul_one_div]; rfl

def slash2 (φ : ℍ → ℂ) (σ : SL(2, ℤ)) (w : ℍ) : ℂ := φ (σ • w) * D σ w

theorem slash2_mul (φ : ℍ → ℂ) (σ τ : SL(2, ℤ)) :
    slash2 φ (σ * τ) = slash2 (slash2 φ σ) τ := by
  funext w; simp only [slash2, mul_smul, D_mul]; ring

theorem slash2_tile_pair (φ : ℍ → ℂ) (g : SL(2, ℤ)) (q : SL(2, ℤ) ⧸ Γ) :
    slash2 (slash2 φ (R (g • q))⁻¹) g = slash2 (slash2 φ (pairElt R g q)) (R q)⁻¹ := by
  rw [← slash2_mul, ← slash2_mul, inv_mul_eq_pairElt]

def tilePull (φ : ℍ → ℂ) (σ : SL(2, ℤ)) (z : ℂ) : ℂ := slash2 φ σ (ofComplex z)

theorem D_T (z : ℂ) : D ModularGroup.T z = 1 := by simp [D, ModularGroup.T, denom]

theorem D_S (z : ℂ) : D ModularGroup.S z = 1 / z ^ 2 := by simp [D, ModularGroup.S, denom]

theorem T_smul_coe (w : ℍ) : ((ModularGroup.T • w : ℍ) : ℂ) = (w : ℂ) + 1 := by
  rw [UpperHalfPlane.modular_T_smul]; simp [UpperHalfPlane.coe_vadd, add_comm]

theorem S_smul_coe (w : ℍ) : ((ModularGroup.S • w : ℍ) : ℂ) = -((w : ℂ))⁻¹ := by
  rw [UpperHalfPlane.modular_S_smul]; simp [inv_neg]

theorem T_smul_leftRay {y : ℝ} (hy : 0 < y) :
    ModularGroup.T • ofComplex (-(1 / 2) + y * Complex.I) = ofComplex (1 / 2 + y * Complex.I) := by
  have h1 : (0 : ℝ) < (-(1 / 2 : ℂ) + y * Complex.I).im := by simpa using hy
  have h2 : (0 : ℝ) < ((1 / 2 : ℂ) + y * Complex.I).im := by simpa using hy
  apply UpperHalfPlane.ext
  rw [T_smul_coe, ofComplex_apply_of_im_pos h1, ofComplex_apply_of_im_pos h2]
  push_cast; ring

theorem tilePull_T_pt (φ : ℍ → ℂ) (q : SL(2, ℤ) ⧸ Γ) {y : ℝ} (hy : 0 < y) :
    tilePull φ (R (ModularGroup.T • q))⁻¹ (1 / 2 + y * Complex.I) =
      tilePull (slash2 φ (pairElt R ModularGroup.T q)) (R q)⁻¹ (-(1 / 2) + y * Complex.I) := by
  have := congrFun (slash2_tile_pair (R := R) φ ModularGroup.T q)
    (ofComplex (-(1 / 2) + y * Complex.I))
  simp only [slash2, D_T, mul_one, T_smul_leftRay hy] at this
  simpa only [tilePull, slash2] using this

theorem sum_integral_rightRay [Fintype (SL(2, ℤ) ⧸ Γ)] (φ : ℍ → ℂ) {s : Set ℝ}
    (hs : MeasurableSet s) (hs0 : s ⊆ Set.Ioi 0) :
    ∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s, tilePull φ (R q)⁻¹ (1 / 2 + y * Complex.I) =
      ∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s,
        tilePull (slash2 φ (pairElt R ModularGroup.T q)) (R q)⁻¹ (-(1 / 2) + y * Complex.I) := by
  rw [← sum_comp_smul ModularGroup.T]
  refine Finset.sum_congr rfl fun q _ => setIntegral_congr_fun hs fun y hy => ?_
  exact tilePull_T_pt φ q (hs0 hy)

theorem exp_arc_im_pos {θ : ℝ} (h1 : 0 < θ) (h2 : θ < Real.pi) :
    0 < (Complex.exp (θ * Complex.I)).im := by
  rw [Complex.exp_im, Complex.mul_I_im, Complex.mul_I_re]
  simp only [Complex.ofReal_re, Complex.ofReal_im, neg_zero, Real.exp_zero, one_mul]
  exact Real.sin_pos_of_pos_of_lt_pi h1 h2

theorem S_smul_arc {θ : ℝ} (h1 : 0 < θ) (h2 : θ < Real.pi) :
    ModularGroup.S • ofComplex (Complex.exp (θ * Complex.I)) =
      ofComplex (Complex.exp (↑(Real.pi - θ) * Complex.I)) := by
  have h1' : 0 < Real.pi - θ := by linarith
  have h2' : Real.pi - θ < Real.pi := by linarith
  apply UpperHalfPlane.ext
  rw [S_smul_coe, ofComplex_apply_of_im_pos (exp_arc_im_pos h1 h2),
    ofComplex_apply_of_im_pos (exp_arc_im_pos h1' h2')]
  push_cast
  rw [sub_mul, Complex.exp_sub, Complex.exp_pi_mul_I, ← Complex.exp_neg]
  field_simp
  rw [← Complex.exp_add, neg_add_cancel, Complex.exp_zero]

theorem tilePull_S_pt (φ : ℍ → ℂ) (q : SL(2, ℤ) ⧸ Γ) {θ : ℝ} (h1 : 0 < θ) (h2 : θ < Real.pi) :
    tilePull φ (R (ModularGroup.S • q))⁻¹ (Complex.exp (↑(Real.pi - θ) * Complex.I)) =
      tilePull (slash2 φ (pairElt R ModularGroup.S q)) (R q)⁻¹ (Complex.exp (θ * Complex.I)) *
        Complex.exp (θ * Complex.I) ^ 2 := by
  have := congrFun (slash2_tile_pair (R := R) φ ModularGroup.S q)
    (ofComplex (Complex.exp (θ * Complex.I)))
  change slash2 φ (R (ModularGroup.S • q))⁻¹ (ModularGroup.S • _) * D ModularGroup.S _ =
    tilePull (slash2 φ (pairElt R ModularGroup.S q)) (R q)⁻¹ (Complex.exp (θ * Complex.I)) at this
  rw [S_smul_arc h1 h2, ofComplex_apply_of_im_pos (exp_arc_im_pos h1 h2), coe_mk, D_S] at this
  change tilePull φ (R (ModularGroup.S • q))⁻¹ (Complex.exp (↑(Real.pi - θ) * Complex.I)) * _ = _
    at this
  rw [← this]
  have hne : Complex.exp (θ * Complex.I) ≠ 0 := Complex.exp_ne_zero _
  field_simp

theorem sum_integral_arc [Fintype (SL(2, ℤ) ⧸ Γ)] (φ : ℍ → ℂ) :
    ∑ q : SL(2, ℤ) ⧸ Γ, ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
        tilePull φ (R q)⁻¹ (Complex.exp (θ * Complex.I)) *
          (Complex.I * Complex.exp (θ * Complex.I)) =
      -∑ q : SL(2, ℤ) ⧸ Γ, ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
        tilePull (slash2 φ (pairElt R ModularGroup.S q)) (R q)⁻¹ (Complex.exp (θ * Complex.I)) *
          (Complex.I * Complex.exp (θ * Complex.I)) := by
  rw [← sum_comp_smul ModularGroup.S, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun q _ => ?_

  have hrefl := intervalIntegral.integral_comp_sub_left
    (fun θ : ℝ => tilePull φ (R (ModularGroup.S • q))⁻¹ (Complex.exp (θ * Complex.I)) *
      (Complex.I * Complex.exp (θ * Complex.I)))
    (a := Real.pi / 3) (b := 2 * Real.pi / 3) Real.pi
  have e1 : Real.pi - 2 * Real.pi / 3 = Real.pi / 3 := by ring
  have e2 : Real.pi - Real.pi / 3 = 2 * Real.pi / 3 := by ring
  rw [e1, e2] at hrefl
  rw [← hrefl, ← intervalIntegral.integral_neg]
  refine intervalIntegral.integral_congr fun θ hθ => ?_
  have hpi := Real.pi_pos
  rw [Set.uIcc_of_le (by linarith)] at hθ
  have h1 : 0 < θ := by linarith [hθ.1]
  have h2 : θ < Real.pi := by linarith [hθ.2]
  rw [tilePull_S_pt φ q h1 h2]
  push_cast
  rw [sub_mul, Complex.exp_sub, Complex.exp_pi_mul_I]
  have hne : Complex.exp (θ * Complex.I) ≠ 0 := Complex.exp_ne_zero _
  field_simp

theorem tilePull_eq_div (φ : ℍ → ℂ) (σ : SL(2, ℤ)) (z : ℂ) :
    tilePull φ σ z = φ (σ • ofComplex z) / denom (σ : GL (Fin 2) ℝ) (ofComplex z) ^ 2 := by
  rw [tilePull, slash2, D, ← div_eq_mul_one_div]

theorem tilePull_add_mul (φ ψ : ℍ → ℂ) (a : ℂ) (σ : SL(2, ℤ)) (z : ℂ) :
    tilePull (fun w => φ w + a * ψ w) σ z = tilePull φ σ z + a * tilePull ψ σ z := by
  simp only [tilePull, slash2]; ring

theorem slash2_eq_of_twist {φ ψ : ℍ → ℂ} {c : SL(2, ℤ) → ℂ}
    (hφ : ∀ γ ∈ Γ, ∀ τ : ℍ, φ (γ • τ) / denom (γ : GL (Fin 2) ℝ) τ ^ 2 = φ τ + c γ * ψ τ)
    {γ : SL(2, ℤ)} (hγ : γ ∈ Γ) : slash2 φ γ = fun w => φ w + c γ * ψ w := by
  funext w
  rw [← hφ γ hγ w, slash2, D, ← div_eq_mul_one_div]

end ModularCurve.GammaSidePairing

open ModularCurve.GammaSidePairing in

theorem solution
    (Γ : Subgroup SL(2, ℤ)) [Fintype (SL(2, ℤ) ⧸ Γ)]
    (φ ψ : ℍ → ℂ) (c : SL(2, ℤ) → ℂ)
    (hφ : ∀ γ ∈ Γ, ∀ τ : ℍ,
      φ (γ • τ) / denom (γ : GL (Fin 2) ℝ) τ ^ 2 = φ τ + c γ * ψ τ)
    (Φ Ψ : SL(2, ℤ) → ℂ → ℂ)
    (hΦ : ∀ (σ : SL(2, ℤ)) (z : ℂ),
      Φ σ z = φ (σ • ofComplex z) / denom (σ : GL (Fin 2) ℝ) (ofComplex z) ^ 2)
    (hΨ : ∀ (σ : SL(2, ℤ)) (z : ℂ),
      Ψ σ z = ψ (σ • ofComplex z) / denom (σ : GL (Fin 2) ℝ) (ofComplex z) ^ 2)
    (s : Set ℝ) (hs : MeasurableSet s) (hs0 : s ⊆ Set.Ioi 0)
    (hΦs : ∀ q : SL(2, ℤ) ⧸ Γ,
      IntegrableOn (fun y : ℝ => Φ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) s)
    (hΨs : ∀ q : SL(2, ℤ) ⧸ Γ,
      IntegrableOn (fun y : ℝ => Ψ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) s)
    (hΦarc : ∀ q : SL(2, ℤ) ⧸ Γ, IntervalIntegrable (fun θ : ℝ =>
      Φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) * (Complex.I * Complex.exp (θ * Complex.I)))
      volume (Real.pi / 3) (2 * Real.pi / 3))
    (hΨarc : ∀ q : SL(2, ℤ) ⧸ Γ, IntervalIntegrable (fun θ : ℝ =>
      Ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) * (Complex.I * Complex.exp (θ * Complex.I)))
      volume (Real.pi / 3) (2 * Real.pi / 3)) :
    (∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s, Φ (Quotient.out q)⁻¹ (1 / 2 + y * Complex.I)) =
        (∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s, Φ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) +
          ∑ q : SL(2, ℤ) ⧸ Γ,
            c ((Quotient.out (ModularGroup.T • q))⁻¹ * ModularGroup.T * Quotient.out q) *
              ∫ y in s, Ψ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I) ∧
      2 * (∑ q : SL(2, ℤ) ⧸ Γ, ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
          Φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
            (Complex.I * Complex.exp (θ * Complex.I))) =
        -∑ q : SL(2, ℤ) ⧸ Γ,
          c ((Quotient.out (ModularGroup.S • q))⁻¹ * ModularGroup.S * Quotient.out q) *
            ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
              Ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
                (Complex.I * Complex.exp (θ * Complex.I)) := by

  have eΦ : Φ = tilePull φ := by funext σ z; rw [hΦ, tilePull_eq_div]
  have eΨ : Ψ = tilePull ψ := by funext σ z; rw [hΨ, tilePull_eq_div]
  subst eΦ eΨ
  have hsec := isSection_out Γ

  have key : ∀ (g : SL(2, ℤ)) (q : SL(2, ℤ) ⧸ Γ) (z : ℂ),
      tilePull (slash2 φ (pairElt Quotient.out g q)) (Quotient.out q)⁻¹ z =
        tilePull φ (Quotient.out q)⁻¹ z + c (pairElt Quotient.out g q) * tilePull ψ (Quotient.out q)⁻¹ z := by
    intro g q z
    rw [slash2_eq_of_twist hφ (pairElt_mem hsec g q), tilePull_add_mul]
  refine ⟨?_, ?_⟩
  ·
    rw [sum_integral_rightRay (R := Quotient.out) φ hs hs0, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun q _ => ?_
    simp_rw [key]
    rw [integral_add (hΦs q) ((hΨs q).const_mul _), integral_const_mul]
    rfl
  ·
    have harc := sum_integral_arc (R := Quotient.out) (Γ := Γ) φ
    simp_rw [key, add_mul] at harc
    have hsplit : ∀ q : SL(2, ℤ) ⧸ Γ,
        ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
          (tilePull φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
              (Complex.I * Complex.exp (θ * Complex.I)) +
            c (pairElt Quotient.out ModularGroup.S q) *
              tilePull ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
              (Complex.I * Complex.exp (θ * Complex.I))) =
        (∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
          tilePull φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
              (Complex.I * Complex.exp (θ * Complex.I))) +
          c (pairElt Quotient.out ModularGroup.S q) *
            ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
              tilePull ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
                (Complex.I * Complex.exp (θ * Complex.I)) := by
      intro q
      have hΨ' : IntervalIntegrable (fun θ : ℝ => c (pairElt Quotient.out ModularGroup.S q) *
          tilePull ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
            (Complex.I * Complex.exp (θ * Complex.I))) volume (Real.pi / 3) (2 * Real.pi / 3) := by
        simp_rw [mul_assoc]; exact (hΨarc q).const_mul _
      rw [intervalIntegral.integral_add (hΦarc q) hΨ', ← intervalIntegral.integral_const_mul]
      simp_rw [mul_assoc]
    simp_rw [hsplit, Finset.sum_add_distrib] at harc
    change _ = -∑ q, c (pairElt Quotient.out ModularGroup.S q) * _
    linear_combination harc

end
end S_ModularCurve_gammaFundamentalSet_boundary_sidePairing_of_slash_eq_add
end P2MW

-- merged from Theorems/Thm_ModularCurve_gammaFundamentalSet_boundary_sidePairing_of_slash_eq_add.lean
section
open UpperHalfPlane MeasureTheory
open scoped MatrixGroups

theorem ModularCurve.gammaFundamentalSet_boundary_sidePairing_of_slash_eq_add
    (Γ : Subgroup SL(2, ℤ)) [Fintype (SL(2, ℤ) ⧸ Γ)]
    (φ ψ : ℍ → ℂ) (c : SL(2, ℤ) → ℂ)
    (hφ : ∀ γ ∈ Γ, ∀ τ : ℍ,
      φ (γ • τ) / denom (γ : GL (Fin 2) ℝ) τ ^ 2 = φ τ + c γ * ψ τ)
    (Φ Ψ : SL(2, ℤ) → ℂ → ℂ)
    (hΦ : ∀ (σ : SL(2, ℤ)) (z : ℂ),
      Φ σ z = φ (σ • ofComplex z) / denom (σ : GL (Fin 2) ℝ) (ofComplex z) ^ 2)
    (hΨ : ∀ (σ : SL(2, ℤ)) (z : ℂ),
      Ψ σ z = ψ (σ • ofComplex z) / denom (σ : GL (Fin 2) ℝ) (ofComplex z) ^ 2)
    (s : Set ℝ) (hs : MeasurableSet s) (hs0 : s ⊆ Set.Ioi 0)
    (hΦs : ∀ q : SL(2, ℤ) ⧸ Γ,
      IntegrableOn (fun y : ℝ => Φ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) s)
    (hΨs : ∀ q : SL(2, ℤ) ⧸ Γ,
      IntegrableOn (fun y : ℝ => Ψ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) s)
    (hΦarc : ∀ q : SL(2, ℤ) ⧸ Γ, IntervalIntegrable (fun θ : ℝ =>
      Φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) * (Complex.I * Complex.exp (θ * Complex.I)))
      volume (Real.pi / 3) (2 * Real.pi / 3))
    (hΨarc : ∀ q : SL(2, ℤ) ⧸ Γ, IntervalIntegrable (fun θ : ℝ =>
      Ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) * (Complex.I * Complex.exp (θ * Complex.I)))
      volume (Real.pi / 3) (2 * Real.pi / 3)) :
    (∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s, Φ (Quotient.out q)⁻¹ (1 / 2 + y * Complex.I)) =
        (∑ q : SL(2, ℤ) ⧸ Γ, ∫ y in s, Φ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I)) +
          ∑ q : SL(2, ℤ) ⧸ Γ,
            c ((Quotient.out (ModularGroup.T • q))⁻¹ * ModularGroup.T * Quotient.out q) *
              ∫ y in s, Ψ (Quotient.out q)⁻¹ (-(1 / 2) + y * Complex.I) ∧
      2 * (∑ q : SL(2, ℤ) ⧸ Γ, ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
          Φ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
            (Complex.I * Complex.exp (θ * Complex.I))) =
        -∑ q : SL(2, ℤ) ⧸ Γ,
          c ((Quotient.out (ModularGroup.S • q))⁻¹ * ModularGroup.S * Quotient.out q) *
            ∫ θ in (Real.pi / 3)..(2 * Real.pi / 3),
              Ψ (Quotient.out q)⁻¹ (Complex.exp (θ * Complex.I)) *
                (Complex.I * Complex.exp (θ * Complex.I)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_gammaFundamentalSet_boundary_sidePairing_of_slash_eq_add.solution

end
