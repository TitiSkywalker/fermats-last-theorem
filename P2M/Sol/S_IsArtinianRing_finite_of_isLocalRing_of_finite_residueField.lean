import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField

set_option autoImplicit false

open IsLocalRing

theorem solution
    (C : Type) [CommRing C] [IsLocalRing C] [IsArtinianRing C] [Finite (ResidueField C)] : Finite C := by
  classical

  let σ : ResidueField C → C := Function.surjInv (IsLocalRing.residue_surjective (R := C))
  have hσ : ∀ a, IsLocalRing.residue C (σ a) = a := Function.surjInv_eq (IsLocalRing.residue_surjective (R := C))

  have aux : ∀ (k : ℕ) (M : Type) [AddCommGroup M] [Module C M] [Module.Finite C M],
      (maximalIdeal C) ^ k • (⊤ : Submodule C M) = ⊥ → Finite M := by
    intro k
    induction k with
    | zero =>
      intro M _ _ _ h
      rw [pow_zero, Ideal.one_eq_top, Submodule.top_smul] at h
      haveI : Subsingleton M := subsingleton_of_forall_eq 0 fun x => by
        have : x ∈ (⊤ : Submodule C M) := Submodule.mem_top; rw [h] at this; exact (Submodule.mem_bot C).mp this
      infer_instance
    | succ k ih =>
      intro M _ _ _ h

      let N : Submodule C M := (maximalIdeal C) • ⊤

      haveI : IsNoetherian C M := isNoetherian_of_isNoetherianRing_of_finite C M
      haveI : Module.Finite C N := Module.Finite.iff_fg.mpr (IsNoetherian.noetherian N)
      have hN : (maximalIdeal C) ^ k • (⊤ : Submodule C N) = ⊥ := by
        apply Submodule.map_injective_of_injective N.injective_subtype
        rw [Submodule.map_smul'', Submodule.map_top, Submodule.range_subtype, Submodule.map_bot,
          show (maximalIdeal C) ^ k • N = (maximalIdeal C) ^ (k + 1) • (⊤ : Submodule C M) by
            rw [pow_succ, Submodule.mul_smul]]
        exact h
      have hfinN : Finite N := ih N hN

      obtain ⟨S, hS⟩ := Module.Finite.fg_top (R := C) (M := M)
      have hfinQ : Finite (M ⧸ N) := by
        let f : (S → ResidueField C) → M ⧸ N := fun a => Submodule.Quotient.mk (∑ s : S, σ (a s) • (s : M))
        refine Finite.of_surjective f fun q => ?_
        obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective N q
        have hx : x ∈ Submodule.span C (S : Set M) := by rw [hS]; exact Submodule.mem_top
        obtain ⟨c, -, hc⟩ := (Submodule.mem_span_finset).mp hx
        refine ⟨fun s => IsLocalRing.residue C (c s), ?_⟩
        show Submodule.Quotient.mk (∑ s : S, σ (IsLocalRing.residue C (c s)) • (s : M)) = Submodule.Quotient.mk x
        rw [Submodule.Quotient.eq]
        have : (∑ s : S, σ (IsLocalRing.residue C (c s)) • (s : M)) - x =
            ∑ s : S, (σ (IsLocalRing.residue C (c s)) - c s) • (s : M) := by
          rw [← hc, ← Finset.sum_coe_sort S (fun s => c s • s), ← Finset.sum_sub_distrib]
          exact Finset.sum_congr rfl fun s _ => by rw [sub_smul]
        rw [this]
        refine Submodule.sum_mem _ fun s _ => Submodule.smul_mem_smul ?_ Submodule.mem_top
        rw [← IsLocalRing.residue_eq_zero_iff, map_sub, hσ, sub_self]

      let τ : M ⧸ N → M := Function.surjInv (Submodule.Quotient.mk_surjective N)
      have hτ : ∀ q, Submodule.Quotient.mk (τ q) = q := Function.surjInv_eq (Submodule.Quotient.mk_surjective N)
      haveI := hfinN; haveI := hfinQ
      refine Finite.of_surjective (fun p : N × (M ⧸ N) => (p.1 : M) + τ p.2) fun m => ?_
      have hm : m - τ (Submodule.Quotient.mk m) ∈ N := by
        rw [← Submodule.Quotient.eq, hτ]
      exact ⟨(⟨m - τ (Submodule.Quotient.mk m), hm⟩, Submodule.Quotient.mk m), by simp⟩

  obtain ⟨k, hk⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := C)
  rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top] at hk
  exact aux k C (by rw [Ideal.smul_eq_mul, Ideal.mul_top, hk, Ideal.zero_eq_bot])

end S_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField
end P2MW

-- merged from Theorems/Thm_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsArtinianRing.finite_of_isLocalRing_of_finite_residueField
    (C : Type) [CommRing C] [IsLocalRing C] [IsArtinianRing C] [Finite (ResidueField C)] : Finite C := by p2m_exact_reverting @_root_.P2MW.S_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField.solution

end
