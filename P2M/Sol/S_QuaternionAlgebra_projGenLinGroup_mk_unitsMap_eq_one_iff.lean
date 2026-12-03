import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Rat.Star
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_projGenLinGroup_mk_unitsMap_eq_one_iff

set_option autoImplicit false

open scoped Quaternion MatrixGroups

namespace KerRho9

theorem eq_algebraMap_of_commute {a b : ℚ} (ha : a ≠ 0) (q : ℍ[ℚ, a, b])
    (hi : q * ⟨0, 1, 0, 0⟩ = ⟨0, 1, 0, 0⟩ * q) (hj : q * ⟨0, 0, 1, 0⟩ = ⟨0, 0, 1, 0⟩ * q) :
    q = algebraMap ℚ ℍ[ℚ, a, b] q.re := by
  obtain ⟨q₁, q₂, q₃, q₄⟩ := q
  have hi' := hi
  have hj' := hj
  simp only [QuaternionAlgebra.mk_mul_mk, QuaternionAlgebra.mk.injEq] at hi' hj'
  obtain ⟨-, -, hi3, hi4⟩ := hi'
  obtain ⟨-, hj2, -, hj4⟩ := hj'
  have hq₃ : q₃ = 0 := by linarith
  have hq₂ : q₂ = 0 := by linarith
  have haq₄ : a * q₄ = 0 := by linarith
  have hq₄ : q₄ = 0 := (mul_eq_zero.mp haq₄).resolve_left ha
  subst hq₂ hq₃ hq₄
  rw [QuaternionAlgebra.algebraMap_eq]

end KerRho9

theorem solution
    {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0)
    (L : Type) [Field L] [Algebra ℚ L]
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) L) (hι : Function.Injective ι)
    (ρ : (ℍ[ℚ, a, b])ˣ →* PGL(2, L))
    (hρ : ∀ x : (ℍ[ℚ, a, b])ˣ, ρ x = Matrix.ProjGenLinGroup.mk (Units.map (ι : ℍ[ℚ, a, b] →* Matrix (Fin 2) (Fin 2) L) x)) :
    ∀ x : (ℍ[ℚ, a, b])ˣ, ρ x = 1 ↔ ∃ c : ℚ, c ≠ 0 ∧ (x : ℍ[ℚ, a, b]) = algebraMap ℚ ℍ[ℚ, a, b] c := by
  intro x
  rw [hρ, Matrix.ProjGenLinGroup.mk_eq_one, Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar,
    Units.coe_map]
  change (ι (x : ℍ[ℚ, a, b]) ∈ Set.range (Matrix.scalar (Fin 2))) ↔ _
  constructor
  · rintro ⟨t, ht⟩

    have hcomm : ∀ y : ℍ[ℚ, a, b], (x : ℍ[ℚ, a, b]) * y = y * x := by
      intro y
      apply hι
      rw [map_mul, map_mul, ← ht]
      exact (Matrix.scalar_commute t (fun r' => Commute.all t r') (ι y)).eq
    refine ⟨(x : ℍ[ℚ, a, b]).re, ?_, KerRho9.eq_algebraMap_of_commute ha _ (hcomm _) (hcomm _)⟩
    intro h0
    have hx : (x : ℍ[ℚ, a, b]) = 0 := by
      rw [KerRho9.eq_algebraMap_of_commute ha _ (hcomm _) (hcomm _), h0, map_zero]
    exact x.ne_zero hx
  · rintro ⟨c, -, hc⟩
    refine ⟨algebraMap ℚ L c, ?_⟩
    rw [hc, AlgHom.commutes]
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.algebraMap_matrix_apply]

end S_QuaternionAlgebra_projGenLinGroup_mk_unitsMap_eq_one_iff
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_projGenLinGroup_mk_unitsMap_eq_one_iff.lean
section
set_option autoImplicit false

open scoped Quaternion MatrixGroups

theorem QuaternionAlgebra.projGenLinGroup_mk_unitsMap_eq_one_iff
    {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0)
    (L : Type) [Field L] [Algebra ℚ L]
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) L) (hι : Function.Injective ι)
    (ρ : (ℍ[ℚ, a, b])ˣ →* PGL(2, L))
    (hρ : ∀ x : (ℍ[ℚ, a, b])ˣ, ρ x = Matrix.ProjGenLinGroup.mk (Units.map (ι : ℍ[ℚ, a, b] →* Matrix (Fin 2) (Fin 2) L) x)) :
    ∀ x : (ℍ[ℚ, a, b])ˣ, ρ x = 1 ↔ ∃ c : ℚ, c ≠ 0 ∧ (x : ℍ[ℚ, a, b]) = algebraMap ℚ ℍ[ℚ, a, b] c := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_projGenLinGroup_mk_unitsMap_eq_one_iff.solution

end
