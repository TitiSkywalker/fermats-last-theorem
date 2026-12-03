import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Basic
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.MoveAdd
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_forall_coeff_mem_iff_mem_pow_sup_map_of_forall_coeff_eq_zero_iff

set_option autoImplicit false

open PowerSeries

theorem solution
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] (θ : A →+* PowerSeries R) (I : Ideal A)
    (hC : ∀ r : R, θ (algebraMap R A r) = PowerSeries.C r)
    (hfil : ∀ (n : ℕ) (a : A), (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = 0) ↔ a ∈ I ^ n)
    (hsurj : ∀ (n : ℕ) (p : PowerSeries R), ∃ a : A, ∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = PowerSeries.coeff k p)
    (𝔪 : Ideal R) (n : ℕ) (a : A) :
    (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) ∈ 𝔪) ↔ a ∈ I ^ n ⊔ 𝔪.map (algebraMap R A) := by
  classical
  constructor
  · intro h

    choose b hb using fun k : ℕ => hsurj n (PowerSeries.X ^ k)
    set a'' : A := ∑ k ∈ Finset.range n, algebraMap R A (PowerSeries.coeff k (θ a)) * b k with ha''
    have hmem : a'' ∈ 𝔪.map (algebraMap R A) := by
      refine Ideal.sum_mem _ fun k hk => ?_
      exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ (h k (Finset.mem_range.mp hk)))
    have hlow : ∀ k : ℕ, k < n → PowerSeries.coeff k (θ (a - a'')) = 0 := by
      intro k hk
      rw [map_sub, map_sub, ha'', map_sum, map_sum]
      simp only [map_mul, hC, PowerSeries.coeff_C_mul]
      have : ∀ j ∈ Finset.range n, PowerSeries.coeff k (θ a) * 0 = 0 := fun _ _ => mul_zero _
      rw [Finset.sum_eq_single k]
      · rw [hb k k hk, PowerSeries.coeff_X_pow, if_pos rfl, mul_one, sub_self]
      · intro j hj hjk
        rw [hb j k hk, PowerSeries.coeff_X_pow, if_neg (Ne.symm hjk), mul_zero]
      · intro hk'
        exact absurd (Finset.mem_range.mpr hk) hk'
    have hIn : a - a'' ∈ I ^ n := (hfil n _).mp hlow
    have : a = (a - a'') + a'' := by ring
    rw [this]
    exact Submodule.add_mem_sup hIn hmem
  · intro h k hk
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp h
    rw [map_add, map_add]
    refine 𝔪.add_mem ?_ ?_
    · rw [((hfil n y).mpr hy) k hk]; exact 𝔪.zero_mem
    ·
      suffices hall : ∀ z ∈ 𝔪.map (algebraMap R A), ∀ j : ℕ, PowerSeries.coeff j (θ z) ∈ 𝔪 from hall z hz k
      intro z hz
      refine Submodule.span_induction (p := fun z _ => ∀ j : ℕ, PowerSeries.coeff j (θ z) ∈ 𝔪) ?_ ?_ ?_ ?_ hz
      · rintro _ ⟨m, hm, rfl⟩ j
        rw [hC, PowerSeries.coeff_C]
        split_ifs
        · exact hm
        · exact 𝔪.zero_mem
      · intro j; rw [map_zero, map_zero]; exact 𝔪.zero_mem
      · intro x y _ _ hx hy j; rw [map_add, map_add]; exact 𝔪.add_mem (hx j) (hy j)
      · intro c x _ hx j
        rw [smul_eq_mul, map_mul, PowerSeries.coeff_mul]
        exact Ideal.sum_mem _ fun ij _ => Ideal.mul_mem_left _ _ (hx ij.2)

end S_RingHom_forall_coeff_mem_iff_mem_pow_sup_map_of_forall_coeff_eq_zero_iff
end P2MW

-- merged from Theorems/Thm_RingHom_forall_coeff_mem_iff_mem_pow_sup_map_of_forall_coeff_eq_zero_iff.lean
section
set_option autoImplicit false

open PowerSeries

theorem RingHom.forall_coeff_mem_iff_mem_pow_sup_map_of_forall_coeff_eq_zero_iff
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] (θ : A →+* PowerSeries R) (I : Ideal A)
    (hC : ∀ r : R, θ (algebraMap R A r) = PowerSeries.C r)
    (hfil : ∀ (n : ℕ) (a : A), (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = 0) ↔ a ∈ I ^ n)
    (hsurj : ∀ (n : ℕ) (p : PowerSeries R), ∃ a : A, ∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = PowerSeries.coeff k p)
    (𝔪 : Ideal R) (n : ℕ) (a : A) :
    (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) ∈ 𝔪) ↔ a ∈ I ^ n ⊔ 𝔪.map (algebraMap R A) := by p2m_exact_reverting @_root_.P2MW.S_RingHom_forall_coeff_mem_iff_mem_pow_sup_map_of_forall_coeff_eq_zero_iff.solution

end
