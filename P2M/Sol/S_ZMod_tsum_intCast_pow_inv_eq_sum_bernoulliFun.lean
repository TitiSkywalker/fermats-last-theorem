import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.ZMod
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.ZetaValues
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.ContDiff.Polynomial
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.BernoulliPolynomials
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.DirichletCharacter.GaussSum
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ZMod_tsum_intCast_pow_inv_eq_sum_bernoulliFun

set_option autoImplicit false

open Real Complex
open scoped Nat

namespace CardC0

variable {N : ℕ} [NeZero N] {k : ℕ}

lemma hasSum_twisted (hk : 2 ≤ k) (r : ZMod N) :
    HasSum (fun d : ℤ => ZMod.stdAddChar (r * (d : ZMod N)) * ((d : ℂ) ^ k)⁻¹)
      (-(2 * π * I) ^ k / k ! * (bernoulliFun k ((r.val : ℝ) / N) : ℂ)) := by
  have hx : ((r.val : ℝ) / N) ∈ Set.Icc (0 : ℝ) 1 := by
    refine ⟨by positivity, ?_⟩
    rw [div_le_one (by exact_mod_cast NeZero.pos N)]
    exact_mod_cast (ZMod.val_lt r).le
  have h := hasSum_one_div_pow_mul_fourier_mul_bernoulliFun hk hx
  refine h.congr_fun fun d => ?_
  rw [fourier_coe_apply, one_div, mul_comm]
  congr 1
  have : (r * (d : ZMod N) : ZMod N) = (((r.val : ℤ) * d : ℤ) : ZMod N) := by
    simp
  rw [this, ZMod.stdAddChar_coe]
  congr 1
  push_cast
  ring

lemma summable_inv_pow (hk : 2 ≤ k) : Summable fun d : ℤ => ((d : ℂ) ^ k)⁻¹ := by
  have : Summable fun d : ℤ => (1 : ℝ) / (d : ℝ) ^ k := Real.summable_one_div_int_pow.mpr (by omega)
  have := (this.map Complex.ofRealCLM Complex.ofRealCLM.continuous)
  refine this.congr fun d => ?_
  simp

lemma norm_stdAddChar (x : ZMod N) : ‖ZMod.stdAddChar x‖ = 1 := by
  rw [ZMod.stdAddChar_apply]
  exact Circle.norm_coe _

lemma summable_twisted (hk : 2 ≤ k) (r : ZMod N) :
    Summable fun d : ℤ => ZMod.stdAddChar (r * (d : ZMod N)) * ((d : ℂ) ^ k)⁻¹ := by
  refine Summable.of_norm_bounded (g := fun d : ℤ => ‖((d : ℂ) ^ k)⁻¹‖) (summable_inv_pow hk).norm ?_
  intro d
  rw [norm_mul, norm_stdAddChar, one_mul]

lemma indicator_eq_sum (a b : ZMod N) :
    (if b = a then (1 : ℂ) else 0) =
      (N : ℂ)⁻¹ * ∑ r : ZMod N, ZMod.stdAddChar (-(r * a)) * ZMod.stdAddChar (r * b) := by
  have h := AddChar.sum_mulShift (b - a) (ZMod.isPrimitive_stdAddChar N)
  simp only [ZMod.card, sub_eq_zero] at h
  have h2 : ∑ r : ZMod N, ZMod.stdAddChar (-(r * a)) * ZMod.stdAddChar (r * b) =
      ∑ r : ZMod N, ZMod.stdAddChar (r * (b - a)) := by
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [← AddChar.map_add_eq_mul]
    congr 1; ring
  rw [h2, h]
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne N
  split_ifs <;> simp [hN]

theorem main (hk : 2 ≤ k) (a : ZMod N) :
    ∑' d : {d : ℤ // (d : ZMod N) = a}, ((d : ℂ) ^ k)⁻¹ =
      -(2 * π * I) ^ k / (k ! * N) *
        ∑ r : ZMod N, ZMod.stdAddChar (-(r * a)) * (bernoulliFun k ((r.val : ℝ) / N) : ℂ) := by

  have h1 : ∑' d : {d : ℤ // (d : ZMod N) = a}, ((d : ℂ) ^ k)⁻¹ =
      ∑' d : ℤ, (if (d : ZMod N) = a then (1 : ℂ) else 0) * ((d : ℂ) ^ k)⁻¹ := by
    rw [show (∑' d : {d : ℤ // (d : ZMod N) = a}, ((d : ℂ) ^ k)⁻¹) =
        ∑' d : ({d : ℤ | (d : ZMod N) = a} : Set ℤ), ((d : ℂ) ^ k)⁻¹ from rfl,
      tsum_subtype {d : ℤ | (d : ZMod N) = a} (fun d : ℤ => ((d : ℂ) ^ k)⁻¹)]
    refine tsum_congr fun d => ?_
    simp only [Set.indicator_apply, Set.mem_setOf_eq]
    split_ifs <;> simp
  rw [h1]

  have h2 : ∀ d : ℤ, (if (d : ZMod N) = a then (1 : ℂ) else 0) * ((d : ℂ) ^ k)⁻¹ =
      ∑ r : ZMod N, ((N : ℂ)⁻¹ * ZMod.stdAddChar (-(r * a))) *
        (ZMod.stdAddChar (r * (d : ZMod N)) * ((d : ℂ) ^ k)⁻¹) := by
    intro d
    rw [indicator_eq_sum a, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun r _ => ?_
    ring
  simp_rw [h2]
  rw [Summable.tsum_finsetSum (fun r _ => (summable_twisted hk r).mul_left _)]
  simp_rw [tsum_mul_left]

  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [(hasSum_twisted hk r).tsum_eq]
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne N
  field_simp

end CardC0

theorem solution (N : ℕ) [NeZero N] (k : ℕ) (hk : 2 ≤ k)
    (a : ZMod N) :
    ∑' d : {d : ℤ // (d : ZMod N) = a}, ((d : ℂ) ^ k)⁻¹ =
      -(2 * π * I) ^ k / (k ! * N) *
        ∑ r : ZMod N, ZMod.stdAddChar (-(r * a)) * (bernoulliFun k ((r.val : ℝ) / N) : ℂ) :=
  CardC0.main hk a

end S_ZMod_tsum_intCast_pow_inv_eq_sum_bernoulliFun
end P2MW

-- merged from Theorems/Thm_ZMod_tsum_intCast_pow_inv_eq_sum_bernoulliFun.lean
section
set_option autoImplicit false

open Real Complex
open scoped Nat

theorem ZMod.tsum_intCast_pow_inv_eq_sum_bernoulliFun (N : ℕ) [NeZero N] (k : ℕ) (hk : 2 ≤ k)
    (a : ZMod N) :
    ∑' d : {d : ℤ // (d : ZMod N) = a}, ((d : ℂ) ^ k)⁻¹ =
      -(2 * π * I) ^ k / (k ! * N) *
        ∑ r : ZMod N, ZMod.stdAddChar (-(r * a)) * (bernoulliFun k ((r.val : ℝ) / N) : ℂ) := by p2m_exact_reverting @_root_.P2MW.S_ZMod_tsum_intCast_pow_inv_eq_sum_bernoulliFun.solution

end
