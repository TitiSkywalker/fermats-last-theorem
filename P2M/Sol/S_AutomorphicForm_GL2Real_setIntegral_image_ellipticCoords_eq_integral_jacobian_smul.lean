import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.NormDet
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.SingularValues
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Euclidean.Volume.Measure
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul

set_option autoImplicit false

open MeasureTheory Set Function Matrix

noncomputable section

namespace AutomorphicForm
namespace GL2Real
namespace EllipticCoords

abbrev E4 := (ℝ × ℝ) × (ℝ × ℝ)

scoped instance isAddHaarMeasure_volume_E4 : Measure.IsAddHaarMeasure (volume : Measure E4) :=
  Measure.prod.instIsAddHaarMeasure _ _

def Ψc (v : E4) : E4 :=
  ((v.1.1 * Real.cos v.1.2 - v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2,
      v.1.1 * Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) / v.2.2),
    (-(v.1.1 * Real.sin v.1.2) / v.2.2,
      v.1.1 * Real.cos v.1.2 + v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2))

def Dc : Set E4 := {v | 0 < v.1.1 ∧ v.1.2 ∈ Set.Ioo (-Real.pi) Real.pi ∧ v.1.2 ≠ 0 ∧ 0 < v.2.2}

def πρ : E4 →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) (ℝ × ℝ))

def πθ : E4 →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) (ℝ × ℝ))

def πx : E4 →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ (ℝ × ℝ) (ℝ × ℝ))

def πy : E4 →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ (ℝ × ℝ) (ℝ × ℝ))

@[scoped simp] lemma πρ_apply (u : E4) : πρ u = u.1.1 := rfl
@[scoped simp] lemma πθ_apply (u : E4) : πθ u = u.1.2 := rfl
@[scoped simp] lemma πx_apply (u : E4) : πx u = u.2.1 := rfl
@[scoped simp] lemma πy_apply (u : E4) : πy u = u.2.2 := rfl

lemma hasFDerivAt_ρ (v : E4) : HasFDerivAt (fun v : E4 => v.1.1) πρ v :=
  (hasFDerivAt_fst (p := v.1)).comp v hasFDerivAt_fst
lemma hasFDerivAt_θ (v : E4) : HasFDerivAt (fun v : E4 => v.1.2) πθ v :=
  (hasFDerivAt_snd (p := v.1)).comp v hasFDerivAt_fst
lemma hasFDerivAt_x (v : E4) : HasFDerivAt (fun v : E4 => v.2.1) πx v :=
  (hasFDerivAt_fst (p := v.2)).comp v hasFDerivAt_snd
lemma hasFDerivAt_y (v : E4) : HasFDerivAt (fun v : E4 => v.2.2) πy v :=
  (hasFDerivAt_snd (p := v.2)).comp v hasFDerivAt_snd

lemma hasFDerivAt_cos (v : E4) :
    HasFDerivAt (fun v : E4 => Real.cos v.1.2) ((-Real.sin v.1.2) • πθ) v :=
  HasDerivAt.comp_hasFDerivAt (h₂ := Real.cos) v (Real.hasDerivAt_cos v.1.2) (hasFDerivAt_θ v)
lemma hasFDerivAt_sin (v : E4) :
    HasFDerivAt (fun v : E4 => Real.sin v.1.2) ((Real.cos v.1.2) • πθ) v :=
  HasDerivAt.comp_hasFDerivAt (h₂ := Real.sin) v (Real.hasDerivAt_sin v.1.2) (hasFDerivAt_θ v)
lemma hasFDerivAt_yinv (v : E4) (hy : v.2.2 ≠ 0) :
    HasFDerivAt (fun v : E4 => (v.2.2)⁻¹) ((-(v.2.2 ^ 2)⁻¹) • πy) v :=
  HasDerivAt.comp_hasFDerivAt (h₂ := fun t : ℝ => t⁻¹) v (hasDerivAt_inv hy) (hasFDerivAt_y v)

def Jm (v : E4) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![Real.cos v.1.2 - Real.sin v.1.2 * v.2.1 / v.2.2,
      -(v.1.1 * Real.sin v.1.2) - v.1.1 * Real.cos v.1.2 * v.2.1 / v.2.2,
      -(v.1.1 * Real.sin v.1.2) / v.2.2,
      v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2 ^ 2;
    Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) / v.2.2,
      v.1.1 * Real.cos v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) / v.2.2,
      2 * v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2,
      v.1.1 * Real.sin v.1.2 * (v.2.2 ^ 2 - v.2.1 ^ 2) / v.2.2 ^ 2;
    -Real.sin v.1.2 / v.2.2,
      -(v.1.1 * Real.cos v.1.2) / v.2.2,
      0,
      v.1.1 * Real.sin v.1.2 / v.2.2 ^ 2;
    Real.cos v.1.2 + Real.sin v.1.2 * v.2.1 / v.2.2,
      -(v.1.1 * Real.sin v.1.2) + v.1.1 * Real.cos v.1.2 * v.2.1 / v.2.2,
      v.1.1 * Real.sin v.1.2 / v.2.2,
      -(v.1.1 * Real.sin v.1.2 * v.2.1) / v.2.2 ^ 2]

def rowCLM (M : Matrix (Fin 4) (Fin 4) ℝ) (i : Fin 4) : E4 →L[ℝ] ℝ :=
  M i 0 • πρ + M i 1 • πθ + M i 2 • πx + M i 3 • πy

@[scoped simp] lemma rowCLM_apply (M : Matrix (Fin 4) (Fin 4) ℝ) (i : Fin 4) (u : E4) :
    rowCLM M i u = M i 0 * u.1.1 + M i 1 * u.1.2 + M i 2 * u.2.1 + M i 3 * u.2.2 := by
  simp [rowCLM]

def matCLM (M : Matrix (Fin 4) (Fin 4) ℝ) : E4 →L[ℝ] E4 :=
  ((rowCLM M 0).prod (rowCLM M 1)).prod ((rowCLM M 2).prod (rowCLM M 3))

def e4 : E4 ≃ₗ[ℝ] (Fin 4 → ℝ) where
  toFun v := ![v.1.1, v.1.2, v.2.1, v.2.2]
  invFun u := ((u 0, u 1), (u 2, u 3))
  map_add' a b := by
    ext i
    fin_cases i <;> simp
  map_smul' c a := by
    ext i
    fin_cases i <;> simp
  left_inv v := rfl
  right_inv u := by
    ext i
    fin_cases i <;> simp

lemma matCLM_eq_conj (M : Matrix (Fin 4) (Fin 4) ℝ) :
    ((matCLM M : E4 →L[ℝ] E4) : E4 →ₗ[ℝ] E4) =
      (e4.symm : (Fin 4 → ℝ) →ₗ[ℝ] E4) ∘ₗ Matrix.toLin' M ∘ₗ (e4 : E4 →ₗ[ℝ] (Fin 4 → ℝ)) := by
  apply LinearMap.ext
  intro u
  simp only [ContinuousLinearMap.coe_coe, LinearMap.coe_comp, LinearEquiv.coe_coe,
    Function.comp_apply, Matrix.toLin'_apply]
  refine Prod.ext (Prod.ext ?_ ?_) (Prod.ext ?_ ?_) <;>
    simp [matCLM, e4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

lemma det_matCLM (M : Matrix (Fin 4) (Fin 4) ℝ) : (matCLM M).det = M.det := by
  rw [ContinuousLinearMap.det, matCLM_eq_conj]
  have h := LinearMap.det_conj (Matrix.toLin' M) e4.symm
  rw [LinearEquiv.symm_symm] at h
  rw [h, LinearMap.det_toLin']

lemma hasFDerivAt_Ψc (v : E4) (hy : v.2.2 ≠ 0) : HasFDerivAt Ψc (matCLM (Jm v)) v := by
  have hρ := hasFDerivAt_ρ v
  have hθ := hasFDerivAt_θ v
  have hx := hasFDerivAt_x v
  have hc := hasFDerivAt_cos v
  have hs := hasFDerivAt_sin v
  have hyi := hasFDerivAt_yinv v hy

  have hΨ : Ψc = fun v : E4 =>
      ((v.1.1 * Real.cos v.1.2 - v.1.1 * Real.sin v.1.2 * v.2.1 * (v.2.2)⁻¹,
        v.1.1 * Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) * (v.2.2)⁻¹),
       (-(v.1.1 * Real.sin v.1.2) * (v.2.2)⁻¹,
        v.1.1 * Real.cos v.1.2 + v.1.1 * Real.sin v.1.2 * v.2.1 * (v.2.2)⁻¹)) := by
    funext v
    simp only [Ψc, div_eq_mul_inv]
  rw [hΨ]
  have hsq : HasFDerivAt (fun v : E4 => v.2.1 ^ 2 + v.2.2 ^ 2)
      ((2 * v.2.1) • πx + (2 * v.2.2) • πy) v := by
    have h1 := (hasFDerivAt_x v).pow 2
    have h2 := (hasFDerivAt_y v).pow 2
    refine (h1.fun_add h2).congr_fderiv ?_
    refine ContinuousLinearMap.ext fun u => ?_
    simp

  have h00 : HasFDerivAt (fun v : E4 =>
      v.1.1 * Real.cos v.1.2 - v.1.1 * Real.sin v.1.2 * v.2.1 * (v.2.2)⁻¹) (rowCLM (Jm v) 0) v := by
    have h := (hρ.mul hc).sub (((hρ.mul hs).mul hx).mul hyi)
    refine h.congr_fderiv ?_
    refine ContinuousLinearMap.ext fun u => ?_
    simp [Jm]
    field_simp
    ring
  have h01 : HasFDerivAt (fun v : E4 =>
      v.1.1 * Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) * (v.2.2)⁻¹) (rowCLM (Jm v) 1) v := by
    have h := ((hρ.mul hs).mul hsq).mul hyi
    refine h.congr_fderiv ?_
    refine ContinuousLinearMap.ext fun u => ?_
    simp [Jm]
    field_simp
    ring
  have h10 : HasFDerivAt (fun v : E4 => -(v.1.1 * Real.sin v.1.2) * (v.2.2)⁻¹)
      (rowCLM (Jm v) 2) v := by
    have h := (hρ.mul hs).neg.mul hyi
    refine h.congr_fderiv ?_
    refine ContinuousLinearMap.ext fun u => ?_
    simp [Jm]
    field_simp
    ring
  have h11 : HasFDerivAt (fun v : E4 =>
      v.1.1 * Real.cos v.1.2 + v.1.1 * Real.sin v.1.2 * v.2.1 * (v.2.2)⁻¹) (rowCLM (Jm v) 3) v := by
    have h := (hρ.mul hc).add (((hρ.mul hs).mul hx).mul hyi)
    refine h.congr_fderiv ?_
    refine ContinuousLinearMap.ext fun u => ?_
    simp [Jm]
    field_simp
    ring
  exact (h00.prodMk h01).prodMk (h10.prodMk h11)

lemma det_Jm (v : E4) (hy : v.2.2 ≠ 0) :
    (Jm v).det = -(4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2) := by
  have hcs := Real.cos_sq_add_sin_sq v.1.2
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_four, Matrix.det_fin_three, Jm, Matrix.submatrix_apply,
    Fin.succAbove, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.cons_val_succ]
  simp
  field_simp
  linear_combination (-(4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 * v.2.2 ^ 3)) * hcs

lemma det_Ψc (v : E4) (hy : v.2.2 ≠ 0) :
    (Ψc v).1.1 * (Ψc v).2.2 - (Ψc v).1.2 * (Ψc v).2.1 = v.1.1 ^ 2 := by
  have hcs := Real.cos_sq_add_sin_sq v.1.2
  simp only [Ψc]
  field_simp
  linear_combination (v.1.1 ^ 2 * v.2.2 ^ 2) * hcs

lemma trace_Ψc (v : E4) : (Ψc v).1.1 + (Ψc v).2.2 = 2 * (v.1.1 * Real.cos v.1.2) := by
  simp only [Ψc]
  ring

lemma angle_eq {θ θ' y y' : ℝ} (hθ : θ ∈ Set.Ioo (-Real.pi) Real.pi) (hθ0 : θ ≠ 0)
    (hθ' : θ' ∈ Set.Ioo (-Real.pi) Real.pi) (hy : 0 < y) (hy' : 0 < y')
    (hcos : Real.cos θ = Real.cos θ') (hsin : Real.sin θ / y = Real.sin θ' / y') : θ = θ' := by
  have habs : |θ| = |θ'| := by
    apply Real.injOn_cos
    · exact ⟨abs_nonneg _, abs_le.2 ⟨by linarith [hθ.1], hθ.2.le⟩⟩
    · exact ⟨abs_nonneg _, abs_le.2 ⟨by linarith [hθ'.1], hθ'.2.le⟩⟩
    · rw [Real.cos_abs, Real.cos_abs, hcos]
  rcases abs_eq_abs.1 habs with h | h
  · exact h
  ·
    exfalso
    have hs0 : Real.sin θ ≠ 0 := by
      rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt hθ.1 hθ.2]
      exact hθ0
    rw [show θ' = -θ by linarith, Real.sin_neg, div_eq_div_iff hy.ne' hy'.ne'] at hsin
    have : Real.sin θ * (y' + y) = 0 := by linarith
    rcases mul_eq_zero.1 this with h1 | h1
    · exact hs0 h1
    · linarith

lemma injOn_Ψc : Set.InjOn Ψc Dc := by
  rintro ⟨⟨ρ, θ⟩, ⟨x, y⟩⟩ ⟨hρ, hθ, hθ0, hy⟩ ⟨⟨ρ', θ'⟩, ⟨x', y'⟩⟩ ⟨hρ', hθ', hθ0', hy'⟩ heq
  simp only at hρ hθ hθ0 hy hρ' hθ' hθ0' hy'

  have hdet := det_Ψc ((ρ, θ), (x, y)) hy.ne'
  have hdet' := det_Ψc ((ρ', θ'), (x', y')) hy'.ne'
  rw [heq] at hdet
  have hρρ : ρ = ρ' := by
    have : ρ ^ 2 = ρ' ^ 2 := by rw [← hdet, ← hdet']
    exact (sq_eq_sq₀ hρ.le hρ'.le).1 this
  subst hρρ

  have htr := trace_Ψc ((ρ, θ), (x, y))
  have htr' := trace_Ψc ((ρ, θ'), (x', y'))
  rw [heq] at htr
  have hcos : Real.cos θ = Real.cos θ' := by
    have : 2 * (ρ * Real.cos θ) = 2 * (ρ * Real.cos θ') := by rw [← htr, ← htr']
    have h2 : ρ * Real.cos θ = ρ * Real.cos θ' := by linarith
    exact mul_left_cancel₀ hρ.ne' h2

  have h := heq
  simp only [Ψc, Prod.mk.injEq] at h
  obtain ⟨⟨h00, h01⟩, h10, h11⟩ := h

  have hsin : Real.sin θ / y = Real.sin θ' / y' := by
    have : ρ * (Real.sin θ / y) = ρ * (Real.sin θ' / y') := by
      have e1 : ρ * (Real.sin θ / y) = -(-(ρ * Real.sin θ) / y) := by ring
      have e2 : ρ * (Real.sin θ' / y') = -(-(ρ * Real.sin θ') / y') := by ring
      rw [e1, e2, h10]
    exact mul_left_cancel₀ hρ.ne' this
  have hθθ : θ = θ' := angle_eq hθ hθ0 hθ' hy hy' hcos hsin
  subst hθθ
  have hs0 : Real.sin θ ≠ 0 := by
    rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt hθ.1 hθ.2]
    exact hθ0

  have hyy : y = y' := by
    rw [div_eq_div_iff hy.ne' hy'.ne'] at hsin
    have : Real.sin θ * (y' - y) = 0 := by linarith
    rcases mul_eq_zero.1 this with h1 | h1
    · exact absurd h1 hs0
    · linarith
  subst hyy

  have hxx : x = x' := by
    have h4 : ρ * Real.sin θ * x / y = ρ * Real.sin θ * x' / y := by linarith
    rw [div_eq_div_iff hy.ne' hy.ne'] at h4
    have : ρ * Real.sin θ * y * (x - x') = 0 := by linarith
    rcases mul_eq_zero.1 this with h1 | h1
    · exfalso
      exact mul_ne_zero (mul_ne_zero hρ.ne' hs0) hy.ne' h1
    · linarith
  subst hxx
  rfl

lemma measurableSet_Dc : MeasurableSet Dc := by
  have h1 : MeasurableSet {v : E4 | 0 < v.1.1} :=
    (isOpen_lt continuous_const (by fun_prop)).measurableSet
  have h2 : MeasurableSet {v : E4 | v.1.2 ∈ Set.Ioo (-Real.pi) Real.pi} :=
    (isOpen_Ioo.preimage (by fun_prop : Continuous fun v : E4 => v.1.2)).measurableSet
  have h3 : MeasurableSet {v : E4 | v.1.2 ≠ 0} :=
    (isClosed_eq (by fun_prop : Continuous fun v : E4 => v.1.2) continuous_const).measurableSet.compl
  have h4 : MeasurableSet {v : E4 | 0 < v.2.2} :=
    (isOpen_lt continuous_const (by fun_prop)).measurableSet
  have : Dc = {v : E4 | 0 < v.1.1} ∩ {v : E4 | v.1.2 ∈ Set.Ioo (-Real.pi) Real.pi} ∩
      {v : E4 | v.1.2 ≠ 0} ∩ {v : E4 | 0 < v.2.2} := by
    ext v
    simp [Dc, and_assoc]
  rw [this]
  exact ((h1.inter h2).inter h3).inter h4

lemma abs_det_matCLM_Jm (v : E4) (hv : v ∈ Dc) :
    |(matCLM (Jm v)).det| = 4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2 := by
  rw [det_matCLM, det_Jm v hv.2.2.2.ne', abs_neg]
  have : 0 < v.1.1 := hv.1
  exact abs_of_nonneg (by positivity)

lemma hasFDerivWithinAt_Ψc (v : E4) (hv : v ∈ Dc) :
    HasFDerivWithinAt Ψc (matCLM (Jm v)) Dc v :=
  (hasFDerivAt_Ψc v hv.2.2.2.ne').hasFDerivWithinAt

end AutomorphicForm.GL2Real.EllipticCoords
p2m_reactivate "P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm.GL2Real P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm.GL2Real.EllipticCoords"
p2m_reactivate "P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm.GL2Real"
p2m_reactivate "P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm"

open AutomorphicForm.GL2Real.EllipticCoords in
theorem solution
    (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Ψ : (ℝ × ℝ) × (ℝ × ℝ) → (ℝ × ℝ) × (ℝ × ℝ))
    (hΨ : ∀ v, Ψ v =
      ((v.1.1 * Real.cos v.1.2 - v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2,
          v.1.1 * Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) / v.2.2),
        (-(v.1.1 * Real.sin v.1.2) / v.2.2,
          v.1.1 * Real.cos v.1.2 + v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2)))
    (D : Set ((ℝ × ℝ) × (ℝ × ℝ)))
    (hD : D = {v | 0 < v.1.1 ∧ v.1.2 ∈ Set.Ioo (-Real.pi) Real.pi ∧ v.1.2 ≠ 0 ∧ 0 < v.2.2})
    (f : (ℝ × ℝ) × (ℝ × ℝ) → F) :
    Set.InjOn Ψ D ∧ MeasurableSet (Ψ '' D) ∧
      (IntegrableOn f (Ψ '' D) ↔
        IntegrableOn (fun v => (4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2) • f (Ψ v)) D) ∧
      ∫ w in Ψ '' D, f w = ∫ v in D, (4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2) • f (Ψ v) := by
  have hΨc : Ψ = Ψc := funext fun v => (hΨ v).trans rfl
  have hDc : D = Dc := hD
  subst hΨc hDc
  refine ⟨injOn_Ψc, ?_, ?_, ?_⟩
  · exact measurable_image_of_fderivWithin measurableSet_Dc hasFDerivWithinAt_Ψc injOn_Ψc
  · rw [integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume measurableSet_Dc
      hasFDerivWithinAt_Ψc injOn_Ψc f]
    exact integrableOn_congr_fun (fun v hv => by simp only [abs_det_matCLM_Jm v hv]) measurableSet_Dc
  · rw [integral_image_eq_integral_abs_det_fderiv_smul volume measurableSet_Dc
      hasFDerivWithinAt_Ψc injOn_Ψc f]
    exact setIntegral_congr_fun measurableSet_Dc (fun v hv => by simp only [abs_det_matCLM_Jm v hv])

end
p2m_reactivate "P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm.GL2Real P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.AutomorphicForm.GL2Real.EllipticCoords"

end S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul
end P2MW

-- merged from Theorems/Thm_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.lean
section
set_option autoImplicit false

open MeasureTheory

theorem AutomorphicForm.GL2Real.setIntegral_image_ellipticCoords_eq_integral_jacobian_smul
    (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Ψ : (ℝ × ℝ) × (ℝ × ℝ) → (ℝ × ℝ) × (ℝ × ℝ))
    (hΨ : ∀ v, Ψ v =
      ((v.1.1 * Real.cos v.1.2 - v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2,
          v.1.1 * Real.sin v.1.2 * (v.2.1 ^ 2 + v.2.2 ^ 2) / v.2.2),
        (-(v.1.1 * Real.sin v.1.2) / v.2.2,
          v.1.1 * Real.cos v.1.2 + v.1.1 * Real.sin v.1.2 * v.2.1 / v.2.2)))
    (D : Set ((ℝ × ℝ) × (ℝ × ℝ)))
    (hD : D = {v | 0 < v.1.1 ∧ v.1.2 ∈ Set.Ioo (-Real.pi) Real.pi ∧ v.1.2 ≠ 0 ∧ 0 < v.2.2})
    (f : (ℝ × ℝ) × (ℝ × ℝ) → F) :
    Set.InjOn Ψ D ∧ MeasurableSet (Ψ '' D) ∧
      (IntegrableOn f (Ψ '' D) ↔
        IntegrableOn (fun v => (4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2) • f (Ψ v)) D) ∧
      ∫ w in Ψ '' D, f w = ∫ v in D, (4 * v.1.1 ^ 3 * Real.sin v.1.2 ^ 2 / v.2.2 ^ 2) • f (Ψ v) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_GL2Real_setIntegral_image_ellipticCoords_eq_integral_jacobian_smul.solution

end
