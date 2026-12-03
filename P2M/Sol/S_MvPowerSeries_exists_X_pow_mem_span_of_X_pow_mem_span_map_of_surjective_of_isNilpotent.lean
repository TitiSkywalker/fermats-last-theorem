import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPowerSeries_exists_X_pow_mem_span_of_X_pow_mem_span_map_of_surjective_of_isNilpotent

set_option autoImplicit false

universe u

namespace PowMemLift

open MvPowerSeries

variable {R S : Type u} [CommRing R] [CommRing S]

theorem map_surjective_of_surjective {σ : Type} (π : R →+* S) (hπ : Function.Surjective π) :
    Function.Surjective (MvPowerSeries.map (σ := σ) π) := by
  intro g
  refine ⟨fun n => Function.surjInv hπ (g n), ?_⟩
  ext n
  rw [coeff_map]
  exact Function.surjInv_eq hπ (g n)

theorem coeff_mul_mem {σ : Type} (I J : Ideal R) (f g : MvPowerSeries σ R)
    (hf : ∀ n, coeff n f ∈ I) (hg : ∀ n, coeff n g ∈ J) (n : σ →₀ ℕ) :
    coeff n (f * g) ∈ I * J := by
  classical
  rw [coeff_mul]
  exact Ideal.sum_mem _ fun x _ => Ideal.mul_mem_mul (hf _) (hg _)

theorem coeff_pow_mem {σ : Type} (I : Ideal R) (f : MvPowerSeries σ R) (hf : ∀ n, coeff n f ∈ I) :
    ∀ (k : ℕ) (n : σ →₀ ℕ), coeff n (f ^ k) ∈ I ^ k := by
  classical
  intro k
  induction k with
  | zero => intro n; rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
  | succ k ih =>
    intro n
    rw [pow_succ, pow_succ]
    exact coeff_mul_mem _ _ _ _ ih hf n

end PowMemLift

open MvPowerSeries in
theorem solution
    {R S : Type u} [CommRing R] [CommRing S] (π : R →+* S) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {σ ι : Type} [Fintype σ] [DecidableEq σ] [Fintype ι] (φ : ι → MvPowerSeries σ R)
    (h : ∃ N : ℕ, ∀ s : σ, (MvPowerSeries.X s : MvPowerSeries σ S) ^ N ∈
      Ideal.span (Set.range fun j => MvPowerSeries.map π (φ j))) :
    ∃ N : ℕ, ∀ s : σ, (MvPowerSeries.X s : MvPowerSeries σ R) ^ N ∈ Ideal.span (Set.range φ) := by
  classical
  obtain ⟨M, hM⟩ := hker
  obtain ⟨N, hN⟩ := h
  refine ⟨N * M, fun s => ?_⟩
  obtain ⟨c, hc⟩ := Ideal.mem_span_range_iff_exists_fun.mp (hN s)
  choose c' hc' using fun j => PowMemLift.map_surjective_of_surjective (σ := σ) π hπ (c j)
  set E : MvPowerSeries σ R := X s ^ N - ∑ j, c' j * φ j with hE
  have hEmap : MvPowerSeries.map π E = 0 := by
    simp only [hE, map_sub, map_pow, MvPowerSeries.map_X, map_sum, map_mul, hc', hc, sub_self]
  have hEcoeff : ∀ n, coeff n E ∈ RingHom.ker π := fun n => by
    rw [RingHom.mem_ker, ← coeff_map, hEmap, map_zero]
  have hEM : E ^ M = 0 := by
    ext n
    have := PowMemLift.coeff_pow_mem (RingHom.ker π) E hEcoeff M n
    rw [hM] at this
    rw [map_zero]
    exact (Submodule.mem_bot _).mp this
  have hA : X s ^ N - E ∈ Ideal.span (Set.range φ) := by
    have : X s ^ N - E = ∑ j, c' j * φ j := by rw [hE]; ring
    rw [this]
    exact Ideal.sum_mem _ fun j _ => Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨j, rfl⟩)
  rw [pow_mul, show (X s : MvPowerSeries σ R) ^ N = (X s ^ N - E) + E from by ring,
    ← Ideal.Quotient.eq_zero_iff_mem, map_pow, map_add, (Ideal.Quotient.eq_zero_iff_mem).mpr hA,
    zero_add, ← map_pow, hEM, map_zero]

end S_MvPowerSeries_exists_X_pow_mem_span_of_X_pow_mem_span_map_of_surjective_of_isNilpotent
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_exists_X_pow_mem_span_of_X_pow_mem_span_map_of_surjective_of_isNilpotent.lean
section
set_option autoImplicit false

universe u

theorem MvPowerSeries.exists_X_pow_mem_span_of_X_pow_mem_span_map_of_surjective_of_isNilpotent
    {R S : Type u} [CommRing R] [CommRing S] (π : R →+* S) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {σ ι : Type} [Fintype σ] [DecidableEq σ] [Fintype ι] (φ : ι → MvPowerSeries σ R)
    (h : ∃ N : ℕ, ∀ s : σ, (MvPowerSeries.X s : MvPowerSeries σ S) ^ N ∈
      Ideal.span (Set.range fun j => MvPowerSeries.map π (φ j))) :
    ∃ N : ℕ, ∀ s : σ, (MvPowerSeries.X s : MvPowerSeries σ R) ^ N ∈ Ideal.span (Set.range φ) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_X_pow_mem_span_of_X_pow_mem_span_map_of_surjective_of_isNilpotent.solution

end
