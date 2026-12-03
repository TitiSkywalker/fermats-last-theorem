import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional

set_option autoImplicit false

theorem solution
    {X : Type*} (Y : Submodule ℂ (X → ℂ)) [FiniteDimensional ℂ ↥Y]
    (T : ℕ → (↥Y →ₗ[ℂ] (X → ℂ)))
    (hT : ∀ (y : ↥Y) (x : X), Filter.Tendsto (fun n => T n y x) Filter.atTop (nhds ((y : X → ℂ) x))) :
    ∃ n, ∀ y : ↥Y, T n y = 0 → y = 0 := by
  classical
  let ev : X → (↥Y →ₗ[ℂ] ℂ) := fun x =>
    { toFun := fun y => (y : X → ℂ) x
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let W : Finset X → Submodule ℂ ↥Y := fun s => ⨅ x ∈ s, LinearMap.ker (ev x)
  have hW_anti : ∀ s t : Finset X, s ⊆ t → W t ≤ W s := fun s t hst =>
    biInf_mono hst
  have hsep : ∃ s : Finset X, W s = ⊥ := by
    suffices h : ∀ (d : ℕ) (s : Finset X), Module.finrank ℂ ↥(W s) ≤ d → ∃ t : Finset X, W t = ⊥ from
      h _ ∅ le_rfl
    intro d
    induction d with
    | zero =>
      intro s hs
      exact ⟨s, Submodule.finrank_eq_zero.mp (Nat.le_zero.mp hs)⟩
    | succ d ih =>
      intro s hs
      by_cases hbot : W s = ⊥
      · exact ⟨s, hbot⟩
      · obtain ⟨y, hyW, hy0⟩ := (Submodule.ne_bot_iff (W s)).mp hbot
        have hyfun : (y : X → ℂ) ≠ 0 := fun h => hy0 (Subtype.ext h)
        obtain ⟨x, hx⟩ : ∃ x, (y : X → ℂ) x ≠ 0 := Function.ne_iff.mp hyfun
        refine ih (insert x s) (Nat.le_of_lt_succ (lt_of_lt_of_le ?_ hs))
        apply Submodule.finrank_lt_finrank_of_lt
        refine lt_of_le_of_ne (hW_anti s _ (Finset.subset_insert x s)) fun heq => hx ?_
        have hy' : y ∈ W (insert x s) := heq ▸ hyW
        have h1 := (Submodule.mem_iInf _).mp hy' x
        have h2 := (Submodule.mem_iInf _).mp h1 (Finset.mem_insert_self x s)
        simpa [ev] using h2
  obtain ⟨s, hs⟩ := hsep
  let Φ : (X → ℂ) →ₗ[ℂ] (↥s → ℂ) :=
    { toFun := fun f i => f i
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hΦinj : ∀ y : ↥Y, Φ (y : X → ℂ) = 0 → y = 0 := by
    intro y hy
    have hyW : y ∈ W s := by
      refine (Submodule.mem_iInf _).mpr fun x => (Submodule.mem_iInf _).mpr fun hx => ?_
      show (y : X → ℂ) x = 0
      exact congr_fun hy ⟨x, hx⟩
    rw [hs] at hyW
    exact (Submodule.mem_bot ℂ).mp hyW
  let b := Module.finBasis ℂ ↥Y
  let v : Fin (Module.finrank ℂ ↥Y) → (↥s → ℂ) := fun j => Φ (b j : X → ℂ)
  have hv : LinearIndependent ℂ v := by
    refine LinearIndependent.map' b.linearIndependent (Φ ∘ₗ Y.subtype) ?_
    rw [LinearMap.ker_eq_bot']
    intro y hy
    exact hΦinj y hy
  have htend : Filter.Tendsto (fun n => fun j => Φ (T n (b j))) Filter.atTop (nhds v) := by
    rw [tendsto_pi_nhds]
    intro j
    rw [tendsto_pi_nhds]
    intro i
    exact hT (b j) i
  obtain ⟨n, hn⟩ := (htend.eventually hv.eventually).exists
  refine ⟨n, fun y hy => ?_⟩
  have h0 : ∑ j, (b.repr y j) • Φ (T n (b j)) = 0 := by
    have hΦ0 : Φ (T n y) = 0 := by rw [hy, map_zero]
    have hy' : y = ∑ j, (b.repr y j) • b j := (b.sum_repr y).symm
    rw [hy', map_sum, map_sum] at hΦ0
    simpa only [map_smul] using hΦ0
  have hc := Fintype.linearIndependent_iff.mp hn (fun j => b.repr y j) h0
  rw [← b.sum_repr y]
  exact Finset.sum_eq_zero fun j _ => by rw [show b.repr y j = 0 from hc j, zero_smul]

end S_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional.lean
section
set_option autoImplicit false

theorem LinearMap.exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional
    {X : Type*} (Y : Submodule ℂ (X → ℂ)) [FiniteDimensional ℂ ↥Y]
    (T : ℕ → (↥Y →ₗ[ℂ] (X → ℂ)))
    (hT : ∀ (y : ↥Y) (x : X), Filter.Tendsto (fun n => T n y x) Filter.atTop (nhds ((y : X → ℂ) x))) :
    ∃ n, ∀ y : ↥Y, T n y = 0 → y = 0 := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional.solution

end
