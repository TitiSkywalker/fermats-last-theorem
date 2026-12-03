import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.ProperlyDiscontinuous
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Inversion.Basic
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
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.Group.DiscontinuousSubgroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_UpperHalfPlane_eventually_nhdsNE_not_exists_smul_eq_of_discreteTopology_of_det_eq_one

set_option autoImplicit false

open scoped MatrixGroups Topology
open Filter

theorem solution
    (Γ : Subgroup (GL (Fin 2) ℝ)) [DiscreteTopology ↥Γ]
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    (τ τ' : UpperHalfPlane) :
    ∀ᶠ z in 𝓝[≠] τ, ¬ ∃ γ ∈ Γ, γ • τ' = z := by
  classical

  set φ : Matrix.SpecialLinearGroup (Fin 2) ℝ →* GL (Fin 2) ℝ := Matrix.SpecialLinearGroup.toGL with hφ
  set 𝒢 : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ) := Γ.comap φ with h𝒢

  have hact : ∀ (g : Matrix.SpecialLinearGroup (Fin 2) ℝ) (z : UpperHalfPlane), g • z = (φ g) • z := by
    intro g z
    rw [MulAction.compHom_smul_def]
    congr 1

  have hlift : ∀ γ ∈ Γ, ∃ g : Matrix.SpecialLinearGroup (Fin 2) ℝ, φ g = γ := by
    intro γ hγ
    have hd : ((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
      have := congrArg Units.val (hdet γ hγ)
      simpa using this
    exact ⟨⟨(γ : Matrix (Fin 2) (Fin 2) ℝ), hd⟩, Units.ext rfl⟩

  haveI : DiscreteTopology ↥𝒢 := by
    refine DiscreteTopology.of_continuous_injective
      (f := fun g : ↥𝒢 => (⟨φ g, (Subgroup.mem_comap.mp g.2)⟩ : ↥Γ)) ?_ ?_
    · exact (Matrix.SpecialLinearGroup.continuous_toGL.comp continuous_subtype_val).subtype_mk _
    · intro a b h
      apply Subtype.ext
      exact Matrix.SpecialLinearGroup.toGL_injective (congrArg Subtype.val h)

  obtain ⟨L, hLc, hLn⟩ := exists_compact_mem_nhds τ
  have hfin : {g : ↥𝒢 | ((fun w : UpperHalfPlane => g • w) '' {τ'} ∩ L).Nonempty}.Finite :=
    ProperlyDiscontinuousSMul.finite_disjoint_inter_image isCompact_singleton hLc
  set S : Set UpperHalfPlane := (fun g : ↥𝒢 => g • τ') '' {g : ↥𝒢 | ((fun w : UpperHalfPlane => g • w) '' {τ'} ∩ L).Nonempty}
    with hS
  have hSfin : S.Finite := hfin.image _

  have h1 : ∀ᶠ z in 𝓝[≠] τ, z ∈ L := mem_nhdsWithin_of_mem_nhds hLn
  have h2 : ∀ᶠ z in 𝓝[≠] τ, z ≠ τ := self_mem_nhdsWithin
  have h3' : ∀ᶠ z in 𝓝 τ, ∀ s ∈ S, s ≠ τ → z ≠ s := by
    rw [Filter.eventually_all_finite hSfin]
    intro s _
    by_cases hs : s = τ
    · exact Filter.Eventually.of_forall fun z h => (h hs).elim
    · filter_upwards [compl_singleton_mem_nhds (Ne.symm hs)] with z hz
      exact fun _ => hz
  have h3 : ∀ᶠ z in 𝓝[≠] τ, ∀ s ∈ S, s ≠ τ → z ≠ s := h3'.filter_mono nhdsWithin_le_nhds
  filter_upwards [h1, h2, h3] with z hzL hzτ hzS
  rintro ⟨γ, hγ, rfl⟩
  obtain ⟨g, hg⟩ := hlift γ hγ
  have hg𝒢 : g ∈ 𝒢 := by rw [h𝒢, Subgroup.mem_comap, hg]; exact hγ
  have hmem : γ • τ' ∈ S := by
    refine ⟨⟨g, hg𝒢⟩, ?_, ?_⟩
    · refine ⟨γ • τ', ⟨τ', rfl, ?_⟩, hzL⟩
      show (⟨g, hg𝒢⟩ : ↥𝒢) • τ' = γ • τ'
      rw [Subgroup.mk_smul, hact, hg]
    · show (⟨g, hg𝒢⟩ : ↥𝒢) • τ' = γ • τ'
      rw [Subgroup.mk_smul, hact, hg]
  exact hzS _ hmem hzτ rfl

end S_UpperHalfPlane_eventually_nhdsNE_not_exists_smul_eq_of_discreteTopology_of_det_eq_one
end P2MW

-- merged from Theorems/Thm_UpperHalfPlane_eventually_nhdsNE_not_exists_smul_eq_of_discreteTopology_of_det_eq_one.lean
section
set_option autoImplicit false

open scoped MatrixGroups Topology

theorem UpperHalfPlane.eventually_nhdsNE_not_exists_smul_eq_of_discreteTopology_of_det_eq_one
    (Γ : Subgroup (GL (Fin 2) ℝ)) [DiscreteTopology ↥Γ]
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    (τ τ' : UpperHalfPlane) :
    ∀ᶠ z in 𝓝[≠] τ, ¬ ∃ γ ∈ Γ, γ • τ' = z := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_eventually_nhdsNE_not_exists_smul_eq_of_discreteTopology_of_det_eq_one.solution

end
