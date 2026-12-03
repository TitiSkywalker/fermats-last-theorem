import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsPreconnected_exists_forall_eq_sum_zsmul_of_continuousOn_of_linearIndependent

set_option autoImplicit false

theorem solution
    {X : Type*} [TopologicalSpace X] {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    {k : ℕ} {S : Set X} (hS : IsPreconnected S)
    (v : Fin k → X → V) (hv : ∀ i, ContinuousOn (v i) S)
    (hlin : ∀ z ∈ S, LinearIndependent ℝ (fun i => v i z))
    (x : X → V) (hx : ContinuousOn x S)
    (hmem : ∀ z ∈ S, ∃ n : Fin k → ℤ, x z = ∑ i, n i • v i z) :
    ∃ n : Fin k → ℤ, ∀ z ∈ S, x z = ∑ i, n i • v i z := by
  classical

  have hch : ∀ z, ∃ n : Fin k → ℤ, z ∈ S → x z = ∑ i, n i • v i z := by
    intro z
    by_cases hz : z ∈ S
    · obtain ⟨n, hn⟩ := hmem z hz; exact ⟨n, fun _ => hn⟩
    · exact ⟨0, fun h => absurd h hz⟩
  choose n hn using hch

  let M : X → (Fin k → ℝ) →ₗ[ℝ] V := fun z => ∑ i, (LinearMap.proj i : (Fin k → ℝ) →ₗ[ℝ] ℝ).smulRight (v i z)
  have hM : ∀ z (c : Fin k → ℝ), M z c = ∑ i, c i • v i z := by
    intro z c
    simp only [M, LinearMap.coe_sum, Finset.sum_apply, LinearMap.smulRight_apply, LinearMap.coe_proj,
      Function.eval]
  have hcast : ∀ z, M z (fun i => (n z i : ℝ)) = ∑ i, n z i • v i z := by
    intro z; rw [hM]; simp [Int.cast_smul_eq_zsmul]
  have hMn : ∀ z ∈ S, M z (fun i => (n z i : ℝ)) = x z := fun z hz => by rw [hcast, hn z hz]

  have hloc : ∀ z₁ ∈ S, ∀ᶠ z in nhdsWithin z₁ S, n z = n z₁ := by
    intro z₁ hz₁

    have hker : LinearMap.ker (M z₁) = ⊥ := by
      rw [LinearMap.ker_eq_bot']
      intro c hc
      rw [hM] at hc
      exact funext fun i => Fintype.linearIndependent_iff.mp (hlin z₁ hz₁) c hc i
    obtain ⟨K, hK, hanti⟩ := (M z₁).exists_antilipschitzWith hker
    have hbound : ∀ c : Fin k → ℝ, ‖c‖ ≤ K * ‖M z₁ c‖ := fun c => hanti.le_mul_norm (map_zero _) c

    set εv : X → ℝ := fun z => ∑ i, ‖v i z₁ - v i z‖ with hεv
    set Δx : X → ℝ := fun z => ‖x z - x z₁‖ with hΔx
    have hεv_cont : ContinuousOn εv S :=
      continuousOn_finsetSum _ fun i _ => (continuousOn_const.sub (hv i)).norm
    have hΔx_cont : ContinuousOn Δx S := (hx.sub continuousOn_const).norm
    have hεv0 : εv z₁ = 0 := by simp [hεv]
    have hΔx0 : Δx z₁ = 0 := by simp [hΔx]
    have tεv : Filter.Tendsto εv (nhdsWithin z₁ S) (nhds 0) := hεv0 ▸ hεv_cont z₁ hz₁
    have tΔx : Filter.Tendsto Δx (nhdsWithin z₁ S) (nhds 0) := hΔx0 ▸ hΔx_cont z₁ hz₁
    set n₁ : ℝ := ‖(fun i => (n z₁ i : ℝ))‖ with hn₁
    have hKpos : (0 : ℝ) < K := by exact_mod_cast hK
    have e1 : ∀ᶠ z in nhdsWithin z₁ S, εv z < 1 / (2 * K) :=
      tεv.eventually_lt_const (by positivity)
    have e2 : ∀ᶠ z in nhdsWithin z₁ S, εv z < 1 / (4 * K * (n₁ + 1)) :=
      tεv.eventually_lt_const (by positivity)
    have e3 : ∀ᶠ z in nhdsWithin z₁ S, Δx z < 1 / (8 * K) :=
      tΔx.eventually_lt_const (by positivity)
    have e4 : ∀ᶠ z in nhdsWithin z₁ S, z ∈ S := eventually_mem_nhdsWithin
    filter_upwards [e1, e2, e3, e4] with z h1 h2 h3 hz

    set c : Fin k → ℝ := fun i => (n z i : ℝ) - (n z₁ i : ℝ) with hc
    have hεv_nn : 0 ≤ εv z := by rw [hεv]; exact Finset.sum_nonneg fun i _ => norm_nonneg _

    have hMc : M z₁ c = (x z - x z₁) + ∑ i, (n z i : ℝ) • (v i z₁ - v i z) := by
      have e : c = (fun i => (n z i : ℝ)) - (fun i => (n z₁ i : ℝ)) := rfl
      rw [e, map_sub, hMn z₁ hz₁, ← hMn z hz, hM, hM]
      simp only [smul_sub, Finset.sum_sub_distrib]
      abel
    have hn_le : ‖(fun i => (n z i : ℝ))‖ ≤ ‖c‖ + n₁ := by
      have : (fun i => (n z i : ℝ)) = c + (fun i => (n z₁ i : ℝ)) := by
        funext i; simp [hc]
      rw [this]; exact norm_add_le _ _
    have hsum : ‖∑ i, (n z i : ℝ) • (v i z₁ - v i z)‖ ≤ ‖(fun i => (n z i : ℝ))‖ * εv z := by
      rw [hεv, Finset.mul_sum]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      rw [norm_smul]
      exact mul_le_mul_of_nonneg_right (norm_le_pi_norm (fun i => (n z i : ℝ)) i) (norm_nonneg _)
    have hc_le : ‖c‖ ≤ K * (Δx z + (‖c‖ + n₁) * εv z) := by
      calc ‖c‖ ≤ K * ‖M z₁ c‖ := hbound c
        _ ≤ K * (Δx z + ‖(fun i => (n z i : ℝ))‖ * εv z) := by
            gcongr
            rw [hMc]
            exact (norm_add_le _ _).trans (add_le_add le_rfl hsum)
        _ ≤ K * (Δx z + (‖c‖ + n₁) * εv z) := by gcongr

    have hKε : K * εv z ≤ 1 / 2 := by
      have h1' : εv z * (2 * K) < 1 := by rwa [lt_div_iff₀ (by positivity)] at h1
      nlinarith [h1', hKpos, hεv_nn]
    have hn₁nn : 0 ≤ n₁ := norm_nonneg _
    have hKn₁ε : K * (n₁ * εv z) ≤ 1 / 4 := by
      have h2' : εv z * (4 * K * (n₁ + 1)) < 1 := by
        rwa [lt_div_iff₀ (by positivity)] at h2
      nlinarith [hεv_nn, hn₁nn, hKpos]
    have hΔnn : 0 ≤ Δx z := by rw [hΔx]; exact norm_nonneg _
    have hKΔ : K * Δx z < 1 / 8 := by
      have h3' : Δx z * (8 * K) < 1 := by rwa [lt_div_iff₀ (by positivity)] at h3
      nlinarith [h3', hKpos, hΔnn]
    have hc1 : ‖c‖ < 1 := by nlinarith [hc_le, hKε, hKn₁ε, hKΔ, norm_nonneg c, hεv_nn]

    funext i
    have hi : ‖c i‖ < 1 := lt_of_le_of_lt (norm_le_pi_norm c i) hc1
    have hi' : |((n z i : ℝ) - (n z₁ i : ℝ))| < 1 := by
      rw [hc, Real.norm_eq_abs] at hi; exact hi
    have hi'' : |n z i - n z₁ i| < 1 := by exact_mod_cast hi'
    rw [Int.abs_lt_one_iff, sub_eq_zero] at hi''
    exact hi''

  haveI : DiscreteTopology (Fin k → ℤ) := inferInstance
  have hcont : ContinuousOn n S := fun z₁ hz₁ =>
    (tendsto_const_nhds.congr' ((hloc z₁ hz₁).mono fun z hz => hz.symm))
  by_cases hSe : S = ∅
  · exact ⟨0, fun z hz => by rw [hSe] at hz; exact absurd hz (Set.notMem_empty _)⟩
  obtain ⟨z₀, hz₀⟩ := Set.nonempty_iff_ne_empty.mpr hSe
  refine ⟨n z₀, fun z hz => ?_⟩
  rw [← hS.constant hcont hz hz₀]
  exact hn z hz

end S_IsPreconnected_exists_forall_eq_sum_zsmul_of_continuousOn_of_linearIndependent
end P2MW

-- merged from Theorems/Thm_IsPreconnected_exists_forall_eq_sum_zsmul_of_continuousOn_of_linearIndependent.lean
section
set_option autoImplicit false

theorem IsPreconnected.exists_forall_eq_sum_zsmul_of_continuousOn_of_linearIndependent
    {X : Type*} [TopologicalSpace X] {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    {k : ℕ} {S : Set X} (hS : IsPreconnected S)
    (v : Fin k → X → V) (hv : ∀ i, ContinuousOn (v i) S)
    (hlin : ∀ z ∈ S, LinearIndependent ℝ (fun i => v i z))
    (x : X → V) (hx : ContinuousOn x S)
    (hmem : ∀ z ∈ S, ∃ n : Fin k → ℤ, x z = ∑ i, n i • v i z) :
    ∃ n : Fin k → ℤ, ∀ z ∈ S, x z = ∑ i, n i • v i z := by p2m_exact_reverting @_root_.P2MW.S_IsPreconnected_exists_forall_eq_sum_zsmul_of_continuousOn_of_linearIndependent.solution

end
