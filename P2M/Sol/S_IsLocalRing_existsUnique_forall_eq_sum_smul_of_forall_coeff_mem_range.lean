import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range

set_option autoImplicit false

open IsLocalRing

theorem solution
    {B : Type} [CommRing B] [IsLocalRing B]
    (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
    [Module B V] [IsScalarTower B (ResidueField B) V]
    (ι : V →ₗ[B] B) (hι : Function.Injective ι)
    {r : ℕ} (bV : Module.Basis (Fin r) (ResidueField B) V)
    {τ : Type} (Δ : MvPowerSeries τ B) (hΔ : ∀ n, MvPowerSeries.coeff n Δ ∈ LinearMap.range ι) :
    (∃! z : Fin r → MvPowerSeries τ (ResidueField B),
        ∀ zl : Fin r → MvPowerSeries τ B, (∀ i, MvPowerSeries.map (residue B) (zl i) = z i) → Δ = ∑ i, ι (bV i) • zl i) ∧
    (∀ z : Fin r → MvPowerSeries τ (ResidueField B), ∃ zl : Fin r → MvPowerSeries τ B, ∀ i, MvPowerSeries.map (residue B) (zl i) = z i) := by
  classical

  have hv : ∀ n, ∃ v : V, ι v = MvPowerSeries.coeff n Δ := fun n => hΔ n
  choose v hv using hv

  have hcoeff : ∀ (zl : Fin r → MvPowerSeries τ B) (n : τ →₀ ℕ),
      MvPowerSeries.coeff n (∑ i, ι (bV i) • zl i) = ι (∑ i, residue B (MvPowerSeries.coeff n (zl i)) • bV i) := by
    intro zl n
    rw [map_sum, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [MvPowerSeries.coeff_smul,
      show residue B (MvPowerSeries.coeff n (zl i)) • bV i = (MvPowerSeries.coeff n (zl i)) • bV i from
        IsScalarTower.algebraMap_smul (A := ResidueField B) (MvPowerSeries.coeff n (zl i)) (bV i),
      LinearMap.map_smul, smul_eq_mul, mul_comm]

  have hlift : ∀ z : Fin r → MvPowerSeries τ (ResidueField B), ∃ zl : Fin r → MvPowerSeries τ B,
      ∀ i, MvPowerSeries.map (residue B) (zl i) = z i := by
    intro z
    refine ⟨fun i n => Classical.choose (residue_surjective (z i n)), fun i => ?_⟩
    ext n
    rw [MvPowerSeries.coeff_map]
    exact Classical.choose_spec (residue_surjective (z i n))
  refine ⟨⟨fun i n => bV.repr (v n) i, ?_, ?_⟩, hlift⟩
  ·
    intro zl hzl
    ext n
    rw [hcoeff, ← hv n]
    congr 1
    have : ∀ i, residue B (MvPowerSeries.coeff n (zl i)) = bV.repr (v n) i := by
      intro i
      have := congrArg (MvPowerSeries.coeff n) (hzl i)
      rw [MvPowerSeries.coeff_map] at this
      exact this
    simp_rw [this]
    exact (bV.sum_repr (v n)).symm
  ·
    intro z hz
    obtain ⟨zl, hzl⟩ := hlift z
    have hΔ' := hz zl hzl
    funext i n
    have hn := congrArg (MvPowerSeries.coeff n) hΔ'
    rw [hcoeff, ← hv n] at hn
    have hvn := hι hn
    have : ∀ j, residue B (MvPowerSeries.coeff n (zl j)) = z j n := by
      intro j
      have := congrArg (MvPowerSeries.coeff n) (hzl j)
      rw [MvPowerSeries.coeff_map] at this
      exact this
    simp_rw [this] at hvn
    have := congrArg (fun w => bV.repr w i) hvn
    simp only [Module.Basis.repr_sum_self] at this
    exact this.symm

end S_IsLocalRing_existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range
end P2MW

-- merged from Theorems/Thm_IsLocalRing_existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range.lean
section
set_option autoImplicit false

open IsLocalRing
theorem IsLocalRing.existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range
    {B : Type} [CommRing B] [IsLocalRing B]
    (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
    [Module B V] [IsScalarTower B (ResidueField B) V]
    (ι : V →ₗ[B] B) (hι : Function.Injective ι)
    {r : ℕ} (bV : Module.Basis (Fin r) (ResidueField B) V)
    {τ : Type} (Δ : MvPowerSeries τ B) (hΔ : ∀ n, MvPowerSeries.coeff n Δ ∈ LinearMap.range ι) :
    (∃! z : Fin r → MvPowerSeries τ (ResidueField B),
        ∀ zl : Fin r → MvPowerSeries τ B, (∀ i, MvPowerSeries.map (residue B) (zl i) = z i) → Δ = ∑ i, ι (bV i) • zl i) ∧
    (∀ z : Fin r → MvPowerSeries τ (ResidueField B), ∃ zl : Fin r → MvPowerSeries τ B, ∀ i, MvPowerSeries.map (residue B) (zl i) = z i) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range.solution

end
