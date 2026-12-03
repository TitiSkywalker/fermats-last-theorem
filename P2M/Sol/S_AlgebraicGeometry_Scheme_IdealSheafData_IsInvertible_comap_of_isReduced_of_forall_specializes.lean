import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_RelCartier
import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_ideal_comap_of_le
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_comap_of_isReduced_of_forall_specializes

set_option autoImplicit false

universe u

namespace ComapRed

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem main
    {X Y : Scheme.{u}} [IsReduced X] {I : Y.IdealSheafData} (hI : I.IsInvertible) (g : X ⟶ Y)
    (h : ∀ ξ : X, (∀ y : X, y ⤳ ξ → y = ξ) → ξ ∉ ((I.comap g).support : Set X)) :
    (I.comap g).IsInvertible := by
  intro x
  obtain ⟨U, f, hxf, a, ha, hIa⟩ := hI (g.base x)
  obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open
    (show x ∈ (g ⁻¹ᵁ Y.basicOpen f : X.Opens) from hxf) (g ⁻¹ᵁ Y.basicOpen f).isOpen
  let V' : X.affineOpens := ⟨V, hV⟩
  have hx1 : x ∈ X.basicOpen (1 : Γ(X, V')) := by simpa using hxV
  refine ⟨V', 1, hx1, ?_⟩
  have hVle' : (V' : X.Opens) ≤ g ⁻¹ᵁ (Y.affineBasicOpen f : Y.Opens) := hVle
  have hle : (X.affineBasicOpen (1 : Γ(X, V')) : X.Opens) ≤ g ⁻¹ᵁ (Y.affineBasicOpen f : Y.Opens) :=
    (X.basicOpen_le (1 : Γ(X, V'))).trans hVle'
  have key := Scheme.IdealSheafData.ideal_comap_of_le I g (Y.affineBasicOpen f)
    (X.affineBasicOpen (1 : Γ(X, V'))) hle
  rw [hIa, Ideal.map_span, Set.image_singleton] at key
  set W : X.affineOpens := X.affineBasicOpen (1 : Γ(X, V')) with hW
  set b : Γ(X, (W : X.Opens)) := (g.appLE _ _ hle).hom a with hb
  refine ⟨b, ?_, key⟩

  rw [mem_nonZeroDivisors_iff_right]
  intro c hcb
  by_contra hc

  have hcq : ∃ q ∈ minimalPrimes Γ(X, (W : X.Opens)), c ∉ q := by
    by_contra! hall
    apply hc
    have hmem : c ∈ sInf (minimalPrimes Γ(X, (W : X.Opens))) := Submodule.mem_sInf.mpr hall
    have hrad : c ∈ (⊥ : Ideal Γ(X, (W : X.Opens))).radical := by
      rw [← Ideal.sInf_minimalPrimes]; exact hmem
    obtain ⟨n, hn⟩ := hrad
    exact IsNilpotent.eq_zero ⟨n, (Submodule.mem_bot _).mp hn⟩
  obtain ⟨q, hq, hcq⟩ := hcq
  haveI hqp : q.IsPrime := hq.1.1
  have hbq : b ∈ q := (hqp.mem_or_mem (show c * b ∈ q by rw [hcb]; exact q.zero_mem)).resolve_left hcq

  let 𝔮 : PrimeSpectrum Γ(X, (W : X.Opens)) := ⟨q, hqp⟩
  let ξ : X := W.2.fromSpec.base 𝔮
  have hξW : ξ ∈ (W : X.Opens) := by
    have : ξ ∈ Set.range W.2.fromSpec.base := ⟨𝔮, rfl⟩
    rwa [W.2.range_fromSpec] at this
  refine h ξ ?_ ?_
  ·
    intro y hy
    have hyW : y ∈ (W : X.Opens) := hy.mem_open (W : X.Opens).isOpen hξW
    obtain ⟨𝔭, rfl⟩ : y ∈ Set.range W.2.fromSpec.base := by rw [W.2.range_fromSpec]; exact hyW
    have hsp : 𝔭 ⤳ 𝔮 := (W.2.fromSpec.isOpenEmbedding.isInducing.specializes_iff).mp hy
    have hle𝔭 : 𝔭.asIdeal ≤ q :=
      (PrimeSpectrum.asIdeal_le_asIdeal 𝔭 𝔮).mpr ((PrimeSpectrum.le_iff_specializes 𝔭 𝔮).mpr hsp)
    have hge : q ≤ 𝔭.asIdeal := hq.2 ⟨𝔭.2, bot_le⟩ hle𝔭
    have : 𝔭 = 𝔮 := PrimeSpectrum.ext (le_antisymm hle𝔭 hge)
    rw [this]
  ·
    rw [SetLike.mem_coe, Scheme.IdealSheafData.mem_support_iff_of_mem (U := W) hξW, key]
    have : 𝔮 ∈ W.2.fromSpec.base ⁻¹' X.zeroLocus (U := (W : X.Opens)) (Ideal.span {b} : Ideal Γ(X, (W : X.Opens))) := by
      rw [IsAffineOpen.fromSpec_preimage_zeroLocus]
      refine (PrimeSpectrum.mem_zeroLocus 𝔮 _).mpr ?_
      rw [SetLike.coe_subset_coe, Ideal.span_le, Set.singleton_subset_iff]
      exact hbq
    exact this

end ComapRed

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry in
theorem solution
    {X Y : Scheme.{u}} [IsReduced X] {I : Y.IdealSheafData} (hI : I.IsInvertible) (g : X ⟶ Y)
    (h : ∀ ξ : X, (∀ y : X, y ⤳ ξ → y = ξ) → ξ ∉ ((I.comap g).support : Set X)) :
    (I.comap g).IsInvertible :=
  ComapRed.main hI g h
