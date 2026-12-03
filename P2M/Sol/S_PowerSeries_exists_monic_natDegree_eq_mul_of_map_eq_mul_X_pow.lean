import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.WeierstrassPreparation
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Eisenstein.Distinguished
import Mathlib.RingTheory.PowerSeries.CoeffMulMem
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PowerSeries_exists_monic_natDegree_eq_mul_of_map_eq_mul_X_pow

set_option autoImplicit false

open IsLocalRing PowerSeries

set_option maxHeartbeats 3200000 in
theorem solution
    {A : Type} [CommRing A] [IsLocalRing A] [IsAdicComplete (maximalIdeal A) A]
    {k : Type} [Field k] (θ : A →+* k) (hθ : ∀ a : A, θ a = 0 ↔ a ∈ maximalIdeal A)
    (g : PowerSeries A) (N : ℕ) (u : PowerSeries k) (hu : IsUnit u)
    (hg : PowerSeries.map θ g = u * PowerSeries.X ^ N) :
    ∃ (P : Polynomial A) (U : PowerSeries A),
      P.Monic ∧ P.natDegree = N ∧ (∀ i : ℕ, i < N → P.coeff i ∈ maximalIdeal A) ∧
      IsUnit U ∧ g = (P : PowerSeries A) * U := by
  classical
  set m : Ideal A := maximalIdeal A with hm

  have hθm : ∀ a ∈ m, θ a = 0 := fun a ha => (hθ a).mpr ha
  let θbar : A ⧸ m →+* k := Ideal.Quotient.lift m θ hθm
  have hθbar : ∀ a : A, θbar (Ideal.Quotient.mk m a) = θ a := fun a => rfl
  have hθbar_inj : Function.Injective θbar := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [hθbar] at hx
    exact Ideal.Quotient.eq_zero_iff_mem.mpr ((hθ a).mp hx)
  have hcomp : θbar.comp (Ideal.Quotient.mk m) = θ := RingHom.ext hθbar

  set gq : PowerSeries (A ⧸ m) := PowerSeries.map (Ideal.Quotient.mk m) g with hgq
  have hmapmap : PowerSeries.map θbar gq = u * PowerSeries.X ^ N := by
    rw [hgq, ← hg, ← hcomp, PowerSeries.map_comp]; rfl
  have hcoeff : ∀ i : ℕ, θbar (PowerSeries.coeff i gq) = if N ≤ i then PowerSeries.coeff (i - N) u else 0 := by
    intro i
    rw [← PowerSeries.coeff_map, hmapmap, PowerSeries.coeff_mul_X_pow']
  have hu0 : PowerSeries.coeff 0 u ≠ 0 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff_apply]
    exact (PowerSeries.isUnit_iff_constantCoeff.mp hu).ne_zero
  have hgq_order : gq.order = N := by
    rw [PowerSeries.order_eq_nat]
    constructor
    · intro h0
      have := hcoeff N
      rw [h0, map_zero, if_pos le_rfl, Nat.sub_self] at this
      exact hu0 this.symm
    · intro i hi
      apply hθbar_inj
      rw [hcoeff i, if_neg (not_le.mpr hi), map_zero]
  have hgq0 : gq ≠ 0 := by
    intro h
    have := hcoeff N
    rw [h, map_zero, map_zero, if_pos le_rfl, Nat.sub_self] at this
    exact hu0 this.symm

  have hgres : g.map (IsLocalRing.residue A) ≠ 0 := by
    have : g.map (IsLocalRing.residue A) = gq := by rw [hgq]; rfl
    rw [this]; exact hgq0
  obtain ⟨f, h, H⟩ := PowerSeries.exists_isWeierstrassFactorization hgres
  have hmtop : maximalIdeal A ≠ ⊤ := Ideal.IsMaximal.ne_top (IsLocalRing.maximalIdeal.isMaximal A)
  have hdeg : f.natDegree = N := by
    have h1 := H.natDegree_eq_toNat_order_map_of_ne_top hmtop
    have h2 : (g.map (Ideal.Quotient.mk (maximalIdeal A))).order = N := by rw [← hm, ← hgq]; exact hgq_order
    rw [h2] at h1
    simpa using h1
  refine ⟨f, h, H.isDistinguishedAt.monic, hdeg, ?_, H.isUnit, H.eq_mul⟩
  intro i hi
  exact H.isDistinguishedAt.mem (by rw [hdeg]; exact hi)

end S_PowerSeries_exists_monic_natDegree_eq_mul_of_map_eq_mul_X_pow
end P2MW

-- merged from Theorems/Thm_PowerSeries_exists_monic_natDegree_eq_mul_of_map_eq_mul_X_pow.lean
section
set_option autoImplicit false

open IsLocalRing PowerSeries

theorem PowerSeries.exists_monic_natDegree_eq_mul_of_map_eq_mul_X_pow
    {A : Type} [CommRing A] [IsLocalRing A] [IsAdicComplete (maximalIdeal A) A]
    {k : Type} [Field k] (θ : A →+* k) (hθ : ∀ a : A, θ a = 0 ↔ a ∈ maximalIdeal A)
    (g : PowerSeries A) (N : ℕ) (u : PowerSeries k) (hu : IsUnit u)
    (hg : PowerSeries.map θ g = u * PowerSeries.X ^ N) :
    ∃ (P : Polynomial A) (U : PowerSeries A),
      P.Monic ∧ P.natDegree = N ∧ (∀ i : ℕ, i < N → P.coeff i ∈ maximalIdeal A) ∧
      IsUnit U ∧ g = (P : PowerSeries A) * U := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_exists_monic_natDegree_eq_mul_of_map_eq_mul_X_pow.solution

end
