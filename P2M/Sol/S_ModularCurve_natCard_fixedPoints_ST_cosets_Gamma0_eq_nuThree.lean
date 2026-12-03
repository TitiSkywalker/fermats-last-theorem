import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_GenusNumerics
import P2M.Util
namespace P2MW.S_ModularCurve_natCard_fixedPoints_ST_cosets_Gamma0_eq_nuThree

namespace W7SF

open Matrix Matrix.SpecialLinearGroup ModularGroup CongruenceSubgroup
open scoped MatrixGroups

def V (s : ℤ) : SL(2, ℤ) := ⟨!![0, -1; 1, s], by norm_num [Matrix.det_fin_two_of]⟩

def gl (l : ℤ) : SL(2, ℤ) := ⟨!![l, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

theorem V_one : V 1 = S * T := by decide

@[scoped simp] theorem V_00 (s : ℤ) : (V s) 0 0 = 0 := rfl
@[scoped simp] theorem V_01 (s : ℤ) : (V s) 0 1 = -1 := rfl
@[scoped simp] theorem V_10 (s : ℤ) : (V s) 1 0 = 1 := rfl
@[scoped simp] theorem V_11 (s : ℤ) : (V s) 1 1 = s := rfl
@[scoped simp] theorem gl_00 (l : ℤ) : (gl l) 0 0 = l := rfl
@[scoped simp] theorem gl_01 (l : ℤ) : (gl l) 0 1 = -1 := rfl
@[scoped simp] theorem gl_10 (l : ℤ) : (gl l) 1 0 = 1 := rfl
@[scoped simp] theorem gl_11 (l : ℤ) : (gl l) 1 1 = 0 := rfl

theorem inv_mul_lower (g h : SL(2, ℤ)) :
    (g⁻¹ * h) 1 0 = g 0 0 * h 1 0 - g 1 0 * h 0 0 := by
  simp [coe_mul, coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem V_mul_00 (s : ℤ) (g : SL(2, ℤ)) : (V s * g) 0 0 = -g 1 0 := by
  simp [coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

theorem V_mul_10 (s : ℤ) (g : SL(2, ℤ)) : (V s * g) 1 0 = g 0 0 + s * g 1 0 := by
  simp [coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

variable (N : ℕ)

abbrev X : Type := SL(2, ℤ) ⧸ Gamma0 N

theorem mk_eq_mk_iff (g h : SL(2, ℤ)) :
    ((g : X N) = (h : X N)) ↔ ((g 0 0 : ℤ) : ZMod N) * (h 1 0 : ℤ) - (g 1 0 : ℤ) * (h 0 0 : ℤ) = 0 := by
  rw [QuotientGroup.eq, Gamma0_mem, inv_mul_lower]
  push_cast
  exact Iff.rfl

theorem fixed_iff (s : ℤ) (g : SL(2, ℤ)) :
    V s • (g : X N) = (g : X N) ↔
      ((g 0 0 : ℤ) : ZMod N) ^ 2 + (s : ZMod N) * (g 0 0 : ℤ) * (g 1 0 : ℤ)
        + ((g 1 0 : ℤ) : ZMod N) ^ 2 = 0 := by
  rw [MulAction.Quotient.smul_mk, smul_eq_mul, eq_comm, mk_eq_mk_iff, V_mul_00, V_mul_10]
  push_cast
  constructor <;> intro h <;> linear_combination h

abbrev Roots (s : ℤ) : Type := {x : ZMod N // x ^ 2 + (s : ZMod N) * x + 1 = 0}

abbrev Fixed (s : ℤ) : Type := {y : X N // V s • y = y}

variable [NeZero N]

theorem cast_val (x : ZMod N) : (((x.val : ℕ) : ℤ) : ZMod N) = x := by
  rw [Int.cast_natCast, ZMod.natCast_zmod_val]

noncomputable def toFixed (s : ℤ) (x : Roots N s) : Fixed N s :=
  ⟨(gl (x.1.val : ℤ) : X N), by
    rw [fixed_iff]
    simp only [gl_00, gl_10, cast_val, Int.cast_one, mul_one, one_pow]
    exact x.2⟩

theorem toFixed_injective (s : ℤ) : Function.Injective (toFixed N s) := by
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  have h' := congr_arg (fun z : Fixed N s => z.1) h
  simp only [toFixed] at h'
  rw [mk_eq_mk_iff] at h'
  simp only [gl_00, gl_10, cast_val, Int.cast_one, mul_one, one_mul] at h'
  exact Subtype.ext (sub_eq_zero.mp h')

theorem toFixed_surjective (s : ℤ) : Function.Surjective (toFixed N s) := by
  rintro ⟨y, hy⟩
  induction y using QuotientGroup.induction_on with
  | H g =>
    rw [fixed_iff] at hy

    have hdet : ((g 0 0 : ℤ) : ZMod N) * ((g 1 1 : ℤ) : ZMod N)
        - ((g 0 1 : ℤ) : ZMod N) * ((g 1 0 : ℤ) : ZMod N) = 1 := by
      have h := Matrix.det_fin_two (g : Matrix (Fin 2) (Fin 2) ℤ)
      rw [g.det_coe] at h
      have h' := congrArg (Int.cast (R := ZMod N)) h
      push_cast at h'
      exact h'.symm
    set a : ZMod N := ((g 0 0 : ℤ) : ZMod N)
    set b : ZMod N := ((g 0 1 : ℤ) : ZMod N)
    set c : ZMod N := ((g 1 0 : ℤ) : ZMod N)
    set d : ZMod N := ((g 1 1 : ℤ) : ZMod N)

    set w : ZMod N := -((s : ZMod N) * a + c) * d ^ 2 - 2 * a * b * d + b ^ 2 * c
    have hcw : c * w = 1 := by
      linear_combination (a * d - b * c + 1) * hdet - d ^ 2 * hy
    refine ⟨⟨a * w, ?_⟩, ?_⟩
    · linear_combination w ^ 2 * hy - ((s : ZMod N) * a * w + 1 + c * w) * hcw
    · apply Subtype.ext
      simp only [toFixed]
      rw [mk_eq_mk_iff]
      simp only [gl_00, gl_10, cast_val, Int.cast_one, one_mul]
      linear_combination a * hcw

theorem card_fixed_eq (s : ℤ) : Nat.card (Fixed N s) = Nat.card (Roots N s) :=
  (Nat.card_congr (Equiv.ofBijective _ ⟨toFixed_injective N s, toFixed_surjective N s⟩)).symm

theorem card_fixed_ST :
    Nat.card {x : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N //
        (ModularGroup.S * ModularGroup.T) • x = x} =
      ModularCurve.nuThree N := by
  have h : Nat.card {y : X N // (S * T) • y = y} = Nat.card (Roots N 1) := by
    rw [← V_one]; exact card_fixed_eq N 1
  refine h.trans ?_
  unfold ModularCurve.nuThree
  exact Nat.card_congr (Equiv.subtypeEquivRight fun x => by simp)

end W7SF
p2m_reactivate "P2MW.S_ModularCurve_natCard_fixedPoints_ST_cosets_Gamma0_eq_nuThree.W7SF"

open scoped MatrixGroups in
theorem solution (N : ℕ) [NeZero N] :
    Nat.card {x : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N //
        (ModularGroup.S * ModularGroup.T) • x = x} =
      ModularCurve.nuThree N :=
  W7SF.card_fixed_ST N
