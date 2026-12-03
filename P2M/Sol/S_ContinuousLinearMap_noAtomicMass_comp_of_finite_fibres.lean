import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ContinuousLinearMap_noAtomicMass_comp_of_finite_fibres

set_option autoImplicit false

open Set Filter Topology

namespace NoAtomPush

variable {Y : Type*} [TopologicalSpace Y]

theorem continuous_piece (h : Y → ℂ) (hh : Continuous h) (A : Set Y) [∀ y, Decidable (y ∈ A)] (hA : IsOpen A)
    (hz : ∀ x ∉ A, (∀ᶠ y in 𝓝 x, y ∉ A) ∨ h x = 0) :
    Continuous (fun y => if y ∈ A then h y else 0) := by
  refine continuous_iff_continuousAt.mpr fun x => ?_
  by_cases hx : x ∈ A
  ·
    have heq : (fun y => if y ∈ A then h y else 0) =ᶠ[𝓝 x] h :=
      Filter.eventuallyEq_of_mem (hA.mem_nhds hx) fun y hy => if_pos hy
    exact (hh.continuousAt.congr heq.symm)
  ·
    have hx0 : (if x ∈ A then h x else 0) = 0 := if_neg hx
    rw [ContinuousAt, hx0]
    have hbound : ∀ᶠ y in 𝓝 x, ‖(if y ∈ A then h y else 0)‖ ≤ ‖h y - h x‖ := by
      rcases hz x hx with hev | h0
      · exact hev.mono fun y hy => by simp [hy]
      · refine Filter.Eventually.of_forall fun y => ?_
        by_cases hy : y ∈ A
        · simp [hy, h0]
        · simp [hy]
    have hlim : Tendsto (fun y => ‖h y - h x‖) (𝓝 x) (𝓝 0) := by
      have : Tendsto (fun y => h y - h x) (𝓝 x) (𝓝 (h x - h x)) := (hh.tendsto x).sub tendsto_const_nhds
      rw [sub_self] at this
      exact tendsto_norm_zero.comp this
    exact squeeze_zero_norm' hbound hlim

end NoAtomPush

open NoAtomPush in
theorem solution
    {ιK ιL : Type} (XK : Set (ιK → ℂ × ℂ)) (hXKc : IsCompact XK) (X : Set (ιL → ℂ × ℂ)) (T : Finset ιK)
    (w' : ιK → ιL)
    (B : ιK → ℂ × ℂ → ℂ × ℂ) (hBc : ∀ v ∈ T, Continuous (B v))
    (hBf : ∀ v ∈ T, ∀ c : ℂ × ℂ, ((B v) ⁻¹' {c}).Finite)
    (bc : C(XK, X))
    (hbc : ∀ (x : XK), ∀ v ∈ T, ((bc x : X) : ιL → ℂ × ℂ) (w' v) = B v ((x : ιK → ℂ × ℂ) v))
    (Λ : C(XK, ℂ) →L[ℂ] ℂ)
    (hΛ : ∀ (τ : ιK → ℂ × ℂ), ∀ ε > (0 : ℝ), ∃ U : ιK → Set (ℂ × ℂ), (∀ v ∈ T, IsOpen (U v) ∧ τ v ∈ U v) ∧
      ∀ g : C(XK, ℂ), (∀ y : XK, (∃ v ∈ T, (y : ιK → ℂ × ℂ) v ∉ U v) → g y = 0) → (∀ y, ‖g y‖ ≤ 1) →
        ‖Λ g‖ < ε) :
    ∀ (τ : ιK → ℂ × ℂ), ∀ ε > (0 : ℝ), ∃ U : ιK → Set (ℂ × ℂ), (∀ v ∈ T, IsOpen (U v) ∧ τ v ∈ U v) ∧
      ∀ g : C(X, ℂ), (∀ y : X, (∃ v ∈ T, (y : ιL → ℂ × ℂ) (w' v) ∉ U v) → g y = 0) → (∀ y, ‖g y‖ ≤ 1) →
        ‖Λ (g.comp bc)‖ < ε := by
  classical
  intro τ ε hε

  have hfin : ∀ v : ιK, ((if v ∈ T then (B v) ⁻¹' {τ v} else ∅ : Set (ℂ × ℂ))).Finite := by
    intro v
    by_cases hv : v ∈ T
    · rw [if_pos hv]; exact hBf v hv (τ v)
    · rw [if_neg hv]; exact Set.finite_empty
  let Fs : ιK → Finset (ℂ × ℂ) := fun v => (hfin v).toFinset
  have hFs : ∀ v ∈ T, ∀ c : ℂ × ℂ, c ∈ Fs v ↔ B v c = τ v := by
    intro v hv c
    simp only [Fs, Set.Finite.mem_toFinset, if_pos hv, Set.mem_preimage, Set.mem_singleton_iff]

  let Sec : Type := ∀ v : T, (Fs v.1 : Set (ℂ × ℂ))
  haveI : Fintype Sec := inferInstance
  set Nsec : ℕ := Fintype.card Sec with hNsec
  set ε' : ℝ := ε / (Nsec + 1) with hε'
  have hε'pos : 0 < ε' := div_pos hε (by positivity)

  let τs : Sec → ιK → ℂ × ℂ := fun s v => if hv : v ∈ T then ((s ⟨v, hv⟩ : (Fs v : Set (ℂ × ℂ))) : ℂ × ℂ) else τ v
  have hUs := fun s : Sec => hΛ (τs s) ε' hε'pos
  choose Us hUs_open hUs_small using hUs

  have hsep : ∀ v : ιK, ∃ V : ℂ × ℂ → Set (ℂ × ℂ),
      (∀ c, c ∈ V c ∧ IsOpen (V c)) ∧ (Fs v : Set (ℂ × ℂ)).PairwiseDisjoint V :=
    fun v => (Fs v).finite_toSet.t2_separation
  choose V hV hVdisj using hsep
  let W : ιK → ℂ × ℂ → Set (ℂ × ℂ) := fun v c =>
    V v c ∩ ⋂ s ∈ (Finset.univ.filter fun s : Sec => ∀ hv : v ∈ T, ((s ⟨v, hv⟩ : (Fs v : Set (ℂ × ℂ))) :
      ℂ × ℂ) = c), Us s v
  have hW_open : ∀ v ∈ T, ∀ c ∈ (Fs v : Set (ℂ × ℂ)), IsOpen (W v c) := by
    intro v hv c hc
    exact (hV v c).2.inter (isOpen_biInter_finset fun s _ => (hUs_open s v hv).1)
  have hW_mem : ∀ v ∈ T, ∀ c ∈ (Fs v : Set (ℂ × ℂ)), c ∈ W v c := by
    intro v hv c hc
    refine ⟨(hV v c).1, Set.mem_iInter₂.mpr fun s hs => ?_⟩
    have hs' := (Finset.mem_filter.mp hs).2 hv
    have := (hUs_open s v hv).2
    simp only [τs, dif_pos hv] at this
    rwa [hs'] at this
  have hW_sub_V : ∀ v c, W v c ⊆ V v c := fun v c => Set.inter_subset_left
  have hW_sub_Us : ∀ v (hv : v ∈ T) (s : Sec), W v ((s ⟨v, hv⟩ : (Fs v : Set (ℂ × ℂ))) : ℂ × ℂ) ⊆ Us s v := by
    intro v hv s x hx
    have hx2 := (Set.mem_iInter₂.mp hx.2) s (Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun hv' => rfl⟩)
    exact hx2

  have hKv : ∀ v : ιK, IsCompact ((fun x : ιK → ℂ × ℂ => x v) '' XK) :=
    fun v => hXKc.image (continuous_apply v)
  have hUv : ∀ v ∈ T, ∃ Uv : Set (ℂ × ℂ), IsOpen Uv ∧ τ v ∈ Uv ∧
      ∀ p ∈ (fun x : ιK → ℂ × ℂ => x v) '' XK, B v p ∈ Uv → ∃ c ∈ (Fs v : Set (ℂ × ℂ)), p ∈ W v c := by
    intro v hv

    set C : Set (ℂ × ℂ) := (fun x : ιK → ℂ × ℂ => x v) '' XK \ ⋃ c ∈ (Fs v : Set (ℂ × ℂ)), W v c with hC
    have hCc : IsCompact C := (hKv v).diff (isOpen_biUnion fun c hc => hW_open v hv c hc)
    have hBC : IsCompact (B v '' C) := hCc.image (hBc v hv)
    have hτC : τ v ∉ B v '' C := by
      rintro ⟨p, hp, hpτ⟩
      have hpF : p ∈ (Fs v : Set (ℂ × ℂ)) := by
        rw [Finset.mem_coe, hFs v hv]; exact hpτ
      exact hp.2 (Set.mem_biUnion hpF (hW_mem v hv p hpF))
    refine ⟨(B v '' C)ᶜ, hBC.isClosed.isOpen_compl, hτC, fun p hp hpU => ?_⟩
    by_contra hno
    push Not at hno
    have hpC : p ∈ C := ⟨hp, fun hmem => by
      obtain ⟨c, hc, hpc⟩ := Set.mem_iUnion₂.mp hmem
      exact hno c hc hpc⟩
    exact hpU ⟨p, hpC, rfl⟩
  choose! Uv hUv_open hUv_mem hUv_pre using hUv

  refine ⟨fun v => if v ∈ T then Uv v else Set.univ, fun v hv => ?_, fun g hg hg1 => ?_⟩
  · simp only [if_pos hv]
    exact ⟨hUv_open v hv, hUv_mem v hv⟩

  set h : C(XK, ℂ) := g.comp bc with hh
  let A : Sec → Set XK := fun s => {x | ∀ v : T, ((x : ιK → ℂ × ℂ) v.1) ∈ W v.1 (s v)}
  have hA_open : ∀ s, IsOpen (A s) := by
    intro s
    have : A s = ⋂ v : T, (fun x : XK => (x : ιK → ℂ × ℂ) v.1) ⁻¹' W v.1 (s v) := by
      ext x; simp [A]
    rw [this]
    exact isOpen_iInter_of_finite fun v =>
      (hW_open v.1 v.2 _ (s v).2).preimage ((continuous_apply v.1).comp continuous_subtype_val)

  have hcover : ∀ x : XK, h x ≠ 0 → ∃ s, x ∈ A s := by
    intro x hx
    have hin : ∀ v ∈ T, ((bc x : X) : ιL → ℂ × ℂ) (w' v) ∈ (if v ∈ T then Uv v else Set.univ) := by
      by_contra hno
      push Not at hno
      obtain ⟨v, hv, hvU⟩ := hno
      exact hx (hg (bc x) ⟨v, hv, hvU⟩)
    have hc : ∀ v : T, ∃ c ∈ (Fs v.1 : Set (ℂ × ℂ)), (x : ιK → ℂ × ℂ) v.1 ∈ W v.1 c := by
      intro v
      have h1 := hin v.1 v.2
      rw [if_pos v.2, hbc x v.1 v.2] at h1
      exact hUv_pre v.1 v.2 _ ⟨x, x.2, rfl⟩ h1
    choose cs hcs hxcs using hc
    exact ⟨fun v => ⟨cs v, hcs v⟩, fun v => hxcs v⟩

  have hdisj : ∀ s s' : Sec, s ≠ s' → ∀ x : XK, x ∈ A s → x ∉ A s' := by
    intro s s' hss' x hxs hxs'
    apply hss'
    funext v
    by_contra hne
    have hne' : ((s v : (Fs v.1 : Set (ℂ × ℂ))) : ℂ × ℂ) ≠ ((s' v : (Fs v.1 : Set (ℂ × ℂ))) : ℂ × ℂ) :=
      fun e => hne (Subtype.ext e)
    have hd := hVdisj v.1 (s v).2 (s' v).2 hne'
    exact Set.disjoint_left.mp hd (hW_sub_V _ _ (hxs v)) (hW_sub_V _ _ (hxs' v))

  have hpiece_cont : ∀ s, Continuous (fun y : XK => if y ∈ A s then h y else 0) := by
    intro s
    refine continuous_piece h h.continuous (A s) (hA_open s) fun x hx => ?_
    by_cases hex : ∃ s', x ∈ A s'
    · obtain ⟨s', hs'⟩ := hex
      have hne : s' ≠ s := fun e => hx (e ▸ hs')
      left
      exact Filter.eventually_of_mem ((hA_open s').mem_nhds hs') fun y hy hyA => hdisj s' s hne y hy hyA
    · right
      by_contra h0
      exact hex (hcover x h0)
  let piece : Sec → C(XK, ℂ) := fun s => ⟨fun y => if y ∈ A s then h y else 0, hpiece_cont s⟩
  have hpiece_apply : ∀ s (y : XK), piece s y = if y ∈ A s then h y else 0 := fun s y => rfl

  have hsum : h = ∑ s, piece s := by
    ext x
    rw [ContinuousMap.coe_sum, Finset.sum_apply]
    by_cases hex : ∃ s, x ∈ A s
    · obtain ⟨s, hs⟩ := hex
      rw [Finset.sum_eq_single s (fun s' _ hs' => by rw [hpiece_apply, if_neg (hdisj s s' (Ne.symm hs') x hs)])
        (fun habs => absurd (Finset.mem_univ s) habs), hpiece_apply, if_pos hs]
    · have h0 : h x = 0 := by
        by_contra h0; exact hex (hcover x h0)
      rw [h0, eq_comm]
      exact Finset.sum_eq_zero fun s _ => by rw [hpiece_apply, if_neg (fun hs => hex ⟨s, hs⟩)]

  have hsmall : ∀ s, ‖Λ (piece s)‖ < ε' := by
    intro s
    refine hUs_small s (piece s) (fun y hy => ?_) (fun y => ?_)
    · obtain ⟨v, hv, hyv⟩ := hy
      rw [hpiece_apply, if_neg]
      intro hyA
      exact hyv (hW_sub_Us v hv s (hyA ⟨v, hv⟩))
    · rw [hpiece_apply]
      by_cases hyA : y ∈ A s
      · rw [if_pos hyA, hh, ContinuousMap.comp_apply]; exact hg1 _
      · rw [if_neg hyA, norm_zero]; exact zero_le_one

  calc ‖Λ h‖ = ‖∑ s, Λ (piece s)‖ := by rw [hsum, map_sum]
    _ ≤ ∑ s, ‖Λ (piece s)‖ := norm_sum_le _ _
    _ ≤ ∑ _s : Sec, ε' := Finset.sum_le_sum fun s _ => (hsmall s).le
    _ = Nsec * ε' := by rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hNsec]
    _ < ε := by
        rw [hε', mul_div_assoc']
        rw [div_lt_iff₀ (by positivity)]
        nlinarith

end S_ContinuousLinearMap_noAtomicMass_comp_of_finite_fibres
end P2MW

-- merged from Theorems/Thm_ContinuousLinearMap_noAtomicMass_comp_of_finite_fibres.lean
section
set_option autoImplicit false

theorem ContinuousLinearMap.noAtomicMass_comp_of_finite_fibres
    {ιK ιL : Type} (XK : Set (ιK → ℂ × ℂ)) (hXKc : IsCompact XK) (X : Set (ιL → ℂ × ℂ)) (T : Finset ιK)
    (w' : ιK → ιL)
    (B : ιK → ℂ × ℂ → ℂ × ℂ) (hBc : ∀ v ∈ T, Continuous (B v))
    (hBf : ∀ v ∈ T, ∀ c : ℂ × ℂ, ((B v) ⁻¹' {c}).Finite)
    (bc : C(XK, X))
    (hbc : ∀ (x : XK), ∀ v ∈ T, ((bc x : X) : ιL → ℂ × ℂ) (w' v) = B v ((x : ιK → ℂ × ℂ) v))
    (Λ : C(XK, ℂ) →L[ℂ] ℂ)
    (hΛ : ∀ (τ : ιK → ℂ × ℂ), ∀ ε > (0 : ℝ), ∃ U : ιK → Set (ℂ × ℂ), (∀ v ∈ T, IsOpen (U v) ∧ τ v ∈ U v) ∧
      ∀ g : C(XK, ℂ), (∀ y : XK, (∃ v ∈ T, (y : ιK → ℂ × ℂ) v ∉ U v) → g y = 0) → (∀ y, ‖g y‖ ≤ 1) →
        ‖Λ g‖ < ε) :
    ∀ (τ : ιK → ℂ × ℂ), ∀ ε > (0 : ℝ), ∃ U : ιK → Set (ℂ × ℂ), (∀ v ∈ T, IsOpen (U v) ∧ τ v ∈ U v) ∧
      ∀ g : C(X, ℂ), (∀ y : X, (∃ v ∈ T, (y : ιL → ℂ × ℂ) (w' v) ∉ U v) → g y = 0) → (∀ y, ‖g y‖ ≤ 1) →
        ‖Λ (g.comp bc)‖ < ε := by p2m_exact_reverting @_root_.P2MW.S_ContinuousLinearMap_noAtomicMass_comp_of_finite_fibres.solution

end
