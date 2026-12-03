import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.Typeclasses.ZeroOne
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.RCLike.TangentCone
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.HasGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_UnitAddTorus_exists_isProbabilityMeasure_annihilator_integral_prod_fourier

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open MeasureTheory

noncomputable section

namespace AnnihilatorMeasure

abbrev Tor (d : ℕ) : Type := Fin d → AddCircle (1 : ℝ)

def chr {d : ℕ} (n : Fin d → ℤ) (θ : Tor d) : ℂ := ∏ i, fourier (n i) (θ i)

lemma continuous_chr {d : ℕ} (n : Fin d → ℤ) : Continuous (chr n : Tor d → ℂ) := by
  unfold chr; fun_prop

def lin {d : ℕ} (n : Fin d → ℤ) : Tor d →+ AddCircle (1 : ℝ) where
  toFun θ := ∑ i, n i • θ i
  map_zero' := by simp
  map_add' θ θ' := by
    simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib]

lemma toCircle_sum {ι : Type*} (s : Finset ι) (f : ι → AddCircle (1 : ℝ)) :
    AddCircle.toCircle (∑ i ∈ s, f i) = ∏ i ∈ s, AddCircle.toCircle (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [AddCircle.toCircle_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.prod_insert ha, AddCircle.toCircle_add, ih]

lemma chr_eq_toCircle {d : ℕ} (n : Fin d → ℤ) (θ : Tor d) :
    chr n θ = ((AddCircle.toCircle (lin n θ) : Circle) : ℂ) := by
  unfold chr lin
  simp only [fourier_apply, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  rw [toCircle_sum]
  exact (map_prod Circle.coeHom _ _).symm

lemma chr_eq_one_iff {d : ℕ} (n : Fin d → ℤ) (θ : Tor d) : chr n θ = 1 ↔ lin n θ = 0 := by
  rw [chr_eq_toCircle]
  constructor
  · intro h
    have h1 : AddCircle.toCircle (lin n θ) = 1 := Circle.coe_eq_one.mp h
    rw [← AddCircle.toCircle_zero] at h1
    exact AddCircle.injective_toCircle one_ne_zero h1
  · intro h
    rw [h, AddCircle.toCircle_zero]
    rfl

lemma chr_add {d : ℕ} (n : Fin d → ℤ) (θ θ' : Tor d) : chr n (θ + θ') = chr n θ * chr n θ' := by
  rw [chr_eq_toCircle, chr_eq_toCircle, chr_eq_toCircle, map_add, AddCircle.toCircle_add,
    Circle.coe_mul]

lemma lin_single {d : ℕ} (n : Fin d → ℤ) (ψ : (Fin d → ℤ) →+ AddCircle (1 : ℝ)) :
    lin n (fun i => ψ (Pi.single i 1)) = ψ n := by
  classical
  unfold lin
  simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  have hn : n = ∑ i, n i • Pi.single i (1 : ℤ) := by
    ext j
    simp [Finset.sum_apply, Pi.single_apply]
  conv_rhs => rw [hn]
  rw [map_sum]
  simp only [map_zsmul]

def annG {d : ℕ} (Q : AddSubgroup (Fin d → ℤ)) : AddSubgroup (Tor d) where
  carrier := {θ | ∀ q ∈ Q, chr q θ = 1}
  zero_mem' := by
    intro q hq
    rw [chr_eq_one_iff, map_zero]
  add_mem' := by
    intro θ θ' hθ hθ' q hq
    rw [chr_add, hθ q hq, hθ' q hq, one_mul]
  neg_mem' := by
    intro θ hθ q hq
    rw [chr_eq_one_iff] at *
    rw [map_neg, (chr_eq_one_iff q θ).mp (hθ q hq), neg_zero]

lemma mem_annG {d : ℕ} (Q : AddSubgroup (Fin d → ℤ)) (θ : Tor d) :
    θ ∈ annG Q ↔ ∀ q ∈ Q, chr q θ = 1 := Iff.rfl

lemma isClosed_annG {d : ℕ} (Q : AddSubgroup (Fin d → ℤ)) : IsClosed (annG Q : Set (Tor d)) := by
  have : (annG Q : Set (Tor d)) = ⋂ q ∈ Q, (chr q) ⁻¹' {1} := by
    ext θ; simp [mem_annG]
  rw [this]
  exact isClosed_biInter fun q _ => (isClosed_singleton).preimage (continuous_chr q)

lemma exists_mem_annG_chr_ne_one {d : ℕ} (Q : AddSubgroup (Fin d → ℤ)) (n : Fin d → ℤ) (hn : n ∉ Q) :
    ∃ x₀ ∈ annG Q, chr n x₀ ≠ 1 := by
  classical

  set Q' : Submodule ℤ (Fin d → ℤ) := AddSubgroup.toIntSubmodule Q with hQ'
  have hn' : (Submodule.Quotient.mk n : (Fin d → ℤ) ⧸ Q') ≠ 0 := by
    intro h
    rw [Submodule.Quotient.mk_eq_zero] at h
    exact hn h
  obtain ⟨c, hc⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero hn'

  set ι : AddCircle (1 : ℚ) →+ AddCircle (1 : ℝ) :=
    QuotientAddGroup.map (AddSubgroup.zmultiples (1 : ℚ)) (AddSubgroup.zmultiples (1 : ℝ))
      (Rat.castHom ℝ : ℚ →+ ℝ) (by
        intro x hx
        rw [AddSubgroup.mem_comap]
        rw [AddSubgroup.mem_zmultiples_iff] at hx ⊢
        obtain ⟨k, rfl⟩ := hx
        exact ⟨k, by simp⟩) with hι
  have hιinj : ∀ y : AddCircle (1 : ℚ), ι y = 0 → y = 0 := by
    intro y
    induction y using QuotientAddGroup.induction_on with
    | H x =>
      intro hx
      rw [hι, QuotientAddGroup.map_mk, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff] at hx
      obtain ⟨k, hk⟩ := hx
      rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff]
      refine ⟨k, ?_⟩
      apply Rat.cast_injective (α := ℝ)
      simpa using hk
  set ψ : (Fin d → ℤ) →+ AddCircle (1 : ℝ) :=
    ι.comp ((c : ((Fin d → ℤ) ⧸ Q') →+ AddCircle (1 : ℚ)).comp (Submodule.mkQ Q').toAddMonoidHom) with hψ
  have hψQ : ∀ q ∈ Q, ψ q = 0 := by
    intro q hq
    have : (Submodule.mkQ Q' q) = 0 := by
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]; exact hq
    simp [hψ, this]
  have hψn : ψ n ≠ 0 := by
    intro h
    apply hc
    apply hιinj
    simp [hψ] at h
    exact h
  refine ⟨fun i => ψ (Pi.single i 1), ?_, ?_⟩
  · intro q hq
    rw [chr_eq_one_iff, lin_single]
    exact hψQ q hq
  · rw [Ne, chr_eq_one_iff, lin_single]
    exact hψn

theorem main (d : ℕ) (Q : AddSubgroup (Fin d → ℤ)) :
    ∃ m : Measure (Fin d → AddCircle (1 : ℝ)), IsProbabilityMeasure m ∧
      m {θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}ᶜ = 0 ∧
      (∀ n : Fin d → ℤ, n ∈ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 1) ∧
      (∀ n : Fin d → ℤ, n ∉ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 0) ∧
      ({θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}.Infinite →
        ∀ θ : Fin d → AddCircle (1 : ℝ), m {θ} = 0) := by
  classical
  set G := annG Q with hG
  have hann : {θ : Tor d | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1} = (G : Set (Tor d)) := rfl

  haveI : CompactSpace G := isCompact_iff_compactSpace.mp (isClosed_annG Q).isCompact
  set K₀ : TopologicalSpace.PositiveCompacts G := ⊤ with hK₀
  set haar : Measure G := Measure.addHaarMeasure K₀ with hhaar
  have hhaar_univ : haar Set.univ = 1 := by
    have := Measure.addHaarMeasure_self (K₀ := K₀)
    rwa [hK₀, TopologicalSpace.PositiveCompacts.coe_top] at this
  haveI : IsProbabilityMeasure haar := ⟨hhaar_univ⟩
  have hval : Measurable (Subtype.val : G → Tor d) := measurable_subtype_coe
  set m : Measure (Tor d) := Measure.map (Subtype.val : G → Tor d) haar with hm
  haveI hmprob : IsProbabilityMeasure m := Measure.isProbabilityMeasure_map hval.aemeasurable
  have hint : ∀ n : Fin d → ℤ, ∫ θ, chr n θ ∂m = ∫ x : G, chr n (x : Tor d) ∂haar := by
    intro n
    rw [hm, integral_map hval.aemeasurable (continuous_chr n).aestronglyMeasurable]
  refine ⟨m, hmprob, ?_, ?_, ?_, ?_⟩
  ·
    rw [hann, hm, Measure.map_apply hval (isClosed_annG Q).measurableSet.compl]
    have : (Subtype.val : G → Tor d) ⁻¹' (G : Set (Tor d))ᶜ = ∅ := by
      ext x; simp
    rw [this, measure_empty]
  ·
    intro n hn
    show ∫ θ, chr n θ ∂m = 1
    rw [hint]
    have : (fun x : G => chr n (x : Tor d)) = fun _ => (1 : ℂ) := by
      funext x
      exact (mem_annG Q x).mp x.2 n hn
    rw [this, integral_const, probReal_univ, one_smul]
  ·
    intro n hn
    show ∫ θ, chr n θ ∂m = 0
    rw [hint]
    obtain ⟨x₀, hx₀, hne⟩ := exists_mem_annG_chr_ne_one Q n hn
    set I := ∫ x : G, chr n (x : Tor d) ∂haar with hI
    have hinv : ∫ x : G, chr n (((⟨x₀, hx₀⟩ : G) + x : G) : Tor d) ∂haar = I :=
      integral_add_left_eq_self (μ := haar) (fun x : G => chr n (x : Tor d)) ⟨x₀, hx₀⟩
    have hmul : ∫ x : G, chr n (((⟨x₀, hx₀⟩ : G) + x : G) : Tor d) ∂haar = chr n x₀ * I := by
      rw [hI, ← integral_const_mul]
      congr 1
      funext x
      rw [AddSubgroup.coe_add, chr_add]
    rw [hmul] at hinv
    have h2 : (chr n x₀ - 1) * I = 0 := by rw [sub_mul, one_mul, hinv, sub_self]
    rcases mul_eq_zero.mp h2 with h | h
    · exact absurd (sub_eq_zero.mp h) hne
    · exact h
  ·
    intro hinf θ
    rw [hann] at hinf
    haveI : Infinite G := Set.infinite_coe_iff.mpr hinf

    have hpt : ∀ x : G, haar {x} = haar {0} := by
      intro x
      have := measure_preimage_add haar (-x) {0}
      rw [← this]
      congr 1
      ext y
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      rw [neg_add_eq_zero]
      exact eq_comm
    have h0 : haar {0} = 0 := by
      by_contra hne
      have hpos : 0 < haar {0} := pos_iff_ne_zero.mpr hne

      obtain ⟨N, hN⟩ := ENNReal.exists_nat_gt (r := (haar {0})⁻¹) (ENNReal.inv_ne_top.mpr hne)
      obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq G N
      have hle : haar (F : Set G) ≤ 1 := by
        rw [← hhaar_univ]; exact measure_mono (Set.subset_univ _)
      have heq : haar (F : Set G) = N * haar {0} := by
        rw [← sum_measure_singleton (μ := haar) (s := F)]
        simp only [hpt, Finset.sum_const, nsmul_eq_mul, hF]
      rw [heq] at hle
      have h1 : (haar {0})⁻¹ * haar {0} = 1 := ENNReal.inv_mul_cancel hne (measure_ne_top haar _)
      have h2 : (N : ENNReal) * haar {0} > (haar {0})⁻¹ * haar {0} := by
        exact ENNReal.mul_lt_mul_left hne (measure_ne_top haar _) hN
      rw [h1] at h2
      exact absurd hle (not_le.mpr h2)
    rw [hm, Measure.map_apply hval (measurableSet_singleton θ)]
    by_cases hθ : θ ∈ (G : Set (Tor d))
    · have : (Subtype.val : G → Tor d) ⁻¹' {θ} = {⟨θ, hθ⟩} := by
        ext x
        simp only [Set.mem_preimage, Set.mem_singleton_iff]
        constructor
        · intro h; exact Subtype.ext h
        · intro h; rw [h]
      rw [this, hpt, h0]
    · have : (Subtype.val : G → Tor d) ⁻¹' {θ} = ∅ := by
        ext x
        simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_empty_iff_false, iff_false]
        intro h; apply hθ; rw [← h]; exact x.2
      rw [this, measure_empty]

end AnnihilatorMeasure

end

theorem solution (d : ℕ) (Q : AddSubgroup (Fin d → ℤ)) :
    ∃ m : MeasureTheory.Measure (Fin d → AddCircle (1 : ℝ)), MeasureTheory.IsProbabilityMeasure m ∧
      m {θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}ᶜ = 0 ∧
      (∀ n : Fin d → ℤ, n ∈ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 1) ∧
      (∀ n : Fin d → ℤ, n ∉ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 0) ∧
      ({θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}.Infinite →
        ∀ θ : Fin d → AddCircle (1 : ℝ), m {θ} = 0) :=
  AnnihilatorMeasure.main d Q

end S_UnitAddTorus_exists_isProbabilityMeasure_annihilator_integral_prod_fourier
end P2MW

-- merged from Theorems/Thm_UnitAddTorus_exists_isProbabilityMeasure_annihilator_integral_prod_fourier.lean
section
set_option autoImplicit false

open MeasureTheory

theorem UnitAddTorus.exists_isProbabilityMeasure_annihilator_integral_prod_fourier
    (d : ℕ) (Q : AddSubgroup (Fin d → ℤ)) :
    ∃ m : Measure (Fin d → AddCircle (1 : ℝ)), IsProbabilityMeasure m ∧
      m {θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}ᶜ = 0 ∧
      (∀ n : Fin d → ℤ, n ∈ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 1) ∧
      (∀ n : Fin d → ℤ, n ∉ Q → ∫ θ, (∏ i, fourier (n i) (θ i)) ∂m = 0) ∧
      ({θ : Fin d → AddCircle (1 : ℝ) | ∀ q ∈ Q, (∏ i, fourier (q i) (θ i)) = 1}.Infinite →
        ∀ θ : Fin d → AddCircle (1 : ℝ), m {θ} = 0) := by p2m_exact_reverting @_root_.P2MW.S_UnitAddTorus_exists_isProbabilityMeasure_annihilator_integral_prod_fourier.solution

end
