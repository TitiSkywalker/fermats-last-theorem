import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_WeierstrassCurve_ReduceHom
import P2M.Util
namespace P2MW.S_WeierstrassCurve_reduceHom_surjective_of_henselianLocalRing

set_option autoImplicit false

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_reduceHom_surjective_of_henselianLocalRing.WeierstrassCurve IsLocalRing Polynomial"

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine Affine.equation_iff' a₃ a₁ WeierstrassCurve.map_a₃ map isElliptic_iff a₄ a₂ a₆ Affine.nonsingular_iff' WeierstrassCurve.map_a₆ reduction toAffine WeierstrassCurve.map_a₂ WeierstrassCurve.map_a₁ WeierstrassCurve.map_a₄ map_Δ map_a₆ map_a₁ Affine.equation_iff_nonsingular map_a₄ Δ map_a₂ map_a₃ reduceHom Affine.Y_mem_of_X_mem map_residue_Δ_ne_zero_iff reducePoint reducePoint_some_of_mem"
namespace ReduceSurjective
p2m_open "WeierstrassCurve"

variable {L : Type*} [Field L] [DecidableEq L] {A : ValuationSubring L} [HenselianLocalRing A]
variable [DecidableEq (ResidueField A)]
variable {W : WeierstrassCurve A} (hΔ : (W.map (residue A)).Δ ≠ 0)

include hΔ in
theorem isElliptic_map_subtype : (W.map A.subtype).IsElliptic := by
  have hu : IsUnit W.Δ := (map_residue_Δ_ne_zero_iff W).mp hΔ
  rw [isElliptic_iff, map_Δ]
  exact hu.map A.subtype

noncomputable def polyY (W : WeierstrassCurve A) (x₀ : A) : A[X] :=
  X ^ 2 + (C (W.a₁ * x₀ + W.a₃) * X - C (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))

noncomputable def polyX (W : WeierstrassCurve A) (y₀ : A) : A[X] :=
  X ^ 3 + (C W.a₂ * X ^ 2 + C (W.a₄ - W.a₁ * y₀) * X + C (W.a₆ - y₀ ^ 2 - W.a₃ * y₀))

omit [DecidableEq L] [HenselianLocalRing A] in
theorem monic_polyY (x₀ : A) : (polyY W x₀).Monic := by
  refine (monic_X_pow 2).add_of_left ?_
  calc degree (C (W.a₁ * x₀ + W.a₃) * X - C (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
      ≤ 1 := (degree_sub_le _ _).trans (max_le (degree_C_mul_X_le _) (degree_C_le.trans (by norm_num)))
    _ < degree ((X : A[X]) ^ 2) := by rw [degree_X_pow]; norm_num

omit [DecidableEq L] [HenselianLocalRing A] in
theorem monic_polyX (y₀ : A) : (polyX W y₀).Monic := by
  refine (monic_X_pow 3).add_of_left ?_
  calc degree (C W.a₂ * X ^ 2 + C (W.a₄ - W.a₁ * y₀) * X + C (W.a₆ - y₀ ^ 2 - W.a₃ * y₀))
      ≤ 2 := by
        refine (degree_add_le _ _).trans (max_le ((degree_add_le _ _).trans (max_le ?_ ?_)) ?_)
        · exact (degree_C_mul_X_pow_le 2 _)
        · exact (degree_C_mul_X_le _).trans (by norm_num)
        · exact degree_C_le.trans (by norm_num)
    _ < degree ((X : A[X]) ^ 3) := by rw [degree_X_pow]; norm_num

omit [DecidableEq L] [HenselianLocalRing A] [DecidableEq (ResidueField A)] in

theorem map_residue_a (W : WeierstrassCurve A) :
    (W.map (residue A)).a₁ = residue A W.a₁ ∧ (W.map (residue A)).a₂ = residue A W.a₂ ∧
      (W.map (residue A)).a₃ = residue A W.a₃ ∧ (W.map (residue A)).a₄ = residue A W.a₄ ∧
        (W.map (residue A)).a₆ = residue A W.a₆ :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

include hΔ in

theorem reduceHom_surjective : Function.Surjective (WeierstrassCurve.reduceHom hΔ) := by
  haveI := isElliptic_map_subtype hΔ
  rintro (_ | ⟨xb, yb, hb⟩)
  · exact ⟨0, map_zero _⟩
  · obtain ⟨x₀, rfl⟩ := IsLocalRing.residue_surjective xb
    obtain ⟨y₀, rfl⟩ := IsLocalRing.residue_surjective yb
    obtain ⟨heq, hpartial⟩ := (Affine.nonsingular_iff' _ _).mp hb
    rw [Affine.equation_iff'] at heq
    obtain ⟨ha₁, ha₂, ha₃, ha₄, ha₆⟩ := map_residue_a W
    simp only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃, WeierstrassCurve.map_a₄, WeierstrassCurve.map_a₆] at heq hpartial

    have mkPt : ∀ (x y : A), (polyY W x).eval y = 0 → residue A x = residue A x₀ →
        residue A y = residue A y₀ →
        ∃ P : (W.map A.subtype).toAffine.Point,
          WeierstrassCurve.reduceHom hΔ P = .some (residue A x₀) (residue A y₀) hb := by
      intro x y hxy hx hy
      have heqA : W.toAffine.Equation x y := by
        rw [Affine.equation_iff']
        simp only [polyY, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_sub] at hxy
        change y ^ 2 + W.a₁ * x * y + W.a₃ * y - (x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆) = 0
        linear_combination hxy
      have heqL : (W.map A.subtype).toAffine.Equation (x : L) (y : L) :=
        (W.toAffine.map_equation A.subtype_injective x y).mpr heqA
      have hnsL : (W.map A.subtype).toAffine.Nonsingular (x : L) (y : L) :=
        Affine.equation_iff_nonsingular.mp heqL
      refine ⟨.some _ _ hnsL, ?_⟩
      change reducePoint hΔ (.some (x : L) (y : L) hnsL) = _
      rw [reducePoint_some_of_mem hΔ hnsL (SetLike.coe_mem x)]
      have hx' : residue A ⟨(x : L), SetLike.coe_mem x⟩ = residue A x₀ := by
        rw [← hx]
      have hy' : residue A ⟨(y : L), Affine.Y_mem_of_X_mem W hnsL.1 (SetLike.coe_mem x)⟩ =
          residue A y₀ := by
        rw [← hy]
      simp only [hx', hy']
    rcases hpartial with hX | hY
    ·
      have h1 : (polyX W y₀).eval x₀ ∈ maximalIdeal A := by
        rw [← residue_eq_zero_iff]
        simp only [polyX, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_sub, map_add,
          map_mul, map_pow, map_sub]
        linear_combination (-1 : ResidueField A) * heq
      have h2 : IsUnit ((polyX W y₀).derivative.eval x₀) := by
        rw [← residue_ne_zero_iff_isUnit]
        have hder : (polyX W y₀).derivative.eval x₀ =
            3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + (W.a₄ - W.a₁ * y₀) := by
          simp only [polyX, derivative_add, derivative_mul, derivative_X_pow, derivative_C,
            derivative_X, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_ofNat, eval_zero, eval_one]
          ring
        rw [hder]
        intro h0
        apply hX
        simp only [map_add, map_mul, map_pow, map_sub, map_ofNat] at h0
        linear_combination (-1 : ResidueField A) * h0
      obtain ⟨x, hroot, hx⟩ := HenselianLocalRing.is_henselian (polyX W y₀) (monic_polyX y₀) x₀ h1 h2
      refine mkPt x y₀ ?_ ?_ rfl
      · have : (polyX W y₀).eval x = 0 := hroot
        simp only [polyX, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_sub] at this
        simp only [polyY, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_sub]
        linear_combination (-1 : A) * this
      · rw [← sub_eq_zero, ← map_sub, residue_eq_zero_iff]
        exact hx
    ·
      have h1 : (polyY W x₀).eval y₀ ∈ maximalIdeal A := by
        rw [← residue_eq_zero_iff]
        simp only [polyY, eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_sub, map_add,
          map_mul, map_pow, map_sub]
        linear_combination heq
      have h2 : IsUnit ((polyY W x₀).derivative.eval y₀) := by
        rw [← residue_ne_zero_iff_isUnit]
        have hder : (polyY W x₀).derivative.eval y₀ = 2 * y₀ + (W.a₁ * x₀ + W.a₃) := by
          simp only [polyY, derivative_add, derivative_sub, derivative_mul, derivative_X_pow,
            derivative_C, derivative_X, eval_add, eval_sub, eval_mul, eval_pow, eval_C, eval_X,
            eval_ofNat, eval_zero, eval_one]
          ring
        rw [hder]
        intro h0
        apply hY
        simp only [map_add, map_mul, map_ofNat] at h0
        linear_combination h0
      obtain ⟨y, hroot, hy⟩ := HenselianLocalRing.is_henselian (polyY W x₀) (monic_polyY x₀) y₀ h1 h2
      refine mkPt x₀ y hroot rfl ?_
      rw [← sub_eq_zero, ← map_sub, residue_eq_zero_iff]
      exact hy

end WeierstrassCurve.ReduceSurjective

theorem solution
    {L : Type*} [Field L] [DecidableEq L] {A : ValuationSubring L} [HenselianLocalRing A]
    [DecidableEq (IsLocalRing.ResidueField A)]
    {W : WeierstrassCurve A} (hΔ : (W.map (IsLocalRing.residue A)).Δ ≠ 0) :
    Function.Surjective (WeierstrassCurve.reduceHom hΔ) :=
  WeierstrassCurve.ReduceSurjective.reduceHom_surjective hΔ
