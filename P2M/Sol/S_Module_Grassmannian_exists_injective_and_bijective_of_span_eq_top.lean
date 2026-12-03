import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Grassmannian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Grassmannian_exists_injective_and_bijective_of_span_eq_top

set_option autoImplicit false

open scoped TensorProduct
open TensorProduct

namespace GrassCoverS1b

variable {R : Type} [CommRing R] {M : Type} [AddCommGroup M] [Module R M] {k : ℕ}
variable {ι : Type} (g : ι → M)
variable {K : Type} [Field K] [Algebra R K]

lemma span_mkQ_tmul_eq_top (hg : Submodule.span R (Set.range g) = ⊤) (N : Submodule K (K ⊗[R] M)) :
    Submodule.span K (Set.range fun t => N.mkQ ((1 : K) ⊗ₜ[R] g t)) = ⊤ := by
  have h1 : Submodule.span K (Set.range fun t => (1 : K) ⊗ₜ[R] g t) = ⊤ := by
    have := Submodule.baseChange_span (R := R) (A := K) (M := M) (Set.range g)
    rw [hg, Submodule.baseChange_top] at this
    rw [this, ← Set.range_comp]
    rfl
  have h2 : Set.range (fun t => N.mkQ ((1 : K) ⊗ₜ[R] g t)) = N.mkQ '' Set.range fun t => (1 : K) ⊗ₜ[R] g t := by
    rw [← Set.range_comp]; rfl
  rw [h2, ← Submodule.map_span, h1, Submodule.map_top, Submodule.range_mkQ]

lemma finrank_quotient_eq (N : Module.Grassmannian K (K ⊗[R] M) k) :
    Module.finrank K ((K ⊗[R] M) ⧸ N.toSubmodule) = k := by
  have h := N.rankAtStalk_eq ⟨⊥, Ideal.isPrime_bot⟩
  rw [Module.rankAtStalk_eq_finrank_of_free] at h
  exact_mod_cast h

theorem cover (hg : Submodule.span R (Set.range g) = ⊤) (N : Module.Grassmannian K (K ⊗[R] M) k) :
    ∃ I : Fin k → ι, Function.Injective I ∧
      Function.Bijective fun v : Fin k → K =>
        ∑ i, v i • N.toSubmodule.mkQ ((1 : K) ⊗ₜ[R] g (I i)) := by
  classical
  set w : ι → (K ⊗[R] M) ⧸ N.toSubmodule := fun t => N.toSubmodule.mkQ ((1 : K) ⊗ₜ[R] g t) with hw
  obtain ⟨κ, a, ha, hsp, hli⟩ := exists_linearIndependent' K w
  rw [span_mkQ_tmul_eq_top g hg] at hsp

  let b : Module.Basis κ K ((K ⊗[R] M) ⧸ N.toSubmodule) := Module.Basis.mk hli (by rw [hsp])
  haveI : Finite κ := Module.Finite.finite_basis b
  letI : Fintype κ := Fintype.ofFinite κ
  have hcard : Fintype.card κ = k := by
    rw [← finrank_quotient_eq N, Module.finrank_eq_card_basis b]
  let e : κ ≃ Fin k := Fintype.equivFinOfCardEq hcard
  let b' : Module.Basis (Fin k) K ((K ⊗[R] M) ⧸ N.toSubmodule) := b.reindex e
  have hb' : ∀ i, b' i = w (a (e.symm i)) := fun i => by
    simp [b', b, Module.Basis.reindex_apply, Module.Basis.mk_apply]
  refine ⟨fun i => a (e.symm i), ha.comp e.symm.injective, ?_⟩
  have hfun : (fun v : Fin k → K => ∑ i, v i • N.toSubmodule.mkQ ((1 : K) ⊗ₜ[R] g (a (e.symm i)))) =
      b'.equivFun.symm := by
    funext v
    rw [Module.Basis.equivFun_symm_apply]
    exact Finset.sum_congr rfl fun i _ => by rw [hb']
  rw [hfun]
  exact b'.equivFun.symm.bijective

end GrassCoverS1b

theorem solution
    (R : Type) [CommRing R] (M : Type) [AddCommGroup M] [Module R M] (k : ℕ)
    (ι : Type) (g : ι → M) (hg : Submodule.span R (Set.range g) = ⊤)
    (K : Type) [Field K] [Algebra R K] (N : Module.Grassmannian K (K ⊗[R] M) k) :
    ∃ I : Fin k → ι, Function.Injective I ∧
      Function.Bijective fun v : Fin k → K =>
        ∑ i, v i • N.toSubmodule.mkQ ((1 : K) ⊗ₜ[R] g (I i)) :=
  GrassCoverS1b.cover g hg N

end S_Module_Grassmannian_exists_injective_and_bijective_of_span_eq_top
end P2MW

-- merged from Theorems/Thm_Module_Grassmannian_exists_injective_and_bijective_of_span_eq_top.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Module.Grassmannian.exists_injective_and_bijective_of_span_eq_top
    (R : Type) [CommRing R] (M : Type) [AddCommGroup M] [Module R M] (k : ℕ)
    (ι : Type) (g : ι → M) (hg : Submodule.span R (Set.range g) = ⊤)
    (K : Type) [Field K] [Algebra R K] (N : Module.Grassmannian K (K ⊗[R] M) k) :
    ∃ I : Fin k → ι, Function.Injective I ∧
      Function.Bijective fun v : Fin k → K =>
        ∑ i, v i • N.toSubmodule.mkQ ((1 : K) ⊗ₜ[R] g (I i)) := by p2m_exact_reverting @_root_.P2MW.S_Module_Grassmannian_exists_injective_and_bijective_of_span_eq_top.solution

end
