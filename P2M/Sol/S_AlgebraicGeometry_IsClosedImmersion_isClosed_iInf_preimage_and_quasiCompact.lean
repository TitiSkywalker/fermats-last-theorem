import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsClosedImmersion_isClosed_iInf_preimage_and_quasiCompact

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u v

theorem solution
    {B E P : Scheme.{u}} (m : E ⟶ P) (hm : IsClosedImmersion m) (πP : P ⟶ B)
    {ι : Type v} [Finite ι] (W : ι → P.Opens)
    (hW : IsClosed ((⨅ j, W j : P.Opens) : Set P)) (hW' : QuasiCompact ((⨅ j, W j).ι ≫ πP)) :
    IsClosed ((⨅ j, m ⁻¹ᵁ (W j) : E.Opens) : Set E) ∧
      QuasiCompact ((⨅ j, m ⁻¹ᵁ (W j)).ι ≫ m ≫ πP) := by
  classical
  haveI : Fintype ι := Fintype.ofFinite ι
  have coe_iInf : ∀ {Z : Scheme.{u}} (V : ι → Z.Opens),
      ((⨅ j, V j : Z.Opens) : Set Z) = ⋂ j, (V j : Set Z) := by
    intro Z V
    rw [← Finset.inf_univ_eq_iInf, TopologicalSpace.Opens.coe_finset_inf, Finset.inf_univ_eq_iInf,
      Set.iInf_eq_iInter]
    rfl
  have key : (⨅ j, m ⁻¹ᵁ (W j)) = m ⁻¹ᵁ (⨅ j, W j) := by
    apply TopologicalSpace.Opens.ext
    rw [coe_iInf, Scheme.Hom.coe_preimage, coe_iInf, Set.preimage_iInter]
    rfl
  rw [key]
  refine ⟨?_, ?_⟩
  · rw [Scheme.Hom.coe_preimage]
    exact hW.preimage m.continuous
  · have h : (m ⁻¹ᵁ (⨅ j, W j)).ι ≫ m ≫ πP = (m ∣_ (⨅ j, W j)) ≫ (⨅ j, W j).ι ≫ πP := by
      rw [← Category.assoc (m ∣_ _), morphismRestrict_ι, Category.assoc]
    rw [h]
    haveI := hm
    haveI := hW'
    infer_instance

end S_AlgebraicGeometry_IsClosedImmersion_isClosed_iInf_preimage_and_quasiCompact
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsClosedImmersion_isClosed_iInf_preimage_and_quasiCompact.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u v

theorem AlgebraicGeometry.IsClosedImmersion.isClosed_iInf_preimage_and_quasiCompact
    {B E P : Scheme.{u}} (m : E ⟶ P) (hm : IsClosedImmersion m) (πP : P ⟶ B)
    {ι : Type v} [Finite ι] (W : ι → P.Opens)
    (hW : IsClosed ((⨅ j, W j : P.Opens) : Set P)) (hW' : QuasiCompact ((⨅ j, W j).ι ≫ πP)) :
    IsClosed ((⨅ j, m ⁻¹ᵁ (W j) : E.Opens) : Set E) ∧
      QuasiCompact ((⨅ j, m ⁻¹ᵁ (W j)).ι ≫ m ≫ πP) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsClosedImmersion_isClosed_iInf_preimage_and_quasiCompact.solution

end
