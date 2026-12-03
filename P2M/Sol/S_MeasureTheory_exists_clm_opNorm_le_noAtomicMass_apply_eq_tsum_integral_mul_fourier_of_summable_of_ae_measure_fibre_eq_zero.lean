import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.List
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.MeasureTheory.Measure.Typeclasses.ZeroOne
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.Notation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.RCLike.TangentCone
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.HasGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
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
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_clm_opNorm_le_noAtomicMass_apply_eq_tsum_integral_mul_fourier_of_summable_of_ae_measure_fibre_eq_zero

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open MeasureTheory Filter Topology
open scoped Real BigOperators ENNReal

noncomputable section

namespace WindEngineSol

abbrev Tor (d : ℕ) : Type := Fin d → AddCircle (1 : ℝ)

def chr {d : ℕ} (n : Fin d → ℤ) (θ : Tor d) : ℂ := ∏ i, fourier (n i) (θ i)

lemma continuous_chr {d : ℕ} (n : Fin d → ℤ) : Continuous (chr n : Tor d → ℂ) := by
  unfold chr
  fun_prop

lemma fourier_add_point {n : ℤ} (x y : AddCircle (1 : ℝ)) :
    fourier n (x + y) = fourier n x * fourier n y := by
  induction x using QuotientAddGroup.induction_on with
  | H a =>
    induction y using QuotientAddGroup.induction_on with
    | H b =>
      have hab : ((a : ℝ) : AddCircle (1 : ℝ)) + ((b : ℝ) : AddCircle (1 : ℝ)) = (((a + b : ℝ)) : AddCircle (1:ℝ)) := by
        push_cast; rfl
      rw [hab, fourier_coe_apply, fourier_coe_apply, fourier_coe_apply, ← Complex.exp_add]
      congr 1
      push_cast
      ring

lemma chr_add {d : ℕ} (n : Fin d → ℤ) (θ θ' : Tor d) : chr n (θ + θ') = chr n θ * chr n θ' := by
  unfold chr
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  simpa using fourier_add_point (n := n i) (θ i) (θ' i)

lemma chr_add_index {d : ℕ} (n n' : Fin d → ℤ) (θ : Tor d) : chr (n + n') θ = chr n θ * chr n' θ := by
  unfold chr
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  simp

lemma norm_chr {d : ℕ} (n : Fin d → ℤ) (θ : Tor d) : ‖chr n θ‖ = 1 := by
  unfold chr
  rw [norm_prod]
  simp

lemma integrable_of_continuous_tor {d : ℕ} (m : Measure (Tor d)) [IsFiniteMeasure m]
    {F : Tor d → ℂ} (hF : Continuous F) : Integrable F m :=
  hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace F)

section Engine

variable {a d : ℕ} {Y : Type} [TopologicalSpace Y] [MeasurableSpace Y] [OpensMeasurableSpace Y]

def innerF (m : Measure (Tor d)) (n₀ : Fin d → ℤ) (g : C(Tor d, ℂ)) (p : Tor d) : ℂ :=
  ∫ q, g (p + q) * chr (-n₀) (p + q) ∂m

variable (m : Measure (Tor d)) [IsProbabilityMeasure m] (n₀ : Fin d → ℤ)

lemma continuous_integrand (g : C(Tor d, ℂ)) (p : Tor d) :
    Continuous (fun q : Tor d => g (p + q) * chr (-n₀) (p + q)) := by
  have h1 : Continuous fun q : Tor d => p + q := continuous_const.add continuous_id
  exact (g.continuous.comp h1).mul ((continuous_chr (-n₀)).comp h1)

lemma norm_integrand_le (g : C(Tor d, ℂ)) (p q : Tor d) :
    ‖g (p + q) * chr (-n₀) (p + q)‖ ≤ ‖g‖ := by
  rw [norm_mul, norm_chr, mul_one]
  exact g.norm_coe_le_norm _

lemma norm_innerF_le (g : C(Tor d, ℂ)) (p : Tor d) :
    ‖innerF m n₀ g p‖ ≤ ‖g‖ := by
  unfold innerF
  have := norm_integral_le_of_norm_le_const (μ := m)
    (f := fun q : Tor d => g (p + q) * chr (-n₀) (p + q)) (C := ‖g‖)
    (Filter.Eventually.of_forall fun q => norm_integrand_le n₀ g _ q)
  simpa using this

lemma norm_innerF_le_measure (g : C(Tor d, ℂ)) (B : Set (Tor d)) (hB : MeasurableSet B)
    (hg0 : ∀ θ, θ ∉ B → g θ = 0) (hg1 : ∀ θ, ‖g θ‖ ≤ 1) (p : Tor d) :
    ‖innerF m n₀ g p‖ ≤ (m {q | p + q ∈ B}).toReal := by
  unfold innerF
  have hS : MeasurableSet {q : Tor d | p + q ∈ B} :=
    (measurable_const_add p) hB
  calc ‖∫ q, g (p + q) * chr (-n₀) (p + q) ∂m‖
      ≤ ∫ q, ‖g (p + q) * chr (-n₀) (p + q)‖ ∂m := norm_integral_le_integral_norm _
    _ ≤ ∫ q, ({q : Tor d | p + q ∈ B}.indicator (fun _ => (1 : ℝ)) q) ∂m := by
        apply integral_mono_of_nonneg
        · exact Filter.Eventually.of_forall fun q => norm_nonneg _
        · exact (integrable_indicator_iff hS).mpr (integrableOn_const (hs := by simp))
        · refine Filter.Eventually.of_forall fun q => ?_
          by_cases hq : p + q ∈ B
          · simp only [Set.indicator, Set.mem_setOf_eq, hq, if_true]
            rw [norm_mul, norm_chr, mul_one]
            exact hg1 _
          · simp only [Set.indicator, Set.mem_setOf_eq, hq, if_false]
            rw [hg0 _ hq]; simp
    _ = (m {q | p + q ∈ B}).toReal := by
        have := integral_indicator_one (μ := m) hS
        exact this

lemma continuous_innerF (g : C(Tor d, ℂ)) :
    Continuous (fun p => innerF m n₀ g p) := by
  unfold innerF
  refine continuous_of_dominated (bound := fun _ => ‖g‖) ?_ ?_ ?_ ?_
  · intro p
    exact (continuous_integrand n₀ g _).aestronglyMeasurable
  · intro p
    exact Filter.Eventually.of_forall fun q => norm_integrand_le n₀ g _ q
  · exact integrable_const _
  · refine Filter.Eventually.of_forall fun q => ?_
    have h1 : Continuous fun p : Tor d => p + q := continuous_id.add continuous_const
    exact (g.continuous.comp h1).mul ((continuous_chr (-n₀)).comp h1)

lemma innerF_add (g g' : C(Tor d, ℂ)) (p : Tor d) :
    innerF m n₀ (g + g') p = innerF m n₀ g p + innerF m n₀ g' p := by
  unfold innerF
  rw [← integral_add]
  · congr 1
    funext q
    simp only [ContinuousMap.add_apply]
    ring
  · exact integrable_of_continuous_tor m (continuous_integrand n₀ g _)
  · exact integrable_of_continuous_tor m (continuous_integrand n₀ g' _)

lemma innerF_smul (cst : ℂ) (g : C(Tor d, ℂ)) (p : Tor d) :
    innerF m n₀ (cst • g) p = cst * innerF m n₀ g p := by
  unfold innerF
  rw [← integral_const_mul]
  congr 1
  funext q
  simp only [ContinuousMap.smul_apply, smul_eq_mul]
  ring

variable (vol : Measure Y) (P : (Fin a → ℤ) → Y → Tor d) (hP : ∀ κ, Continuous (P κ))
  (c : (Fin a → ℤ) → Y → ℂ)
  (hcc : ∀ κ, Continuous (c κ)) (hci : ∀ κ, Integrable (c κ) vol)
  (hcs : Summable fun κ => ∫ y, ‖c κ y‖ ∂vol)

def termF (g : C(Tor d, ℂ)) (κ : Fin a → ℤ) : ℂ :=
  ∫ y, c κ y * innerF m n₀ g (P κ y) ∂vol

include hP hcc hci in
lemma integrable_term (g : C(Tor d, ℂ)) (κ : Fin a → ℤ) :
    Integrable (fun y => c κ y * innerF m n₀ g (P κ y)) vol := by
  have h := (hci κ).bdd_mul (c := ‖g‖)
    (((continuous_innerF m n₀ g).comp (hP κ)).aestronglyMeasurable)
    (Filter.Eventually.of_forall fun y => norm_innerF_le m n₀ g (P κ y))
  simpa [mul_comm] using h

include hci in
lemma norm_termF_le (g : C(Tor d, ℂ)) (κ : Fin a → ℤ) :
    ‖termF m n₀ vol P c g κ‖ ≤ ‖g‖ * ∫ y, ‖c κ y‖ ∂vol := by
  unfold termF
  calc ‖∫ y, c κ y * innerF m n₀ g (P κ y) ∂vol‖
      ≤ ∫ y, ‖c κ y * innerF m n₀ g (P κ y)‖ ∂vol := norm_integral_le_integral_norm _
    _ ≤ ∫ y, ‖g‖ * ‖c κ y‖ ∂vol := by
        apply integral_mono_of_nonneg
        · exact Filter.Eventually.of_forall fun _ => norm_nonneg _
        · exact (hci κ).norm.const_mul _
        · refine Filter.Eventually.of_forall fun y => ?_
          show ‖c κ y * innerF m n₀ g (P κ y)‖ ≤ ‖g‖ * ‖c κ y‖
          rw [norm_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (norm_innerF_le m n₀ g (P κ y)) (norm_nonneg _)
    _ = ‖g‖ * ∫ y, ‖c κ y‖ ∂vol := integral_const_mul _ _

include hci hcs in
lemma summable_termF (g : C(Tor d, ℂ)) : Summable (fun κ => termF m n₀ vol P c g κ) :=
  Summable.of_norm_bounded (hcs.mul_left ‖g‖) fun κ => norm_termF_le m n₀ vol P c hci g κ

def LamF (g : C(Tor d, ℂ)) : ℂ := ∑' κ, termF m n₀ vol P c g κ

include hP hcc hci hcs in
lemma LamF_add (g g' : C(Tor d, ℂ)) :
    LamF m n₀ vol P c (g + g') = LamF m n₀ vol P c g + LamF m n₀ vol P c g' := by
  unfold LamF
  rw [← Summable.tsum_add (summable_termF m n₀ vol P c hci hcs g) (summable_termF m n₀ vol P c hci hcs g')]
  congr 1
  funext κ
  unfold termF
  rw [← integral_add (integrable_term m n₀ vol P hP c hcc hci g κ) (integrable_term m n₀ vol P hP c hcc hci g' κ)]
  congr 1
  funext y
  rw [innerF_add]
  ring

include hP hcc hci hcs in
lemma LamF_smul (cst : ℂ) (g : C(Tor d, ℂ)) :
    LamF m n₀ vol P c (cst • g) = cst * LamF m n₀ vol P c g := by
  unfold LamF
  rw [← tsum_mul_left]
  congr 1
  funext κ
  unfold termF
  rw [← integral_const_mul]
  congr 1
  funext y
  rw [innerF_smul]
  ring

include hci hcs in
lemma norm_LamF_le (g : C(Tor d, ℂ)) :
    ‖LamF m n₀ vol P c g‖ ≤ (∑' κ, ∫ y, ‖c κ y‖ ∂vol) * ‖g‖ := by
  unfold LamF
  calc ‖∑' κ, termF m n₀ vol P c g κ‖
      ≤ ∑' κ, ‖termF m n₀ vol P c g κ‖ := norm_tsum_le_tsum_norm
          (summable_termF m n₀ vol P c hci hcs g).norm
    _ ≤ ∑' κ, ‖g‖ * ∫ y, ‖c κ y‖ ∂vol :=
        Summable.tsum_le_tsum (fun κ => norm_termF_le m n₀ vol P c hci g κ)
          (summable_termF m n₀ vol P c hci hcs g).norm (hcs.mul_left ‖g‖)
    _ = (∑' κ, ∫ y, ‖c κ y‖ ∂vol) * ‖g‖ := by rw [tsum_mul_left, mul_comm]

def LamCLM : C(Tor d, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun := LamF m n₀ vol P c
      map_add' := LamF_add m n₀ vol P hP c hcc hci hcs
      map_smul' := fun cst g => by
        rw [LamF_smul m n₀ vol P hP c hcc hci hcs]; rfl }
    (∑' κ, ∫ y, ‖c κ y‖ ∂vol) (norm_LamF_le m n₀ vol P c hci hcs)

lemma LamCLM_apply (g : C(Tor d, ℂ)) :
    LamCLM m n₀ vol P hP c hcc hci hcs g = ∑' κ, ∫ y, c κ y * innerF m n₀ g (P κ y) ∂vol := rfl

include hP hcc hci hcs in

lemma opNorm_LamCLM_le : ‖LamCLM m n₀ vol P hP c hcc hci hcs‖ ≤ ∑' κ, ∫ y, ‖c κ y‖ ∂vol :=
  ContinuousLinearMap.opNorm_le_bound _ (tsum_nonneg fun κ => integral_nonneg fun y => norm_nonneg _)
    (norm_LamF_le m n₀ vol P c hci hcs)

def box (τ : Tor d) (j : ℕ) : Set (Tor d) := {θ | ∀ i, dist (θ i) (τ i) < 1 / ((j : ℝ) + 1)}

lemma isOpen_box (τ : Tor d) (j : ℕ) : IsOpen (box τ j) := by
  have : box τ j = Set.univ.pi fun i => Metric.ball (τ i) (1 / ((j : ℝ) + 1)) := by
    ext θ; simp [box, Metric.mem_ball]
  rw [this]
  exact isOpen_set_pi Set.finite_univ fun i _ => Metric.isOpen_ball

lemma box_antitone (τ : Tor d) : Antitone (box τ) := by
  intro j j' hjj' θ hθ i
  have h1 : (1 : ℝ) / ((j' : ℝ) + 1) ≤ 1 / ((j : ℝ) + 1) := by
    apply one_div_le_one_div_of_le
    · positivity
    · exact_mod_cast Nat.succ_le_succ hjj'
  exact lt_of_lt_of_le (hθ i) h1

lemma iInter_box (τ : Tor d) : ⋂ j, box τ j = {τ} := by
  ext θ
  simp only [Set.mem_iInter, Set.mem_singleton_iff]
  constructor
  · intro h
    funext i
    by_contra hne
    have hpos : 0 < dist (θ i) (τ i) := dist_pos.mpr hne
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hpos
    exact absurd (h j i) (not_lt.mpr hj.le)
  · rintro rfl j i
    simp only [dist_self]
    positivity

lemma measurable_measure_translate (B : Set (Tor d)) (hB : MeasurableSet B) :
    Measurable fun p : Tor d => m {q | p + q ∈ B} := by
  have hs : MeasurableSet {pq : Tor d × Tor d | pq.1 + pq.2 ∈ B} :=
    measurable_add hB
  exact measurable_measure_prodMk_left hs

lemma iInter_translate_box (τ p : Tor d) :
    ⋂ j, {q : Tor d | p + q ∈ box τ j} = {q | p + q = τ} := by
  ext q
  have := Set.ext_iff.mp (iInter_box τ) (p + q)
  simp only [Set.mem_iInter, Set.mem_singleton_iff] at this
  simp only [Set.mem_iInter, Set.mem_setOf_eq]
  exact this

lemma tendsto_measure_translate_box (τ p : Tor d) :
    Tendsto (fun j => m {q : Tor d | p + q ∈ box τ j}) atTop (𝓝 (m {q | p + q = τ})) := by
  rw [← iInter_translate_box τ p]
  have h := tendsto_measure_iInter_atTop (μ := m) (s := fun j => {q : Tor d | p + q ∈ box τ j})
    (fun j => ((measurable_const_add p) (isOpen_box τ j).measurableSet).nullMeasurableSet)
    (fun j j' hjj' q hq => box_antitone τ hjj' hq) ⟨0, measure_ne_top m _⟩
  exact h

include hP hcc hci hcs in

theorem noAtom_LamCLM
    (hfib : ∀ (τ : Tor d) (κ : Fin a → ℤ), ∀ᵐ y ∂vol, m {q : Tor d | P κ y + q = τ} = 0)
    (τ : Tor d) (ε : ℝ) (hε : 0 < ε) :
    ∃ U : Fin d → Set (AddCircle (1 : ℝ)), (∀ i, IsOpen (U i) ∧ τ i ∈ U i) ∧
      ∀ g : C(Tor d, ℂ), (∀ θ, (∃ i, θ i ∉ U i) → g θ = 0) → (∀ θ, ‖g θ‖ ≤ 1) →
        ‖LamCLM m n₀ vol P hP c hcc hci hcs g‖ < ε := by

  set h : ℕ → (Fin a → ℤ) → Y → ℝ :=
    fun j κ y => (m {q : Tor d | P κ y + q ∈ box τ j}).toReal with hh
  have hmeas : ∀ j κ, Measurable fun y => h j κ y := by
    intro j κ
    have h1 := measurable_measure_translate m (box τ j) (isOpen_box τ j).measurableSet
    exact ENNReal.measurable_toReal.comp (h1.comp (hP κ).measurable)
  have h_le_one : ∀ j κ y, h j κ y ≤ 1 := by
    intro j κ y
    simp only [hh]
    exact ENNReal.toReal_le_of_le_ofReal zero_le_one (by simpa using prob_le_one)
  have h_nonneg : ∀ j κ y, 0 ≤ h j κ y := fun j κ y => ENNReal.toReal_nonneg
  set Φ : ℕ → ℝ := fun j => ∑' κ, ∫ y, ‖c κ y‖ * h j κ y ∂vol with hΦ

  have hinner : ∀ κ, Tendsto (fun j => ∫ y, ‖c κ y‖ * h j κ y ∂vol) atTop (𝓝 0) := by
    intro κ
    have hlim : ∀ᵐ y ∂vol, Tendsto (fun j => ‖c κ y‖ * h j κ y) atTop
        (𝓝 (‖c κ y‖ * (m {q : Tor d | P κ y + q = τ}).toReal)) := by
      refine Filter.Eventually.of_forall fun y => ?_
      apply Tendsto.mul tendsto_const_nhds
      exact (ENNReal.tendsto_toReal (measure_ne_top m _)).comp
        (tendsto_measure_translate_box m τ (P κ y))
    have hlim0 : (fun y => ‖c κ y‖ * (m {q : Tor d | P κ y + q = τ}).toReal) =ᵐ[vol] 0 := by
      filter_upwards [hfib τ κ] with y hy
      simp [hy]
    have := tendsto_integral_of_dominated_convergence (μ := vol)
      (F := fun j y => ‖c κ y‖ * h j κ y)
      (f := fun y => ‖c κ y‖ * (m {q : Tor d | P κ y + q = τ}).toReal)
      (bound := fun y => ‖c κ y‖)
      (fun j => ((hcc κ).norm.measurable.mul (hmeas j κ)).aestronglyMeasurable)
      (hci κ).norm
      (fun j => Filter.Eventually.of_forall fun y => by
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (norm_nonneg _) (h_nonneg j κ y))]
        exact mul_le_of_le_one_right (norm_nonneg _) (h_le_one j κ y))
      hlim
    rwa [integral_eq_zero_of_ae hlim0] at this

  have houter : Tendsto Φ atTop (𝓝 0) := by
    have := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
      (f := fun j κ => ∫ y, ‖c κ y‖ * h j κ y ∂vol) (g := fun _ => (0 : ℝ))
      (bound := fun κ => ∫ y, ‖c κ y‖ ∂vol) hcs hinner
      (Filter.Eventually.of_forall fun j κ => by
        rw [Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun y =>
          mul_nonneg (norm_nonneg _) (h_nonneg j κ y))]
        apply integral_mono_of_nonneg
        · exact Filter.Eventually.of_forall fun y => mul_nonneg (norm_nonneg _) (h_nonneg j κ y)
        · exact (hci κ).norm
        · exact Filter.Eventually.of_forall fun y =>
            mul_le_of_le_one_right (norm_nonneg _) (h_le_one j κ y))
    simpa using this
  obtain ⟨j, hj⟩ := (houter.eventually_lt_const hε).exists
  refine ⟨fun i => Metric.ball (τ i) (1 / ((j : ℝ) + 1)), fun i => ⟨Metric.isOpen_ball, ?_⟩, ?_⟩
  · exact Metric.mem_ball_self (by positivity)
  intro g hg0 hg1
  have hgbox : ∀ θ, θ ∉ box τ j → g θ = 0 := by
    intro θ hθ
    apply hg0
    simp only [box, Set.mem_setOf_eq, not_forall] at hθ
    obtain ⟨i, hi⟩ := hθ
    exact ⟨i, by simpa [Metric.mem_ball] using hi⟩

  have hint_h : ∀ κ, Integrable (fun y => ‖c κ y‖ * h j κ y) vol := by
    intro κ
    refine ((hci κ).norm.mul_bdd (c := 1) (hmeas j κ).aestronglyMeasurable ?_)
    exact Filter.Eventually.of_forall fun y => by
      rw [Real.norm_eq_abs, abs_of_nonneg (h_nonneg j κ y)]; exact h_le_one j κ y
  have hsum_h : Summable fun κ => ∫ y, ‖c κ y‖ * h j κ y ∂vol := by
    refine Summable.of_norm_bounded hcs fun κ => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun y =>
      mul_nonneg (norm_nonneg _) (h_nonneg j κ y))]
    apply integral_mono_of_nonneg
    · exact Filter.Eventually.of_forall fun y => mul_nonneg (norm_nonneg _) (h_nonneg j κ y)
    · exact (hci κ).norm
    · exact Filter.Eventually.of_forall fun y =>
        mul_le_of_le_one_right (norm_nonneg _) (h_le_one j κ y)
  calc ‖LamCLM m n₀ vol P hP c hcc hci hcs g‖
      = ‖∑' κ, termF m n₀ vol P c g κ‖ := rfl
    _ ≤ ∑' κ, ‖termF m n₀ vol P c g κ‖ :=
        norm_tsum_le_tsum_norm (summable_termF m n₀ vol P c hci hcs g).norm
    _ ≤ ∑' κ, ∫ y, ‖c κ y‖ * h j κ y ∂vol := by
        refine Summable.tsum_le_tsum (fun κ => ?_) (summable_termF m n₀ vol P c hci hcs g).norm hsum_h
        unfold termF
        calc ‖∫ y, c κ y * innerF m n₀ g (P κ y) ∂vol‖
            ≤ ∫ y, ‖c κ y * innerF m n₀ g (P κ y)‖ ∂vol := norm_integral_le_integral_norm _
          _ ≤ ∫ y, ‖c κ y‖ * h j κ y ∂vol := by
              apply integral_mono_of_nonneg
              · exact Filter.Eventually.of_forall fun _ => norm_nonneg _
              · exact hint_h κ
              · refine Filter.Eventually.of_forall fun y => ?_
                show ‖c κ y * innerF m n₀ g (P κ y)‖ ≤ ‖c κ y‖ * h j κ y
                rw [norm_mul]
                exact mul_le_mul_of_nonneg_left
                  (norm_innerF_le_measure m n₀ g (box τ j) (isOpen_box τ j).measurableSet
                    hgbox hg1 (P κ y)) (norm_nonneg _)
    _ = Φ j := rfl
    _ < ε := hj

lemma innerF_chr (n : Fin d → ℤ) (e : C(Tor d, ℂ)) (he : ∀ θ, e θ = chr n θ) (p : Tor d) :
    innerF m n₀ e p = chr (n - n₀) p * ∫ q, chr (n - n₀) q ∂m := by
  unfold innerF
  rw [← integral_const_mul]
  congr 1
  funext q
  rw [he, mul_comm (chr n _) (chr (-n₀) _), ← chr_add_index, chr_add]
  congr 2 <;> abel

include hP hcc hci hcs in
lemma LamCLM_chr (n : Fin d → ℤ) (e : C(Tor d, ℂ)) (he : ∀ θ, e θ = chr n θ) (w : ℂ)
    (hw : ∫ q, chr (n - n₀) q ∂m = w) :
    LamCLM m n₀ vol P hP c hcc hci hcs e =
      ∑' κ, ∫ y, c κ y * (chr (n - n₀) (P κ y) * w) ∂vol := by
  rw [LamCLM_apply]
  congr 1; funext κ; congr 1; funext y
  rw [innerF_chr m n₀ n e he, hw]

end Engine

end WindEngineSol

end

open MeasureTheory WindEngineSol in
theorem solution
    (a d : ℕ) (Y : Type) [TopologicalSpace Y] [MeasurableSpace Y] [OpensMeasurableSpace Y]
    (vol : Measure Y) (m : Measure (Fin d → AddCircle (1 : ℝ))) [IsProbabilityMeasure m]
    (n₀ : Fin d → ℤ) (P : (Fin a → ℤ) → Y → (Fin d → AddCircle (1 : ℝ))) (hP : ∀ κ, Continuous (P κ))
    (c : (Fin a → ℤ) → Y → ℂ) (hcc : ∀ κ, Continuous (c κ)) (hci : ∀ κ, Integrable (c κ) vol)
    (hcs : Summable fun κ => ∫ y, ‖c κ y‖ ∂vol)
    (hfib : ∀ (τ : Fin d → AddCircle (1 : ℝ)) (κ : Fin a → ℤ),
      ∀ᵐ y ∂vol, m {q : Fin d → AddCircle (1 : ℝ) | P κ y + q = τ} = 0) :
    ∃ μ : C((Fin d → AddCircle (1 : ℝ)), ℂ) →L[ℂ] ℂ,
      ‖μ‖ ≤ ∑' κ, ∫ y, ‖c κ y‖ ∂vol ∧
      (∀ (τ : Fin d → AddCircle (1 : ℝ)), ∀ ε > (0 : ℝ),
        ∃ U : Fin d → Set (AddCircle (1 : ℝ)), (∀ i, IsOpen (U i) ∧ τ i ∈ U i) ∧
          ∀ g : C((Fin d → AddCircle (1 : ℝ)), ℂ),
            (∀ θ, (∃ i, θ i ∉ U i) → g θ = 0) → (∀ θ, ‖g θ‖ ≤ 1) → ‖μ g‖ < ε) ∧
      ∀ (n : Fin d → ℤ) (e : C((Fin d → AddCircle (1 : ℝ)), ℂ)),
        (∀ θ, e θ = ∏ i, fourier (n i) (θ i)) →
        μ e = ∑' κ, ∫ y, c κ y * ((∏ i, fourier (n i - n₀ i) (P κ y i)) *
          ∫ q, ∏ i, fourier (n i - n₀ i) (q i) ∂m) ∂vol := by
  classical
  refine ⟨LamCLM m n₀ vol P hP c hcc hci hcs, opNorm_LamCLM_le m n₀ vol P hP c hcc hci hcs,
    fun τ ε hε => noAtom_LamCLM m n₀ vol P hP c hcc hci hcs hfib τ ε hε, fun n e he => ?_⟩
  have he' : ∀ θ, e θ = chr n θ := he
  rw [LamCLM_chr m n₀ vol P hP c hcc hci hcs n e he' _ rfl]
  rfl

end S_MeasureTheory_exists_clm_opNorm_le_noAtomicMass_apply_eq_tsum_integral_mul_fourier_of_summable_of_ae_measure_fibre_eq_zero
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_clm_opNorm_le_noAtomicMass_apply_eq_tsum_integral_mul_fourier_of_summable_of_ae_measure_fibre_eq_zero.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.exists_clm_opNorm_le_noAtomicMass_apply_eq_tsum_integral_mul_fourier_of_summable_of_ae_measure_fibre_eq_zero
    (a d : ℕ) (Y : Type) [TopologicalSpace Y] [MeasurableSpace Y] [OpensMeasurableSpace Y]
    (vol : Measure Y) (m : Measure (Fin d → AddCircle (1 : ℝ))) [IsProbabilityMeasure m]
    (n₀ : Fin d → ℤ) (P : (Fin a → ℤ) → Y → (Fin d → AddCircle (1 : ℝ))) (hP : ∀ κ, Continuous (P κ))
    (c : (Fin a → ℤ) → Y → ℂ) (hcc : ∀ κ, Continuous (c κ)) (hci : ∀ κ, Integrable (c κ) vol)
    (hcs : Summable fun κ => ∫ y, ‖c κ y‖ ∂vol)
    (hfib : ∀ (τ : Fin d → AddCircle (1 : ℝ)) (κ : Fin a → ℤ),
      ∀ᵐ y ∂vol, m {q : Fin d → AddCircle (1 : ℝ) | P κ y + q = τ} = 0) :
    ∃ μ : C((Fin d → AddCircle (1 : ℝ)), ℂ) →L[ℂ] ℂ,
      ‖μ‖ ≤ ∑' κ, ∫ y, ‖c κ y‖ ∂vol ∧
      (∀ (τ : Fin d → AddCircle (1 : ℝ)), ∀ ε > (0 : ℝ),
        ∃ U : Fin d → Set (AddCircle (1 : ℝ)), (∀ i, IsOpen (U i) ∧ τ i ∈ U i) ∧
          ∀ g : C((Fin d → AddCircle (1 : ℝ)), ℂ),
            (∀ θ, (∃ i, θ i ∉ U i) → g θ = 0) → (∀ θ, ‖g θ‖ ≤ 1) → ‖μ g‖ < ε) ∧
      ∀ (n : Fin d → ℤ) (e : C((Fin d → AddCircle (1 : ℝ)), ℂ)),
        (∀ θ, e θ = ∏ i, fourier (n i) (θ i)) →
        μ e = ∑' κ, ∫ y, c κ y * ((∏ i, fourier (n i - n₀ i) (P κ y i)) *
          ∫ q, ∏ i, fourier (n i - n₀ i) (q i) ∂m) ∂vol := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_clm_opNorm_le_noAtomicMass_apply_eq_tsum_integral_mul_fourier_of_summable_of_ae_measure_fibre_eq_zero.solution

end
